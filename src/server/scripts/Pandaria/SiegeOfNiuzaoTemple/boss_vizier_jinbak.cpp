/*
* This file is part of the Pandaria 5.4.8 Project. See THANKS file for Copyright information
*
* This program is free software; you can redistribute it and/or modify it
* under the terms of the GNU General Public License as published by the
* Free Software Foundation; either version 2 of the License, or (at your
* option) any later version.
*
* This program is distributed in the hope that it will be useful, but WITHOUT
* ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
* FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
* more details.
*
* You should have received a copy of the GNU General Public License along
* with this program. If not, see <http://www.gnu.org/licenses/>.
*/

// Ported from the Pandaria 5.4.8 Project (alexkulya) and adapted to SkyFire's script API.

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "SpellScript.h"
#include "SpellAuras.h"
#include "MoveSplineInit.h"
#include "Player.h"
#include "siege_of_niuzao_temple.h"

enum
{
    SPELL_GROW                      = 119942,
    SPELL_SAPPLING_SUMMON_VISUAL    = 120071,

    NPC_GLOBULE_SUMMON_DEST         = 61629,
    NPC_SAP_PUDDLE                  = 61613,
    NPC_SAPPLING                    = 61623
};

typedef std::pair<float, uint64> SapplingTrigger;

class boss_vizier_jinbak : public CreatureScript
{
    enum Yells
    {
        SAY_INTRO,
        SAY_AGGRO,
        SAY_DEATH,
        SAY_SLAY,
        SAY_DETONATE,
    };

    enum Spells
    {
        SPELL_DETONATE                  = 120001,
        SPELL_DETONATE_VISUAL           = 120095,
        SPELL_GROW_STACKER              = 119937,
        SPELL_SUMMON_SAPLING            = 119990
    };

    enum Events
    {
        EVENT_DETONATE                  = 1,
        EVENT_SUMMON_GLOBULES
    };

    public:
        boss_vizier_jinbak() : CreatureScript("boss_vizier_jinbak") { }

        struct boss_vizier_jinbakAI : public BossAI
        {
            boss_vizier_jinbakAI(Creature* creature) : BossAI(creature, BOSS_JINBAK)
            {
                visualTimer = 5000;
                puddleGUID = 0;
                introDone = false;
            }

            void Reset() OVERRIDE
            {
                evadeCheckCooldown = 10000;
                events.Reset();

                if (Creature* trigger = Creature::GetCreature(*me, puddleGUID))
                    if (trigger->AI())
                        trigger->AI()->EnterEvadeMode();

                ClearDebuffs();

                summonDestList.clear();

                visualTimer = 5000;
                _Reset();
            }

            void ClearDebuffs()
            {
                std::list<Creature *> stalkers;
                me->GetCreatureListWithEntryInGrid(stalkers, NPC_GLOBULE_SUMMON_DEST, 500.0f);

                for (auto&& itr : stalkers)
                    itr->RemoveAllAuras();

                std::list<Creature *> globules;
                me->GetCreatureListWithEntryInGrid(globules, NPC_SAPPLING, 500.0f);

                for (auto&& itr : globules)
                    itr->DespawnOrUnsummon(500);
            }

            void MoveInLineOfSight(Unit* who) OVERRIDE
            {
                if (!introDone && who->GetTypeId() == TypeID::TYPEID_PLAYER)
                {
                    if (me->IsWithinDist2d(who, 30.0f))
                    {
                        introDone = true;
                        Talk(SAY_INTRO);
                    }
                }
                BossAI::MoveInLineOfSight(who);
            }

            void EnterCombat(Unit* /*who*/) OVERRIDE
            {
                me->InterruptNonMeleeSpells(true);
                visualTimer = 0;

                // Find nearby globule summon targets and sort by angle from centre -> npc
                std::list<Creature *> destList;
                me->GetCreatureListWithEntryInGrid(destList, NPC_GLOBULE_SUMMON_DEST, 500.0f);
                Creature* sapPuddle = me->FindNearestCreature(NPC_SAP_PUDDLE, 500.0f);

                if (!sapPuddle || destList.empty())
                {
                    SF_LOG_ERROR("scripts", "boss_vizier_jinbak: no Sap Puddle (%u) or summon stalker (%u) near Jin'bak, the fight can't start.", uint32(NPC_SAP_PUDDLE), uint32(NPC_GLOBULE_SUMMON_DEST));
                    EnterEvadeMode();
                    return;
                }

                puddleGUID = sapPuddle->GetGUID();

                sapPuddle->CastSpell(sapPuddle, SPELL_GROW_STACKER, true);

                for (auto&& itr : destList)
                {
                    float angle = sapPuddle->GetAngle(itr);
                    summonDestList.push_back(SapplingTrigger(angle, itr->GetGUID()));
                }

                summonDestList.sort([](SapplingTrigger t1, SapplingTrigger t2) { return t1.first < t2.first; });

                Talk(SAY_AGGRO);
                events.ScheduleEvent(EVENT_SUMMON_GLOBULES, 10000);
                events.ScheduleEvent(EVENT_DETONATE, 30000);
                _EnterCombat();
            }

            void JustSummoned(Creature* summon) OVERRIDE
            {
                if (summon->GetEntry() == NPC_SAPPLING)
                {
                    if (Creature* puddle = Creature::GetCreature(*me, puddleGUID))
                    {
                        summon->SetReactState(REACT_PASSIVE);
                        Movement::MoveSplineInit init(summon);
                        init.MoveTo(puddle->GetPositionX(), puddle->GetPositionY(), puddle->GetPositionZ());

                        init.SetWalk(true);
                        init.SetVelocity(2.0f);
                        init.Launch();
                    }
                }
            }

            void KilledUnit(Unit* victim) OVERRIDE
            {
                if (victim->GetTypeId() == TypeID::TYPEID_PLAYER)
                    Talk(SAY_SLAY);
            }

            void JustDied(Unit* /*killer*/) OVERRIDE
            {
                Talk(SAY_DEATH);
                if (Creature* puddle = Creature::GetCreature(*me, puddleGUID))
                    puddle->DespawnOrUnsummon();
                ClearDebuffs();
                _JustDied();
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (visualTimer)
                {
                    if (visualTimer <= diff)
                    {
                        DoCast(me, SPELL_DETONATE_VISUAL, false);
                        visualTimer = 0;
                    } else visualTimer -= diff;
                }

                if (!UpdateVictim())
                    return;

                events.Update(diff);

                if (me->HasUnitState(UNIT_STATE_CASTING))
                    return;

                if (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_DETONATE:
                            Talk(SAY_DETONATE);
                            DoCast(me, SPELL_DETONATE, false);
                            events.ScheduleEvent(EVENT_DETONATE, 45500);
                            break;
                        case EVENT_SUMMON_GLOBULES:
                        {
                            // We need to summon them at random 3 dest NPCS
                            // The summon position pattern looks similar to the Mercedes Logo
                            // First, get a random starting point
                            auto itr = summonDestList.begin();
                            std::advance(itr, urand(0, summonDestList.size() / 3));
                            float lastAngle = -10.0f;
                            float minSectorAngle = 100.0f * M_PI / 180.0f;
                            uint8 count = 3;

                            for (int i = 0; i < 13; ++i)
                            {
                                if (itr->first < lastAngle)
                                {
                                    // passed the 2xPI
                                    lastAngle -= M_PI * 2.0f;
                                }

                                if (fabs(itr->first - lastAngle) > minSectorAngle)
                                {
                                    lastAngle = itr->first;
                                    if (Creature* trigger = Creature::GetCreature(*me, itr->second))
                                        DoCast(trigger, SPELL_SUMMON_SAPLING, true);

                                    if (!--count)
                                        break;
                                }

                                if (++itr == summonDestList.end())
                                    itr = summonDestList.begin();

                            }
                            // alexkulya's DB has no text for the globule emote (group 5), so none is sent.
                            events.ScheduleEvent(EVENT_SUMMON_GLOBULES, 45500);

                            break;
                        }
                        default:
                            break;
                    }
                }

                DoMeleeAttackIfReady();

                // Room check
                if (evadeCheckCooldown <= diff)
                    evadeCheckCooldown = 2500;
                else
                {
                    evadeCheckCooldown -= diff;
                    return;
                }

                if (!me->IsWithinDist2d(1529.520020f, 5163.240234f, 30.0f))
                    EnterEvadeMode();
            }

        private:
            uint32 evadeCheckCooldown;
            uint32 visualTimer;
            std::list<SapplingTrigger > summonDestList;
            uint64 puddleGUID;
            bool introDone;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new boss_vizier_jinbakAI(creature);
        }
};


class npc_sap_globule : public CreatureScript
{
    enum Spells
    {
        SPELL_SAP_RESIDUE           = 120070,
    };

    public:
        npc_sap_globule() : CreatureScript("npc_sap_globule") { }

        struct npc_sap_globuleAI : public ScriptedAI
        {
            npc_sap_globuleAI(Creature* creature) : ScriptedAI(creature) { }

            void InitializeAI() OVERRIDE
            {
                done = false;
            }

            void IsSummonedBy(Unit* summoner) OVERRIDE
            {
                // The engine already told Jin'bak when he is the summoner.
                if (summoner && summoner->GetEntry() == NPC_JINBAK)
                    return;

                if (Creature* jinbak = me->FindNearestCreature(NPC_JINBAK, 500.0f))
                    if (jinbak->AI())
                        jinbak->AI()->JustSummoned(me);
            }

            void SpellHit(Unit*  caster, SpellInfo const* spell) OVERRIDE
            {
                if (!done && spell->Id == SPELL_SAP_RESIDUE)
                {
                    // Set hit only if target near with pool, cuz this spell has 100y range lol
                    if (me->GetExactDist2d(caster) < 4.0f * caster->GetObjectScale())
                    {
                        done = true;
                        if (Creature* puddle = caster->ToCreature())
                            if (puddle->AI())
                                puddle->AI()->DoAction(1);
                        DoCast(me, SPELL_SAPPLING_SUMMON_VISUAL, true);
                        me->DespawnOrUnsummon(500);
                    }
                }
            }

            void UpdateAI(uint32 diff) OVERRIDE  { }

        private:
            bool done;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_sap_globuleAI(creature);
        }
};

class npc_sap_puddle : public CreatureScript
{
    enum
    {
        SPELL_RESIDUE_DOT           = 119941
    };

    public:
        npc_sap_puddle() : CreatureScript("npc_sap_puddle") { }

        struct npc_sap_puddleAI : public ScriptedAI
        {
            npc_sap_puddleAI(Creature* creature) : ScriptedAI(creature) { }

            void Reset() OVERRIDE
            {
                me->SetReactState(REACT_PASSIVE);
                skipTick = 0;
            }

            void DoAction(int32 actionId) OVERRIDE
            {
                if (actionId == 1)
                {
                    skipTick = 3000;
                    Aura * growAura = me->GetAura(SPELL_GROW);
                    if (!growAura)
                        growAura = me->AddAura(SPELL_GROW, me); // applies the aura to the puddle, unlike a bare Aura::TryCreate

                    if (growAura)
                        growAura->ModStackAmount(3); // TODO: find proper value
                }
            }

            void SpellHitTarget(Unit* target, SpellInfo const* spell) OVERRIDE
            {
                if (!skipTick && target->GetTypeId() == TypeID::TYPEID_PLAYER && spell->Id == SPELL_RESIDUE_DOT)
                    if (Aura * growAura = me->GetAura(SPELL_GROW))
                    {
                        int32 stackAmt = growAura->GetStackAmount();
                        growAura->SetStackAmount(std::max(stackAmt - 3, 1));// 3 Per player each tick
                    }
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (skipTick)
                {
                    if (skipTick <= diff)
                    {
                        skipTick = 0;
                    } else skipTick -= diff;
                }
            }
        private:
            uint32 skipTick;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_sap_puddleAI(creature);
        }
};


class spell_sap_residue : public SpellScriptLoader
{
    public:
        spell_sap_residue() : SpellScriptLoader("spell_sap_residue") { }

        class spell_sap_residue_SpellScript : public SpellScript
        {
            PrepareSpellScript(spell_sap_residue_SpellScript);

            void FilterTargets(std::list<WorldObject*>& targets)
            {
                if (Unit*  caster = GetCaster())
                {
                    float dist = 4.0f * caster->GetObjectScale();

                    if (!targets.empty())
                        targets.remove_if ([&caster, &dist](const WorldObject * unit) { return unit->GetExactDist2d(caster) > dist; });
                }
            }

            void Register() OVERRIDE
            {
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_sap_residue_SpellScript::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
            }
        };

        SpellScript* GetSpellScript() const OVERRIDE
        {
            return new spell_sap_residue_SpellScript();
        }
};

// Detonate - 120001
class spell_jinbak_detonate : public SpellScriptLoader
{
    enum
    {
        SPELL_DETONATE_DAMAGE           = 120002
    };

    public:
        spell_jinbak_detonate() : SpellScriptLoader("spell_jinbak_detonate") { }

        class spell_jinbak_detonate_AuraScript : public AuraScript
        {
            PrepareAuraScript(spell_jinbak_detonate_AuraScript);

            void OnTick(AuraEffect const* aurEff)
            {
                if (Unit*  target = GetTarget())
                {
                    // The sap puddle holds Detonate (conditions row of 120001) and the Grow stacks.
                    Creature* puddle = target->FindNearestCreature(NPC_SAP_PUDDLE, 500.0f);
                    uint32 stackAmount = std::max<uint32>(1, puddle ? puddle->GetAuraCount(SPELL_GROW) : 0);
                    bool isHeroic = !target->GetMap()->IsRegularDifficulty();
                    int32 damage = (isHeroic ? 25500 : 8500) * stackAmount;
                    target->CastCustomSpell(target, SPELL_DETONATE_DAMAGE, &damage, NULL, NULL, true);
                    if (puddle)
                        puddle->RemoveAurasDueToSpell(SPELL_GROW);
                }
            }

            void Register() OVERRIDE
            {
                OnEffectPeriodic += AuraEffectPeriodicFn(spell_jinbak_detonate_AuraScript::OnTick, EFFECT_0, SPELL_AURA_PERIODIC_DUMMY);
            }
        };

        AuraScript* GetAuraScript() const OVERRIDE
        {
            return new spell_jinbak_detonate_AuraScript();
        }
};

void AddSC_boss_vizier_jinbak()
{
    new boss_vizier_jinbak();
    new npc_sap_globule();
    new npc_sap_puddle();
    new spell_sap_residue();
    new spell_jinbak_detonate();
}
