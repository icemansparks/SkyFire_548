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
#include "AreaTrigger.h"
#include "DynamicObject.h"
#include "MoveSplineInit.h"
#include "Opcodes.h"
#include "Player.h"
#include "siege_of_niuzao_temple.h"

static const Position bridgePos[] =
{
    {1888.998f, 5177.15f, 143.3173f, 0.0f},
    {1808.063f, 5251.847f, 142.6636f, 0.0f}
};

class boss_wing_leader_neronok : public CreatureScript
{
    enum Yells
    {
        SAY_AGGRO,
        SAY_FLIGHT,
        SAY_WIPE,
        SAY_DEATH,
        SAY_SLAY
    };

    enum Spells
    {
        SPELL_HURL_BRICK        = 121762,
        SPELL_CAUSTIC_PITCH     = 121443,
        SPELL_QUICK_DRY_RESIN   = 121447,
        SPELL_GUSTING_WINDS     = 121282,
    };

    enum Events
    {
        EVENT_HAUL_BRICK        = 1,
        EVENT_CAUSTIC_PITCH,
        EVENT_QUICK_DRY_RESIN,
        EVENT_GUSTING_WINDS,
        EVENT_FLY_OTHER_END,
        EVENT_LAND,
        EVENT_RE_ENGAGE,
    };

    enum
    {
        EVENT_GROUP_MOVEMENT        = 1,
        EVENT_GROUP_COMBAT          = 2,

        ACTION_INTERRUPT            = 1,
        NPC_CHUM_KIU                = 64517
    };

    public:
        boss_wing_leader_neronok() : CreatureScript("boss_wing_leader_neronok") { }

        struct boss_wing_leader_neronokAI : public BossAI
        {
            boss_wing_leader_neronokAI(Creature* creature) : BossAI(creature, BOSS_NERONOK)
            {
                SetCombatMovement(false);
            }

            uint8 phase, side;
            bool interrupted, HasFly;

            void Reset() OVERRIDE
            {
                interrupted = false;
                side        = 0;
                phase       = 0;
                HasFly      = false;
                SetCombatMovement(false);
                events.Reset();
                me->SetCanFly(false);
                me->SetDisableGravity(false);
                me->SetReactState(REACT_AGGRESSIVE);
                me->SetSpeed(MOVE_FLIGHT, 5.5f, true);
                me->ApplySpellImmune(0, IMMUNITY_MECHANIC, MECHANIC_INTERRUPT, true);
                me->ApplySpellImmune(0, IMMUNITY_EFFECT, SPELL_EFFECT_INTERRUPT_CAST, true);
                _Reset();
            }

            void ClearDebuffs()
            {
                if (AreaTrigger* trigger = me->GetAreaTrigger(SPELL_GUSTING_WINDS))
                    trigger->SetDuration(0);

                instance->DoRemoveAurasDueToSpellOnPlayers(SPELL_QUICK_DRY_RESIN);
                me->RemoveDynObject(SPELL_CAUSTIC_PITCH);
            }

            void DoAction(int32 actionId) OVERRIDE
            {
                if (actionId == ACTION_INTERRUPT)
                {
                    interrupted = true;
                    events.CancelEvent(EVENT_GUSTING_WINDS);
                    if (AreaTrigger* trigger = me->GetAreaTrigger(SPELL_GUSTING_WINDS))
                        trigger->SetDuration(0);
                }
            }

            void DamageTaken(Unit* /*attacker*/, uint32& damage) OVERRIDE
            {
                if (side < 2)
                {
                    uint8 threshold = side > 0 ? 40 : 70;
                    if (me->HealthBelowPctDamaged(threshold, damage) && !HasFly)
                    {
                        HasFly = true;
                        me->InterruptNonMeleeSpells(true); // a channeled Gusting Winds would hold him at the first point
                        interrupted = false;
                        Talk(SAY_FLIGHT);
                        me->SetReactState(REACT_PASSIVE);
                        me->AttackStop();
                        me->SetTarget(0);
                        me->SetCanFly(true);
                        me->SetDisableGravity(true);
                        me->GetMotionMaster()->MovePoint(0, bridgePos[phase]);
                        events.CancelEventGroup(EVENT_GROUP_COMBAT);
                        events.CancelEventGroup(EVENT_GROUP_MOVEMENT);
                    }
                }
            }

            void MovementInform(uint32 type, uint32 pointId) OVERRIDE
            {
                if (type != POINT_MOTION_TYPE)
                    return;

                switch (pointId)
                {
                    case 0:
                        events.ScheduleEvent(EVENT_FLY_OTHER_END, 100, EVENT_GROUP_MOVEMENT);
                        break;
                    case 1:
                        side++;
                        break;
                }
            }

            void KilledUnit(Unit* victim) OVERRIDE
            {
                if (victim->GetTypeId() == TypeID::TYPEID_PLAYER)
                    Talk(SAY_SLAY);
            }

            void JustReachedHome() OVERRIDE
            {
                Talk(SAY_WIPE);
                _JustReachedHome();
            }

            void EnterEvadeMode() OVERRIDE
            {
                ClearDebuffs();
                BossAI::EnterEvadeMode();
            }

            void JustDied(Unit* /*killer*/) OVERRIDE
            {
                ClearDebuffs();
                Talk(SAY_DEATH);
                _JustDied();

                me->SummonCreature(NPC_CHUM_KIU, 1851.226f, 5214.163f, 131.2519f, 4.03f);
            }

            void EnterCombat(Unit* /*who*/) OVERRIDE
            {
                Talk(SAY_AGGRO);
                // Gusting Winds is deliberately absent here: alexkulya's script starts it only after each bridge flight (EVENT_RE_ENGAGE).
                events.ScheduleEvent(EVENT_HAUL_BRICK, 1000, EVENT_GROUP_COMBAT);
                events.ScheduleEvent(EVENT_CAUSTIC_PITCH, 3000, EVENT_GROUP_COMBAT);
                events.ScheduleEvent(EVENT_QUICK_DRY_RESIN, 8000, EVENT_GROUP_COMBAT);
                _EnterCombat();
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (!UpdateVictim())
                    return;

                events.Update(diff);

                if (me->HasUnitState(UNIT_STATE_CASTING))
                    return;

                while (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_HAUL_BRICK:
                            if (Unit* victim = me->GetVictim())
                                if (!victim->IsWithinMeleeRange(me))
                                    DoCast(victim, SPELL_HURL_BRICK, false);

                            events.ScheduleEvent(EVENT_HAUL_BRICK, 2000, EVENT_GROUP_COMBAT);
                            break;
                        case EVENT_CAUSTIC_PITCH:
                            if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM))
                            {
                                // his own height keeps the pool on the bridge when the target jumps
                                me->CastSpell(target->GetPositionX(), target->GetPositionY(), me->GetPositionZ(), SPELL_CAUSTIC_PITCH, true);
                            }
                            events.ScheduleEvent(EVENT_CAUSTIC_PITCH, 5000, EVENT_GROUP_COMBAT);
                            break;
                        case EVENT_QUICK_DRY_RESIN:
                            if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 0, 150.0f, true))
                                DoCast(target, SPELL_QUICK_DRY_RESIN, false);

                            events.ScheduleEvent(EVENT_QUICK_DRY_RESIN, 8000, EVENT_GROUP_COMBAT);
                            break;
                        case EVENT_GUSTING_WINDS:
                            if (interrupted)
                                break;

                            DoCast(me, SPELL_GUSTING_WINDS, false);
                            events.ScheduleEvent(EVENT_GUSTING_WINDS, 10000, EVENT_GROUP_COMBAT);
                            break;
                        case EVENT_FLY_OTHER_END:
                            me->GetMotionMaster()->MovePoint(1, bridgePos[side > 0 ? --phase : ++phase]);
                            events.ScheduleEvent(EVENT_LAND, me->GetSplineDuration() + 500, EVENT_GROUP_MOVEMENT);
                            break;
                        case EVENT_LAND:
                        {
                            Position pos;
                            pos.Relocate(me);
                            pos.m_positionZ = me->GetMap()->GetHeight(me->GetPhaseMask(), pos.GetPositionX(), pos.GetPositionY(), pos.GetPositionZ(), true);
                            me->GetMotionMaster()->MoveLand(2, pos);
                            events.ScheduleEvent(EVENT_RE_ENGAGE, me->GetSplineDuration() + 500, EVENT_GROUP_MOVEMENT);
                            break;
                        }
                        case EVENT_RE_ENGAGE:
                            HasFly = false;
                            me->SetCanFly(false);
                            me->SetDisableGravity(false);
                            me->SetReactState(REACT_AGGRESSIVE);

                            events.ScheduleEvent(EVENT_HAUL_BRICK, 1000, EVENT_GROUP_COMBAT);
                            events.ScheduleEvent(EVENT_CAUSTIC_PITCH, 3000, EVENT_GROUP_COMBAT);
                            events.ScheduleEvent(EVENT_QUICK_DRY_RESIN, 8000, EVENT_GROUP_COMBAT);
                            events.ScheduleEvent(EVENT_GUSTING_WINDS, 2000, EVENT_GROUP_COMBAT);
                            break;
                        default:
                            break;
                    }
                }

                DoMeleeAttackIfReady();
            }
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new boss_wing_leader_neronokAI(creature);
        }
};

enum QuickDryResin
{
    SPELL_ENCASED_IN_RESIN      = 121448,
    SPELL_SCREEN_EFFECT         = 122063,
    SPELL_INVIGORATED           = 121449,
    SPELL_QUICK_DRY_RESIN_AURA  = 121447,

    // Start and gain per second are those of the spell's power bar, UnitPowerBar.dbc 176
    RESIN_START                 = 50,
    RESIN_GAIN                  = 2,
    RESIN_HARDENED              = 100,
    RESIN_SCREEN_EFFECT         = 80,
    RESIN_BROKEN                = 10,
    // No 5.4.8 source gives this value
    RESIN_LOSS_PER_JUMP         = 10
};

// Quick-Dry Resin - 121447
class spell_quick_dry_resin : public SpellScriptLoader
{
    public:
        spell_quick_dry_resin() : SpellScriptLoader("spell_quick_dry_resin") { }

        class spell_quick_dry_resin_AuraScript : public AuraScript
        {
            PrepareAuraScript(spell_quick_dry_resin_AuraScript);

            void PeriodicTick(AuraEffect const* /*aurEff*/)
            {
                Unit* target = GetTarget();
                int32 const power = target->GetPower(POWER_ALTERNATE_POWER) + RESIN_GAIN;

                if (power >= RESIN_HARDENED)
                {
                    target->RemoveAurasDueToSpell(SPELL_QUICK_DRY_RESIN_AURA);
                    target->CastSpell(target, SPELL_ENCASED_IN_RESIN, true);
                    return;
                }

                target->SetPower(POWER_ALTERNATE_POWER, power);

                if (power >= RESIN_SCREEN_EFFECT && !target->HasAura(SPELL_SCREEN_EFFECT))
                    target->CastSpell(target, SPELL_SCREEN_EFFECT, true);
            }

            void OnApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
            {
                GetTarget()->SetPower(POWER_ALTERNATE_POWER, RESIN_START);
            }

            void OnRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
            {
                GetTarget()->RemoveAurasDueToSpell(SPELL_SCREEN_EFFECT);
            }

            void Register() OVERRIDE
            {
                // After the handler of the power bar effect, which sets the maximum
                AfterEffectApply += AuraEffectApplyFn(spell_quick_dry_resin_AuraScript::OnApply, EFFECT_1, SPELL_AURA_ENABLE_ALT_POWER, AURA_EFFECT_HANDLE_REAL);
                OnEffectRemove += AuraEffectRemoveFn(spell_quick_dry_resin_AuraScript::OnRemove, EFFECT_0, SPELL_AURA_PERIODIC_DAMAGE, AURA_EFFECT_HANDLE_REAL);
                OnEffectPeriodic += AuraEffectPeriodicFn(spell_quick_dry_resin_AuraScript::PeriodicTick, EFFECT_0, SPELL_AURA_PERIODIC_DAMAGE);
            }
        };

        AuraScript* GetAuraScript() const OVERRIDE
        {
            return new spell_quick_dry_resin_AuraScript();
        }
};

// "Jump to prevent the resin from hardening!"
class player_quick_dry_resin_jump : public PlayerScript
{
    public:
        player_quick_dry_resin_jump() : PlayerScript("player_quick_dry_resin_jump") { }

        void OnMovementApplied(Player* player, Unit* mover, MovementInfo const& /*movement*/, uint16 opcode) OVERRIDE
        {
            if (opcode != MSG_MOVE_JUMP || mover != player || !player->HasAura(SPELL_QUICK_DRY_RESIN_AURA))
                return;

            int32 const power = player->GetPower(POWER_ALTERNATE_POWER) - RESIN_LOSS_PER_JUMP;
            if (power > RESIN_BROKEN)
            {
                player->SetPower(POWER_ALTERNATE_POWER, power);
                return;
            }

            player->RemoveAurasDueToSpell(SPELL_QUICK_DRY_RESIN_AURA);
            player->CastSpell(player, SPELL_INVIGORATED, true);
        }
};

// Gusting Winds - 121282
class spell_neronok_gusting_winds : public SpellScriptLoader
{
    public:
        spell_neronok_gusting_winds() : SpellScriptLoader("spell_neronok_gusting_winds") { }

        class spell_neronok_gusting_winds_AuraScript : public AuraScript
        {
            PrepareAuraScript(spell_neronok_gusting_winds_AuraScript);

            void OnApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
            {
                if (Unit* owner = GetUnitOwner())
                {
                    owner->ApplySpellImmune(0, IMMUNITY_MECHANIC, MECHANIC_INTERRUPT, false);
                    owner->ApplySpellImmune(0, IMMUNITY_EFFECT, SPELL_EFFECT_INTERRUPT_CAST, false);
                }
            }

            void OnRemove(AuraEffect const* aurEff, AuraEffectHandleModes /*mode*/)
            {
                if (Unit* owner = GetUnitOwner())
                {
                    owner->ApplySpellImmune(0, IMMUNITY_MECHANIC, MECHANIC_INTERRUPT, true);
                    owner->ApplySpellImmune(0, IMMUNITY_EFFECT, SPELL_EFFECT_INTERRUPT_CAST, true);

                    if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_CANCEL
                        && GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_ENEMY_SPELL)
                        return;

                    if (Creature* creature = owner->ToCreature())
                        creature->AI()->DoAction(1);
                }
            }

            void Register() OVERRIDE
            {
                OnEffectApply += AuraEffectApplyFn(spell_neronok_gusting_winds_AuraScript::OnApply, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
                OnEffectRemove += AuraEffectRemoveFn(spell_neronok_gusting_winds_AuraScript::OnRemove, EFFECT_0, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
            }
        };

        AuraScript* GetAuraScript() const OVERRIDE
        {
            return new spell_neronok_gusting_winds_AuraScript();
        }
};

// 343. Summoned by 121282 - Gusting Winds
class sat_neronok_gusting_winds : public IAreaTriggerAura
{
    bool CheckTriggering(WorldObject* triggering) OVERRIDE
    {
        return triggering && triggering->ToPlayer() && triggering->ToPlayer()->IsAlive();
    }

    void OnTriggeringUpdate(WorldObject* triggering) OVERRIDE
    {
        if (Player* target = triggering->ToPlayer())
        {
            if (Unit* caster = GetCaster())
            {
                if (!target->HasForcedMovement())
                    target->SendApplyMovementForce(true, *caster, -playerBaseMoveSpeed[MOVE_RUN]);
            }
        }
    }

    void OnTriggeringRemove(WorldObject* triggering) OVERRIDE
    {
        if (Player* target = triggering->ToPlayer())
            target->SendApplyMovementForce(false, *target); // the position is not sent on removal
    }
};

// The way of Chum Kiu over the bridge
static Position const chumKiuPath[] =
{
    { 1851.93f, 5214.89f, 131.169f, 0.0f },
    { 1851.16f, 5214.26f, 131.169f, 0.0f },
    { 1847.3f,  5209.29f, 131.169f, 0.0f },
    { 1848.58f, 5203.1f,  131.169f, 0.0f },
    { 1855.8f,  5199.65f, 131.234f, 0.0f },
    { 1864.0f,  5197.16f, 131.234f, 0.0f },
    { 1872.96f, 5188.56f, 131.234f, 0.0f },
    { 1874.48f, 5181.34f, 131.234f, 0.0f },
    { 1870.9f,  5172.17f, 134.295f, 0.0f }
};

// Shado-Master Chum Kiu - 64517, comes stealthed after Ner'onok's death to take the quests
class npc_chum_kiu : public CreatureScript
{
    public:
        npc_chum_kiu() : CreatureScript("npc_chum_kiu") { }

        struct npc_chum_kiuAI : public ScriptedAI
        {
            npc_chum_kiuAI(Creature* creature) : ScriptedAI(creature)
            {
                unstealthTimer = 0;
            }

            void IsSummonedBy(Unit* /*summoner*/) OVERRIDE
            {
                me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_QUESTGIVER);

                Movement::MoveSplineInit init(me);
                init.Path().push_back(G3D::Vector3(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ()));
                for (Position const& point : chumKiuPath)
                    init.Path().push_back(G3D::Vector3(point.GetPositionX(), point.GetPositionY(), point.GetPositionZ()));

                init.SetWalk(false);
                init.SetVelocity(3.0f);
                unstealthTimer = init.Launch() + 1000;
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (!unstealthTimer)
                    return;

                if (unstealthTimer > diff)
                {
                    unstealthTimer -= diff;
                    return;
                }

                unstealthTimer = 0;
                me->SetFacingTo(0.4886922f);
                me->RemoveAllAuras();
                me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_QUESTGIVER);
            }

        private:
            uint32 unstealthTimer;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_chum_kiuAI(creature);
        }
};

void AddSC_boss_wing_leader_neronok()
{
    new boss_wing_leader_neronok();
    new spell_quick_dry_resin();
    new player_quick_dry_resin_jump();
    new spell_neronok_gusting_winds();
    new atrigger_script<sat_neronok_gusting_winds>("sat_neronok_gusting_winds");
    new npc_chum_kiu();
}
