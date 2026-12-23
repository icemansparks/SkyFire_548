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
#include "Player.h"
#include "siege_of_niuzao_temple.h"

enum
{
    ACTION_BULWARK_BREAKS       = 10,
    NPC_SIEGE_EXPLOSIVE         = 61452,
    NPC_REINFORCEMENTS_STALKER  = 61483,
    NPC_BLADE_RUSH_STALKER      = 63720,
    POINT_BULWARK               = 10,
    AREA_FORWARD_ASSAULT_CAMP   = 6411
};

static const Position reinforcements[4] =
{
    {1741.793f, 5338.747f, 136.2742f, 4.686225f },
    {1727.012f, 5342.524f, 138.5872f, 4.686225f },
    {1733.038f, 5332.926f, 136.088f, 4.686225f },
    {1750.8f, 5332.092f, 134.8477f, 4.686225f}
};

class boss_general_pavalak : public CreatureScript
{
    enum Yells
    {
        SAY_INTRO,
        SAY_AGGRO,
        SAY_BULWARK,
        SAY_SLAY,
        SAY_DEATH
    };

    enum Spells
    {
        SPELL_BULWARK           = 119476,
        SPELL_BLADE_RUSH_EFF    = 124283, // condition targets 63720
        SPELL_BLADE_RUSH_DUMMY  = 124291,
        SPELL_BLADE_RUSH_CHARGE = 124312,
        SPELL_BLADE_RUSH_VISUAL = 124307,
        SPELL_BLADE_RUSH_DAMAGE = 124290,
        SPELL_TEMPEST           = 119875
    };

    enum Events
    {
        EVENT_GROUP_COMBAT      = 1, // an event group, not an event id

        EVENT_BLADE_RUSH        = 1,
        EVENT_BLADE_RUSH_CAST,
        EVENT_BLADE_RUSH_CHARGE,
        EVENT_BLADE_RUSH_DAMAGE,
        EVENT_BLADE_RUSH_END,
        EVENT_TEMPEST,
        EVENT_PLAYER_CHECK,
        EVENT_BULWARK_END
    };

    public:
        boss_general_pavalak() : CreatureScript("boss_general_pavalak") { }

        struct boss_general_pavalakAI : public BossAI
        {
            boss_general_pavalakAI(Creature* creature) : BossAI(creature, BOSS_PAVALAK)
            {
                introDone = false;
                walksToBulwark = false;
            }

            void Reset() OVERRIDE
            {
                phase = 0;
                rushTargetGUID = 0;
                walksToBulwark = false;
                me->SetReactState(REACT_AGGRESSIVE);
                _Reset();
            }

            void EnterCombat(Unit* /*who*/) OVERRIDE
            {
                Talk(SAY_AGGRO);
                events.ScheduleEvent(EVENT_BLADE_RUSH, 10000, EVENT_GROUP_COMBAT);
                events.ScheduleEvent(EVENT_TEMPEST, 15000, EVENT_GROUP_COMBAT);
                _EnterCombat();
            }

            void DoAction(int32 actionId) OVERRIDE
            {
                if (actionId == ACTION_BULWARK_BREAKS)
                {
                    events.ScheduleEvent(EVENT_BLADE_RUSH, 10000, EVENT_GROUP_COMBAT);
                    events.ScheduleEvent(EVENT_TEMPEST, 15000, EVENT_GROUP_COMBAT);
                    events.RescheduleEvent(EVENT_PLAYER_CHECK, 5000);
                    summons.DespawnEntry(NPC_REINFORCEMENTS_STALKER);
                    me->SetReactState(REACT_AGGRESSIVE);
                    events.ScheduleEvent(EVENT_BULWARK_END, 200);
                }
            }

            void MoveInLineOfSight(Unit* who) OVERRIDE
            {
                if (!introDone && who->GetTypeId() == TypeID::TYPEID_PLAYER && me->IsWithinDist2d(who, 50.0f))
                {
                    Talk(SAY_INTRO);
                    introDone = true;
                }
                BossAI::MoveInLineOfSight(who);
            }

            void JustDied(Unit* /*killer*/) OVERRIDE
            {
                Talk(SAY_DEATH);
                _JustDied();
            }

            void KilledUnit(Unit* victim) OVERRIDE
            {
                if (victim->GetTypeId() == TypeID::TYPEID_PLAYER)
                    Talk(SAY_SLAY);
            }

            void SpellHitTarget(Unit* target, SpellInfo const* spell) OVERRIDE
            {
                if (spell->Id == SPELL_BLADE_RUSH_DUMMY && !walksToBulwark)
                {
                    me->SetFacingToObject(target);
                    target->CastSpell(target, SPELL_BLADE_RUSH_VISUAL, true);
                    target->CastSpell(target, SPELL_BLADE_RUSH_DAMAGE, true);
                    events.ScheduleEvent(EVENT_BLADE_RUSH_CHARGE, 200, EVENT_GROUP_COMBAT);
                }
            }

            void DamageTaken(Unit* /*attacker*/, uint32& damage) OVERRIDE
            {
                if (phase < 2)
                {
                    // Use bulwark at 65 and 35 %
                    uint32 healthChk = phase ? 35 : 65;

                    if (me->HealthBelowPctDamaged(healthChk, damage))
                    {
                        damage = 0;
                        me->SetHealth(me->CountPctFromMaxHealth(healthChk));

                        // Still on the way to the first Bulwark: hold him at 35 % so the second one follows it
                        if (walksToBulwark)
                            return;

                        ++phase;
                        walksToBulwark = true;
                        me->InterruptNonMeleeSpells(true);
                        events.CancelEventGroup(EVENT_GROUP_COMBAT);
                        events.CancelEvent(EVENT_BULWARK_END); // the hit that broke the first Bulwark can start the second walk
                        me->SetReactState(REACT_PASSIVE);
                        me->GetMotionMaster()->MovePoint(POINT_BULWARK, 1701.693f, 5242.439f, 123.9606f);
                    }
                }
            }

            void MovementInform(uint32 type, uint32 pointId) OVERRIDE
            {
                if (type == POINT_MOTION_TYPE)
                {
                    if (pointId == EVENT_CHARGE)
                    {
                        me->StopMoving();
                        me->AttackStop();
                        // A charge that was under way at the health threshold: the walk to the Bulwark starts now
                        if (walksToBulwark)
                            return;
                        events.RescheduleEvent(EVENT_BLADE_RUSH_DAMAGE, 200, EVENT_GROUP_COMBAT);
                    }
                    else if (pointId == POINT_BULWARK)
                    {
                        Talk(SAY_BULWARK);
                        walksToBulwark = false;
                        DoCast(me, SPELL_BULWARK, false); // spell_linked_spell adds the Bombardment

                        // Reinforcement waves
                        for (auto&& itr : reinforcements)
                            me->SummonCreature(NPC_REINFORCEMENTS_STALKER, itr);
                    }
                }
            }

            void JustSummoned(Creature* summon) OVERRIDE
            {
                // Only tracked, so that it goes with the other summons; it does not fight
                if (summon->GetEntry() == NPC_SIEGE_EXPLOSIVE)
                {
                    summons.Summon(summon);
                    return;
                }

                if (summon->GetEntry() == NPC_BLADE_RUSH_STALKER)
                {
                    rushTargetGUID = summon->GetGUID();
                    me->SetTarget(summon->GetGUID());
                    me->SetFacingToObject(summon);
                    events.ScheduleEvent(EVENT_BLADE_RUSH_CAST, 500, EVENT_GROUP_COMBAT);
                }

                BossAI::JustSummoned(summon);
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (!UpdateVictim())
                    return;

                events.Update(diff);

                if (me->HasUnitState(UNIT_STATE_CASTING))
                    return;

                if (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_BLADE_RUSH:
                        {
                            // caster selector
                            Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, BladeRushPredicate(me));

                            if (!target)
                                target = SelectTarget(SELECT_TARGET_RANDOM, 0, 50.0f, true);

                            if (target)
                            {
                                me->SetReactState(REACT_PASSIVE);
                                events.DelayEvents(15000);
                                me->SummonCreature(NPC_BLADE_RUSH_STALKER, *target, TempSummonType::TEMPSUMMON_TIMED_DESPAWN, 15000);
                                me->GetMotionMaster()->Clear();
                                me->GetMotionMaster()->MoveIdle();
                                me->StopMoving();
                                me->AttackStop();
                                events.ScheduleEvent(EVENT_BLADE_RUSH_END, 30000, EVENT_GROUP_COMBAT);
                            }

                            events.ScheduleEvent(EVENT_BLADE_RUSH, 30000, EVENT_GROUP_COMBAT);
                            break;
                        }
                        case EVENT_BLADE_RUSH_CAST:
                            if (Creature* rushTarget = Creature::GetCreature(*me, rushTargetGUID))
                                DoCast(rushTarget, SPELL_BLADE_RUSH_EFF, false);
                            break;
                        case EVENT_BLADE_RUSH_CHARGE:
                            if (Creature* rushTarget = Creature::GetCreature(*me, rushTargetGUID))
                                DoCast(rushTarget, SPELL_BLADE_RUSH_CHARGE, false);
                            break;
                        case EVENT_BLADE_RUSH_DAMAGE:
                            if (Creature* rushTarget = Creature::GetCreature(*me, rushTargetGUID))
                                rushTarget->RemoveAllAuras();
                            events.RescheduleEvent(EVENT_BLADE_RUSH_END, 1000, EVENT_GROUP_COMBAT);
                            break;
                        case EVENT_BLADE_RUSH_END:
                            rushTargetGUID = 0;
                            me->SetReactState(REACT_AGGRESSIVE);
                            if (Unit* victim = me->GetVictim())
                                AttackStart(victim);
                            break;
                        case EVENT_TEMPEST:
                            DoCast(me, SPELL_TEMPEST, false);
                            events.ScheduleEvent(EVENT_TEMPEST, 20000, EVENT_GROUP_COMBAT);
                            break;
                        case EVENT_BULWARK_END:
                            if (Unit* victim = me->GetVictim())
                                me->GetMotionMaster()->MoveChase(victim);
                            break;
                        case EVENT_PLAYER_CHECK:
                        {
                            bool playersAlive = false;
                            Map::PlayerList const &players = me->GetMap()->GetPlayers();
                            for (auto itr = players.begin(); itr != players.end(); ++itr)
                            {
                                if (Player* player = itr->GetSource())
                                    if (player->IsAlive() && !player->IsGameMaster() && player->GetAreaId() == AREA_FORWARD_ASSAULT_CAMP)
                                    {
                                        playersAlive = true;
                                        break;
                                    }
                            }

                            if (!playersAlive)
                                EnterEvadeMode();
                            else
                                events.ScheduleEvent(EVENT_PLAYER_CHECK, 5000);
                            break;
                        }
                        default:
                            break;
                    }
                }

                DoMeleeAttackIfReady();
            }

        private:
            bool introDone;
            bool walksToBulwark;
            int8 phase;
            uint64 rushTargetGUID;

            struct BladeRushPredicate
            {
                public:
                    BladeRushPredicate(Creature const* me) : _me(me) { }
                    bool operator()(Unit const* target) const
                    {
                        return target && target->GetTypeId() == TypeID::TYPEID_PLAYER && target->GetDistance2d(_me) > 6.0f;
                    }

                private:
                    Creature const* _me;
            };
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new boss_general_pavalakAI(creature);
        }
};

// Bulwark - 119476
class spell_general_pavalak_bulwark : public SpellScriptLoader
{
    public:
        spell_general_pavalak_bulwark() : SpellScriptLoader("spell_general_pavalak_bulwark") { }

        class spell_general_pavalak_bulwark_AuraScript : public AuraScript
        {
            PrepareAuraScript(spell_general_pavalak_bulwark_AuraScript);

            void OnRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
            {
                if (Unit* target = GetTarget())
                    if (Creature* creatureTarget = target->ToCreature())
                        creatureTarget->AI()->DoAction(ACTION_BULWARK_BREAKS);
            }

            void Register() OVERRIDE
            {
                OnEffectRemove += AuraEffectRemoveFn(spell_general_pavalak_bulwark_AuraScript::OnRemove, EFFECT_0, SPELL_AURA_SCHOOL_ABSORB, AURA_EFFECT_HANDLE_REAL);
            }
        };

        AuraScript* GetAuraScript() const OVERRIDE
        {
            return new spell_general_pavalak_bulwark_AuraScript();
        }
};

// Siege Explosive -- 61452
class npc_pavalak_siege_explosive : public CreatureScript
{
    enum
    {
        SPELL_ARMING_VISUAL_YELLOW  = 88315,
        SPELL_ARMING_VISUAL_ORANGE  = 88316,
        SPELL_ARMING_VISUAL_RED     = 88317,
        SPELL_BOMB_ARMED            = 119702,
        SPELL_DETONATE              = 119703,

        EVENT_ARMING_YELLOW = 1,
        EVENT_ARMING_ORANGE,
        EVENT_ARMING_RED,
        EVENT_ARMED,
        EVENT_DETONATE
    };

    public:
        npc_pavalak_siege_explosive() : CreatureScript("npc_pavalak_siege_explosive") { }

        struct npc_pavalak_siege_explosiveAI : public ScriptedAI
        {
            npc_pavalak_siege_explosiveAI(Creature* creature) : ScriptedAI(creature) { }

            EventMap events;

            void Reset() OVERRIDE
            {
                me->SetReactState(REACT_PASSIVE);
            }

            void IsSummonedBy(Unit* /*summoner*/) OVERRIDE
            {
                events.ScheduleEvent(EVENT_ARMING_YELLOW, 1000);
                me->SetDisplayId(38796);
            }

            void OnSpellClick(Unit* /*clicker*/, bool& /*result*/) OVERRIDE
            {
                me->DisappearAndDie();
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                events.Update(diff);

                if (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_ARMING_YELLOW:
                            DoCast(me, SPELL_ARMING_VISUAL_YELLOW, true);
                            events.ScheduleEvent(EVENT_ARMING_ORANGE, 1000);
                            break;
                        case EVENT_ARMING_ORANGE:
                            DoCast(me, SPELL_ARMING_VISUAL_ORANGE, true);
                            events.ScheduleEvent(EVENT_ARMING_RED, 1000);
                            break;
                        case EVENT_ARMING_RED:
                            DoCast(me, SPELL_ARMING_VISUAL_RED, true);
                            events.ScheduleEvent(EVENT_ARMED, 2000);
                            break;
                        case EVENT_ARMED:
                            DoCast(me, SPELL_BOMB_ARMED, true);
                            me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK);
                            me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NOT_SELECTABLE);
                            events.ScheduleEvent(EVENT_DETONATE, 4000);
                            break;
                        case EVENT_DETONATE:
                            DoCast(me, SPELL_DETONATE, true);
                            me->DespawnOrUnsummon(500);
                            break;
                        default:
                            break;
                    }
                }
            }
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_pavalak_siege_explosiveAI(creature);
        }
};

// Sik'Thik Amber-Sapper - 61484
class npc_pavalak_amber_sapper : public CreatureScript
{
    enum
    {
        SPELL_CARRYING_EXPLOSIVES       = 119698,
        SPELL_SIEGE_EXPLOSIVE_MISSILE   = 119376,
        POINT_TARGET                    = 10
    };

    public:
        npc_pavalak_amber_sapper() : CreatureScript("npc_pavalak_amber_sapper") { }

        struct npc_pavalak_amber_sapperAI : public ScriptedAI
        {
            npc_pavalak_amber_sapperAI(Creature* creature) : ScriptedAI(creature), summonerGUID(0), moveTimer(0) { }

            void Reset() OVERRIDE
            {
                me->SetReactState(REACT_PASSIVE);
            }

            void IsSummonedBy(Unit* summoner) OVERRIDE
            {
                summonerGUID = summoner->GetGUID();
                DoCast(me, SPELL_CARRYING_EXPLOSIVES, true);
                Position pos;
                summoner->GetRandomNearPosition(pos, 40.0f);
                pos.m_positionZ = 143.65f;

                me->GetMotionMaster()->MovePoint(POINT_TARGET, pos);
            }

            // Hands its explosive over to Pa'valak
            void JustSummoned(Creature* summon) OVERRIDE
            {
                if (Creature* pavalak = Creature::GetCreature(*me, summonerGUID))
                    pavalak->AI()->JustSummoned(summon);
            }

            void MovementInform(uint32 type, uint32 pointId) OVERRIDE
            {
                if (type == POINT_MOTION_TYPE && pointId == POINT_TARGET)
                {
                    DoCast(me, SPELL_SIEGE_EXPLOSIVE_MISSILE, false);
                    me->RemoveAurasDueToSpell(SPELL_CARRYING_EXPLOSIVES);
                    moveTimer = 2000;
                }
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (!moveTimer)
                    return;

                if (moveTimer <= diff)
                {
                    me->GetMotionMaster()->MoveTargetedHome();
                    me->DespawnOrUnsummon(5000);
                    moveTimer = 0;
                }
                else
                    moveTimer -= diff;
            }

        private:
            uint64 summonerGUID;
            uint32 moveTimer;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_pavalak_amber_sapperAI(creature);
        }
};

// Where the Amber-Sappers take off
static const Position sapperPos = { 1837.330f, 5235.642f, 176.60643f, 2.62f };

// Bombardment - 119512
class spell_pavalak_bombardment : public SpellScriptLoader
{
    enum
    {
        NPC_AMBER_SAPPER            = 61484
    };

    public:
        spell_pavalak_bombardment() : SpellScriptLoader("spell_pavalak_bombardment") { }

        class spell_pavalak_bombardment_AuraScript : public AuraScript
        {
            PrepareAuraScript(spell_pavalak_bombardment_AuraScript);

            void HandlePeriodic(AuraEffect const* /*aurEff*/)
            {
                if (Unit* target = GetTarget())
                {
                    Position pos = sapperPos;
                    float dist = frand(20.0f, 50.0f);
                    float angle = (float)rand_norm() * static_cast<float>(2 * M_PI);
                    pos.m_positionX += dist * std::cos(angle);
                    pos.m_positionY += dist * std::sin(angle);

                    target->SummonCreature(NPC_AMBER_SAPPER, pos);
                }
            }

            void Register() OVERRIDE
            {
                OnEffectPeriodic += AuraEffectPeriodicFn(spell_pavalak_bombardment_AuraScript::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_TRIGGER_SPELL);
            }
        };

        AuraScript* GetAuraScript() const OVERRIDE
        {
            return new spell_pavalak_bombardment_AuraScript();
        }
};

// Siege Explosive - 119393, the throw of a picked up explosive
class spell_siege_explosive_detonate : public SpellScriptLoader
{
    enum
    {
        SPELL_SIEGE_EXPLOSIVE_THROW = 119386 // lets the client throw; its parent 119388 goes through spell_linked_spell
    };

    public:
        spell_siege_explosive_detonate() : SpellScriptLoader("spell_siege_explosive_detonate") { }

        class spell_siege_explosive_detonate_SpellScript : public SpellScript
        {
            PrepareSpellScript(spell_siege_explosive_detonate_SpellScript);

            void HandleLaunch(SpellEffIndex /*effIndex*/)
            {
                if (Unit* caster = GetCaster())
                    caster->RemoveAurasDueToSpell(SPELL_SIEGE_EXPLOSIVE_THROW);
            }

            void Register() OVERRIDE
            {
                OnEffectLaunch += SpellEffectFn(spell_siege_explosive_detonate_SpellScript::HandleLaunch, EFFECT_0, SPELL_EFFECT_TRIGGER_MISSILE);
            }
        };

        SpellScript* GetSpellScript() const OVERRIDE
        {
            return new spell_siege_explosive_detonate_SpellScript();
        }
};

// Reinforcements Summoner - 61483, hands its Sik'thik Soldiers over to Pa'valak
class npc_pavalak_reinforcements_summoner : public CreatureScript
{
    public:
        npc_pavalak_reinforcements_summoner() : CreatureScript("npc_pavalak_reinforcements_summoner") { }

        struct npc_pavalak_reinforcements_summonerAI : public ScriptedAI
        {
            npc_pavalak_reinforcements_summonerAI(Creature* creature) : ScriptedAI(creature)
            {
                summonerGUID = 0;
            }

            void IsSummonedBy(Unit* summoner) OVERRIDE
            {
                summonerGUID = summoner->GetGUID();
            }

            void JustSummoned(Creature* summon) OVERRIDE
            {
                if (Creature* pavalak = Creature::GetCreature(*me, summonerGUID))
                    pavalak->AI()->JustSummoned(summon);
            }

        private:
            uint64 summonerGUID;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_pavalak_reinforcements_summonerAI(creature);
        }
};

void AddSC_boss_general_pavalak()
{
    new boss_general_pavalak();
    new spell_general_pavalak_bulwark();
    new npc_pavalak_siege_explosive();
    new npc_pavalak_amber_sapper();
    new spell_pavalak_bombardment();
    new spell_siege_explosive_detonate();
    new npc_pavalak_reinforcements_summoner();
}
