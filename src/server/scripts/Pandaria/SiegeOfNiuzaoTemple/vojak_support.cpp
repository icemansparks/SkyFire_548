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
// The helpers of the Commander Vo'jak event: Li and Lo Chu carrying tar kegs, the kegs, the tar puddles, the Amberwing
// and their spell scripts. Yang Ironclaw, the waves and Vo'jak himself are in boss_commander_vojak.cpp.

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "GridNotifiers.h"
#include "InstanceScript.h"
#include "SpellScript.h"
#include "Vehicle.h"
#include "siege_of_niuzao_temple.h"
#include "vojak_support.h"
#include "vojak_support_positions.h"

enum VojakSpells
{
    SPELL_CARRYING_CAUSTIC_TAR  = 123032,
    SPELL_KEG_ACTIVE            = 123215, // keg sparkle visual
    SPELL_KEG_INACTIVE          = 123218,

    SPELL_GRAB_BARREL           = 120405, // condition target keg, triggers SPELL_KEG_ENTER_VEHICLE
    SPELL_KEG_ENTER_VEHICLE     = 120402,
    SPELL_ASSIGNMENT            = 122347, // periodic, find nearest keg target
    SPELL_ASSIGNMENT_EFF        = 122346, // condition target Barrel Target, triggers SPELL_HAS_BARREL
    SPELL_HAS_BARREL            = 122345
};

enum HelperData
{
    SIDE_LEFT           = 0,
    SIDE_RIGHT,

    POINT_KEG_POOL      = 0,
    POINT_KEG
};

// Runs an action on both helpers, wherever they are on their round.
static void DoChuAction(Creature* yang, int32 actionId)
{
    for (uint32 entry : { NPC_LI_CHU, NPC_LO_CHU })
        if (Creature* chu = yang->FindNearestCreature(entry, 500.0f))
            if (chu->IsAIEnabled)
                chu->AI()->DoAction(actionId);
}

void StartVojakHelpers(Creature* yang)
{
    DoChuAction(yang, ACTION_ENGAGE_COMBAT);
}

static void TakeKegsFromPlayers(Creature* yang)
{
    if (InstanceScript* instance = yang->GetInstanceScript())
        instance->DoRemoveAurasDueToSpellOnPlayers(SPELL_CARRYING_CAUSTIC_TAR);
}

void ResetVojakHelpers(Creature* yang)
{
    TakeKegsFromPlayers(yang);

    std::list<Creature*> creatures;
    yang->GetCreatureListWithEntryInGrid(creatures, NPC_BARREL_TARGET, 500.0f);
    for (Creature* barrelTarget : creatures)
        barrelTarget->RemoveAllAuras();

    creatures.clear();
    yang->GetCreatureListWithEntryInGrid(creatures, NPC_MANTID_TAR_KEG, 500.0f);
    for (Creature* keg : creatures)
    {
        keg->ExitVehicle();
        keg->DespawnOrUnsummon(200);
    }

    DoChuAction(yang, ACTION_RESET_COMBAT);
}

void FinishVojakHelpers(Creature* yang)
{
    TakeKegsFromPlayers(yang);
    DoChuAction(yang, ACTION_RESET_COMBAT);

    std::list<Creature*> kegs;
    yang->GetCreatureListWithEntryInGrid(kegs, NPC_MANTID_TAR_KEG, 500.0f);
    for (Creature* keg : kegs)
    {
        keg->SetRespawnDelay(DAY);
        if (keg->IsAlive())
            keg->DespawnOrUnsummon();
        else
        {
            // Used up shortly before: its respawn is already running and saved
            keg->SetRespawnTime(DAY);
            keg->SaveRespawnTime();
        }
    }
}

void SendVojakHelpersToGate(Creature* yang)
{
    if (Creature* loChu = yang->FindNearestCreature(NPC_LO_CHU, 500.0f))
        MoveAlongPath(loChu, loChuPath, loChuPathLength, 8.0f);
    if (Creature* liChu = yang->FindNearestCreature(NPC_LI_CHU, 500.0f))
        MoveAlongPath(liChu, liChuPath, liChuPathLength, 8.0f);
}

// Li Chu (left) and Lo Chu (right) keep the platform supplied with tar kegs. Each round: run to the keg
// pool, look for a Barrel Target without a keg (Assignment, periodic), take a random keg within 10 yards
// (Grab Barrel), walk it to the stalker next to the target, drop it there and run back.
class npc_chu_helper : public CreatureScript
{
    enum
    {
        EVENT_PICK_UP_KEG           = 1,
        EVENT_MOVE_TO_TARGET,
        EVENT_MOVE_TO_POOL
    };

    public:
        npc_chu_helper() : CreatureScript("npc_chu_helper") { }

        struct npc_chu_helperAI : public ScriptedAI
        {
            npc_chu_helperAI(Creature* creature) : ScriptedAI(creature)
            {
                side = (me->GetEntry() == NPC_LO_CHU) ? SIDE_RIGHT : SIDE_LEFT;
                barrelTargetGUID = 0;
                barrelGUID = 0;
                eventInProgress = false;
            }

            void Reset() OVERRIDE
            {
                me->setFaction(1665);
                me->SetReactState(REACT_PASSIVE);
                me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE | UNIT_FLAG_IMMUNE_TO_NPC | UNIT_FLAG_IMMUNE_TO_PC);
                barrelTargetGUID = 0;
                barrelGUID = 0;
                eventInProgress = false;
                events.Reset();
            }

            void SpellHitTarget(Unit* target, SpellInfo const* spell) OVERRIDE
            {
                if (!eventInProgress)
                    return;

                switch (spell->Id)
                {
                    case SPELL_GRAB_BARREL:
                        barrelGUID = target->GetGUID();
                        target->CastSpell(me, SPELL_KEG_ENTER_VEHICLE, true);
                        events.ScheduleEvent(EVENT_MOVE_TO_TARGET, 1000);
                        break;
                    case SPELL_ASSIGNMENT_EFF:
                        if (barrelTargetGUID)
                            break;
                        barrelTargetGUID = target->GetGUID();
                        me->RemoveAurasDueToSpell(SPELL_ASSIGNMENT);
                        DoCast(target, SPELL_HAS_BARREL, true);
                        DoCast(me, SPELL_GRAB_BARREL, true);
                        break;
                    default:
                        break;
                }
            }

            void DamageTaken(Unit* /*attacker*/, uint32& damage) OVERRIDE
            {
                damage = 0;
            }

            void DoAction(int32 actionId) OVERRIDE
            {
                switch (actionId)
                {
                    case ACTION_ENGAGE_COMBAT:
                        eventInProgress = true;
                        events.ScheduleEvent(EVENT_MOVE_TO_POOL, side ? 1000 : 2000);
                        barrelTargetGUID = 0;
                        me->SetReactState(REACT_PASSIVE);
                        me->setFaction(35);
                        break;
                    case ACTION_RESET_COMBAT:
                        events.Reset();
                        eventInProgress = false;
                        barrelTargetGUID = 0;
                        EnterEvadeMode();
                        break;
                    default:
                        break;
                }
            }

            void MovementInform(uint32 type, uint32 pointId) OVERRIDE
            {
                if (type != POINT_MOTION_TYPE)
                    return;

                switch (pointId)
                {
                    case POINT_KEG_POOL:
                        events.ScheduleEvent(EVENT_PICK_UP_KEG, 1000);
                        break;
                    case POINT_KEG:
                        if (Vehicle* vehicle = me->GetVehicleKit())
                            vehicle->RemoveAllPassengers();
                        if (Creature* barrel = Creature::GetCreature(*me, barrelGUID))
                            if (Creature* barrelTarget = Creature::GetCreature(*me, barrelTargetGUID))
                            {
                                barrel->ExitVehicle();
                                if (barrel->AI())
                                    barrel->AI()->SetGUID(barrelTarget->GetGUID());
                            }
                        barrelTargetGUID = 0;

                        events.ScheduleEvent(EVENT_MOVE_TO_POOL, 1000);
                        break;
                    default:
                        break;
                }
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (UpdateVictim())
                    DoMeleeAttackIfReady();

                if (!eventInProgress)
                    return;

                events.Update(diff);

                if (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_PICK_UP_KEG:
                            DoCast(me, SPELL_ASSIGNMENT, true);
                            break;
                        case EVENT_MOVE_TO_TARGET:
                        {
                            me->AddUnitMovementFlag(MOVEMENTFLAG_WALKING);
                            if (Creature* target = Creature::GetCreature(*me, barrelTargetGUID))
                                if (Creature* stalker = target->FindNearestCreature(NPC_INVISIBLE_STALKER, 10.0f, true))
                                    me->GetMotionMaster()->MovePoint(POINT_KEG, stalker->GetPositionX(), stalker->GetPositionY(), stalker->GetPositionZ());
                            break;
                        }
                        case EVENT_MOVE_TO_POOL:
                            me->RemoveUnitMovementFlag(MOVEMENTFLAG_WALKING);
                            me->GetMotionMaster()->MovePoint(POINT_KEG_POOL, kegPoolPositions[side]);
                            break;
                        default:
                            break;
                    }
                }
            }

        private:
            uint64 barrelTargetGUID;
            uint64 barrelGUID;
            uint8 side;
            bool eventInProgress;
            EventMap events;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_chu_helperAI(creature);
        }
};

// 120405
class spell_grab_barrel : public SpellScriptLoader
{
    public:
        spell_grab_barrel() : SpellScriptLoader("spell_grab_barrel") { }

        class spell_grab_barrel_SpellScript : public SpellScript
        {
            PrepareSpellScript(spell_grab_barrel_SpellScript);

            void FilterTargets(std::list<WorldObject*>& targets)
            {
                targets.remove_if(Skyfire::UnitAuraCheck(true, SPELL_KEG_ACTIVE));
                Skyfire::Containers::RandomResizeList(targets, 1);
            }

            void Register() OVERRIDE
            {
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_grab_barrel_SpellScript::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENTRY);
            }
        };

        SpellScript* GetSpellScript() const OVERRIDE
        {
            return new spell_grab_barrel_SpellScript();
        }
};

// 122346
class spell_barrel_assignment : public SpellScriptLoader
{
    public:
        spell_barrel_assignment() : SpellScriptLoader("spell_barrel_assignment") { }

        class spell_barrel_assignment_SpellScript : public SpellScript
        {
            PrepareSpellScript(spell_barrel_assignment_SpellScript);

            void FilterTargets(std::list<WorldObject*>& targets)
            {
                targets.remove_if(Skyfire::UnitAuraCheck(true, SPELL_HAS_BARREL));
                Skyfire::Containers::RandomResizeList(targets, 1);
            }

            void Register() OVERRIDE
            {
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_barrel_assignment_SpellScript::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENTRY);
            }
        };

        SpellScript* GetSpellScript() const OVERRIDE
        {
            return new spell_barrel_assignment_SpellScript();
        }
};

// A keg waits in its pool, rides on a helper, then jumps to its Barrel Target. From there a player can pick
// it up; the keg is used up and a new one appears in the pool.
class npc_mantid_tar_keg : public CreatureScript
{
    public:
        npc_mantid_tar_keg() : CreatureScript("npc_mantid_tar_keg") { }

        struct npc_mantid_tar_kegAI : public ScriptedAI
        {
            npc_mantid_tar_kegAI(Creature* creature) : ScriptedAI(creature)
            {
                targetGUID = 0;
                me->SetCorpseDelay(1);
                me->SetRespawnDelay(5);
            }

            void SetGUID(uint64 guid, int32 /*type*/) OVERRIDE
            {
                targetGUID = guid;
                if (Creature* target = Creature::GetCreature(*me, targetGUID))
                {
                    float x = target->GetPositionX();
                    float y = target->GetPositionY();
                    float z = target->GetPositionZ();
                    target->UpdateGroundPositionZ(x, y, z);
                    me->GetMotionMaster()->MoveJump(x, y, z, 10.0f, 1.0f);
                }
            }

            void Reset() OVERRIDE
            {
                me->NearTeleportTo(me->GetHomePosition().GetPositionX(), me->GetHomePosition().GetPositionY(), me->GetHomePosition().GetPositionZ(), me->GetHomePosition().GetOrientation());
                targetGUID = 0;
                me->GetMotionMaster()->MoveIdle();
                me->SetReactState(REACT_PASSIVE);
                me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK);
                me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NOT_SELECTABLE);
                DoCast(me, SPELL_KEG_INACTIVE, true);
            }

            void OnSpellClick(Unit* /*clicker*/, bool& result) OVERRIDE
            {
                // Refused by the spellclick condition: the player carries a keg already
                if (!result)
                    return;

                if (Creature* target = Creature::GetCreature(*me, targetGUID))
                    target->RemoveAllAuras();
                me->DisappearAndDie();
            }

            void MovementInform(uint32 type, uint32 pointId) OVERRIDE
            {
                if (type == EFFECT_MOTION_TYPE && pointId == EVENT_JUMP)
                {
                    me->RemoveAurasDueToSpell(SPELL_KEG_INACTIVE);
                    me->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NOT_SELECTABLE);
                    DoCast(me, SPELL_KEG_ACTIVE, true);
                    me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_SPELLCLICK);
                }
            }

            void UpdateAI(uint32 /*diff*/) OVERRIDE { }

        private:
            uint64 targetGUID;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_mantid_tar_kegAI(creature);
        }
};

class npc_sap_puddle_vojak : public CreatureScript
{
    enum
    {
        SPELL_DRAIN_BARREL_TOP          = 122522, // Areatrigger 349
        SPELL_DRAIN_BARREL_BASE         = 120473, // Areatrigger 325, 359
        SPELL_CAUSTIC_TAR               = 120270
    };

    public:
        npc_sap_puddle_vojak() : CreatureScript("npc_sap_puddle_vojak") { }

        struct npc_sap_puddle_vojakAI : public ScriptedAI
        {
            npc_sap_puddle_vojakAI(Creature* creature) : ScriptedAI(creature) { aoeTimer = 500; }

            void Reset() OVERRIDE
            {
                aoeTimer = 500;

                uint32 spellId = SPELL_DRAIN_BARREL_BASE;
                if (fabs(me->GetPositionZ() - 185.22f) < INTERACTION_DISTANCE)
                    spellId = SPELL_DRAIN_BARREL_TOP;

                DoCast(me, spellId, true);

                me->DespawnOrUnsummon(15000);
            }

            void MoveInLineOfSight(Unit* /*who*/) OVERRIDE { }

            void DamageTaken(Unit* /*attacker*/, uint32& damage) OVERRIDE
            {
                damage = 0;
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (aoeTimer <= diff)
                {
                    DoCast(me, SPELL_CAUSTIC_TAR, true);
                    aoeTimer = 500;
                }
                else
                    aoeTimer -= diff;
            }

        private:
            uint32 aoeTimer;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_sap_puddle_vojakAI(creature);
        }
};

// 61699. Yang Ironclaw calls it at the first three waves: it flies to the platform, bombs it for ten seconds and
// leaves. Players can attack it only while it bombs.
class npc_sikthik_amberwing : public CreatureScript
{
    enum
    {
        SPELL_GREEN_WINGS           = 126316,
        SPELL_BOMBARD               = 120199,

        EVENT_BOMBARDMENT           = 1,
        EVENT_MOVE,

        POINT_APPROACH              = 0,
        POINT_BOMBING,
        POINT_WAY_OUT
    };

    public:
        npc_sikthik_amberwing() : CreatureScript("npc_sikthik_amberwing") { }

        struct npc_sikthik_amberwingAI : public ScriptedAI
        {
            npc_sikthik_amberwingAI(Creature* creature) : ScriptedAI(creature) { nextPoint = POINT_APPROACH; }

            void InitializeAI() OVERRIDE
            {
                me->SetCanFly(true);
                me->SetDisableGravity(true);
                DoCast(me, SPELL_GREEN_WINGS, true);
                SetCombatMovement(false);
                SetAttackable(false);
            }

            void SetAttackable(bool on)
            {
                me->ApplyModFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE | UNIT_FLAG_IMMUNE_TO_PC, !on);
                me->SetReactState(on ? REACT_AGGRESSIVE : REACT_PASSIVE);
            }

            // Players must not stay in combat with it while it is away. Their auras go first: a periodic damage
            // tick would add them to its threat list again.
            void DropCombat()
            {
                me->RemoveAllAuras();
                DoCast(me, SPELL_GREEN_WINGS, true);
                me->CombatStop(true);
                me->DeleteThreatList();
                me->getHostileRefManager().deleteReferences();
            }

            void FlyToNextPoint()
            {
                // Creatures never get the flying movement flag, so their splines use the run speed in the air too.
                // Set per leg, because an aura that changes the speed resets it to the template's.
                me->SetSpeed(MOVE_RUN, 5.5f, true);

                float x, y, z;
                me->GetRandomPoint(amberwingPath[nextPoint], 2.0f, x, y, z);
                me->GetMotionMaster()->MovePoint(nextPoint, x, y, amberwingPath[nextPoint].GetPositionZ());
            }

            void DoAction(int32 actionId) OVERRIDE
            {
                // On its way already when the last run is not over yet
                if (actionId == ACTION_BOMBARDMENT && nextPoint == POINT_APPROACH)
                    FlyToNextPoint();
            }

            void MovementInform(uint32 type, uint32 pointId) OVERRIDE
            {
                if (type != POINT_MOTION_TYPE)
                    return;

                switch (pointId)
                {
                    case POINT_APPROACH:
                        nextPoint = POINT_BOMBING;
                        events.ScheduleEvent(EVENT_MOVE, 200);
                        break;
                    case POINT_BOMBING:
                        nextPoint = POINT_WAY_OUT;
                        SetAttackable(true);
                        events.ScheduleEvent(EVENT_BOMBARDMENT, 500);
                        events.ScheduleEvent(EVENT_MOVE, 10 * IN_MILLISECONDS);
                        break;
                    case POINT_WAY_OUT:
                        nextPoint = POINT_APPROACH;
                        DropCombat(); // again, for spells that were in flight when it left
                        me->NearTeleportTo(AmberwingHomePos.GetPositionX(), AmberwingHomePos.GetPositionY(), AmberwingHomePos.GetPositionZ(), AmberwingHomePos.GetOrientation());
                        break;
                    default:
                        break;
                }
            }

            void JustDied(Unit* /*killer*/) OVERRIDE
            {
                me->GetMap()->SetWorldState(WORLDSTATE_WHERE_IS_MY_AIR_SUPPORT, 1);
            }

            // Its hits come from Bombard alone, and it never leaves the run to chase or evade.
            void EnterEvadeMode() OVERRIDE { }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                events.Update(diff);

                while (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_BOMBARDMENT:
                        {
                            // It never builds threat, so the target comes from the players in range.
                            std::list<Player*> players;
                            Map::PlayerList const& playerList = me->GetMap()->GetPlayers();
                            for (auto itr = playerList.begin(); itr != playerList.end(); ++itr)
                                if (Player* player = itr->GetSource())
                                    if (player->IsAlive() && !player->IsGameMaster() && me->IsWithinDistInMap(player, 80.0f))
                                        players.push_back(player);

                            if (!players.empty())
                                me->CastSpell(Skyfire::Containers::SelectRandomContainerElement(players), SPELL_BOMBARD, false);

                            events.ScheduleEvent(EVENT_BOMBARDMENT, urand(1500, 3000));
                            break;
                        }
                        case EVENT_MOVE:
                            events.CancelEvent(EVENT_BOMBARDMENT);
                            if (nextPoint == POINT_WAY_OUT)
                            {
                                SetAttackable(false);
                                DropCombat();
                            }
                            FlyToNextPoint();
                            break;
                        default:
                            break;
                    }
                }
            }

        private:
            EventMap events;
            uint8 nextPoint;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_sikthik_amberwingAI(creature);
        }
};

// Neither the tar nor the bombs and blasts hit the helpers and their props.
class VojakHelperPredicate
{
    public:
        bool operator()(WorldObject* object) const
        {
            switch (object->GetEntry())
            {
                case NPC_LI_CHU:
                case NPC_LO_CHU:
                case NPC_INVISIBLE_STALKER:
                case NPC_BARREL_TARGET:
                case NPC_MANTID_TAR_KEG:
                case NPC_DEAD_WARDEN:
                    return object->GetTypeId() == TypeID::TYPEID_UNIT;
                default:
                    return false;
            }
        }
};

// 120270
class spell_vojak_caustic_tar : public SpellScriptLoader
{
    public:
        spell_vojak_caustic_tar() : SpellScriptLoader("spell_vojak_caustic_tar") { }

        class spell_vojak_caustic_tar_SpellScript : public SpellScript
        {
            PrepareSpellScript(spell_vojak_caustic_tar_SpellScript);

            void FilterTargets(std::list<WorldObject*>& targets)
            {
                targets.remove_if(VojakHelperPredicate());
            }

            void Register() OVERRIDE
            {
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_vojak_caustic_tar_SpellScript::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENTRY);
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_vojak_caustic_tar_SpellScript::FilterTargets, EFFECT_1, TARGET_UNIT_SRC_AREA_ENTRY);
            }
        };

        SpellScript* GetSpellScript() const OVERRIDE
        {
            return new spell_vojak_caustic_tar_SpellScript();
        }
};

// 120200
class spell_amberwing_bombard : public SpellScriptLoader
{
    public:
        spell_amberwing_bombard() : SpellScriptLoader("spell_amberwing_bombard") { }

        class spell_amberwing_bombard_SpellScript : public SpellScript
        {
            PrepareSpellScript(spell_amberwing_bombard_SpellScript);

            void FilterTargets(std::list<WorldObject*>& targets)
            {
                targets.remove_if(VojakHelperPredicate());
            }

            // Effect 0 hits the players already; this one is for the mantid in the blast
            void FilterCreatures(std::list<WorldObject*>& targets)
            {
                targets.remove_if([](WorldObject* target) { return target->GetTypeId() == TypeID::TYPEID_PLAYER; });
                FilterTargets(targets);
            }

            void Register() OVERRIDE
            {
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_amberwing_bombard_SpellScript::FilterTargets, EFFECT_0, TARGET_UNIT_DEST_AREA_ENEMY);
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_amberwing_bombard_SpellScript::FilterCreatures, EFFECT_1, TARGET_UNIT_DEST_AREA_ENTRY);
            }
        };

        SpellScript* GetSpellScript() const OVERRIDE
        {
            return new spell_amberwing_bombard_SpellScript();
        }
};

// 121982, the explosives of the Demolishers
class spell_vojak_unstable_blast : public SpellScriptLoader
{
    public:
        spell_vojak_unstable_blast() : SpellScriptLoader("spell_vojak_unstable_blast") { }

        class spell_vojak_unstable_blast_SpellScript : public SpellScript
        {
            PrepareSpellScript(spell_vojak_unstable_blast_SpellScript);

            void FilterTargets(std::list<WorldObject*>& targets)
            {
                targets.remove_if(VojakHelperPredicate());
            }

            void Register() OVERRIDE
            {
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_vojak_unstable_blast_SpellScript::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENTRY);
            }
        };

        SpellScript* GetSpellScript() const OVERRIDE
        {
            return new spell_vojak_unstable_blast_SpellScript();
        }
};

void AddSC_vojak_support()
{
    new npc_chu_helper();
    new npc_mantid_tar_keg();
    new npc_sap_puddle_vojak();
    new npc_sikthik_amberwing();

    new spell_grab_barrel();
    new spell_barrel_assignment();
    new spell_vojak_caustic_tar();
    new spell_amberwing_bombard();
    new spell_vojak_unstable_blast();
}
