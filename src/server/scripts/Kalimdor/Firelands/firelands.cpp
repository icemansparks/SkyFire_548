/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "InstanceScript.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "firelands.h"

Position const staghelmScenePos = { 24.80f, -326.34f, 51.178f, 2.408f };
Position const staghelmLeavePos = { 143.28f, -309.59f, 151.86f, 0.0f };

// Majordomo Staghelm's scene before Alysrazor: he sacrifices the captive druids, has her summoned in the volcano and flies off.
class npc_firelands_majordomo_staghelm_event : public CreatureScript
{
    enum
    {
        SAY_VISITORS                = 0,
        SAY_ALYSRA                  = 1,
        SAY_FAREWELL                = 2,

        SPELL_SACRIFICE_TO_THE_FLAME = 100557,
        SPELL_SMOULDERING_ROOTS     = 100559,
        SPELL_FIREHAWK_TRANSFORM    = 100565,

        EVENT_ROOT_PLAYERS          = 1,
        EVENT_SAY_ALYSRA,
        EVENT_SACRIFICE,
        EVENT_SAY_FAREWELL,
        EVENT_TRANSFORM,
        EVENT_LEAVE
    };

    public:
        npc_firelands_majordomo_staghelm_event() : CreatureScript("npc_firelands_majordomo_staghelm_event") { }

        struct npc_firelands_majordomo_staghelm_eventAI : public CreatureAI
        {
            npc_firelands_majordomo_staghelm_eventAI(Creature* creature) : CreatureAI(creature),
                _instance(creature->GetInstanceScript()), _started(false)
            {
            }

            // The scene plays until Alysrazor is dead. She is summoned, so she is gone after the map was reloaded,
            // while his respawn time is saved.
            void InitializeAI() OVERRIDE
            {
                if (_instance->GetBossState(DATA_ALYSRAZOR) != DONE)
                {
                    if (me->isDead())
                        me->SetRespawnTime(0);
                }
                else if (me->IsAlive())
                {
                    _started = true;
                    me->DespawnOrUnsummon(1);
                }
            }

            void Reset() OVERRIDE
            {
                _started = false;
                _events.Reset();
            }

            bool CanRespawn() OVERRIDE
            {
                return _instance->GetBossState(DATA_ALYSRAZOR) != DONE
                    && !ObjectAccessor::GetCreature(*me, _instance->GetData64(DATA_ALYSRAZOR));
            }

            // He never fights: whoever comes near or attacks him starts the scene, which nothing stops.
            void AttackStart(Unit* /*target*/) OVERRIDE
            {
                StartScene();
            }

            void EnterCombat(Unit* /*who*/) OVERRIDE
            {
                StartScene();
            }

            void EnterEvadeMode() OVERRIDE { }

            void DamageTaken(Unit* /*attacker*/, uint32& damage) OVERRIDE
            {
                damage = 0;
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                _events.Update(diff);

                while (uint32 eventId = _events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_ROOT_PLAYERS:
                            DoCast(me, SPELL_SMOULDERING_ROOTS);
                            me->GetMotionMaster()->MovePoint(0, staghelmScenePos);
                            _events.ScheduleEvent(EVENT_SAY_ALYSRA, 6700);
                            break;
                        case EVENT_SAY_ALYSRA:
                            Talk(SAY_ALYSRA);
                            _events.ScheduleEvent(EVENT_SACRIFICE, 9000);
                            break;
                        case EVENT_SACRIFICE:
                            DoCast(me, SPELL_SACRIFICE_TO_THE_FLAME);
                            _events.ScheduleEvent(EVENT_SAY_FAREWELL, 6400);
                            break;
                        case EVENT_SAY_FAREWELL:
                            Talk(SAY_FAREWELL);
                            _events.ScheduleEvent(EVENT_TRANSFORM, 3700);
                            break;
                        case EVENT_TRANSFORM:
                            DoCast(me, SPELL_FIREHAWK_TRANSFORM);
                            me->SetInhabitType(INHABIT_AIR);
                            me->UpdateMovementFlags();
                            me->GetMotionMaster()->MovePoint(0, me->GetPositionX(), me->GetPositionY(), me->GetPositionZ() + 10.0f, false);
                            _events.ScheduleEvent(EVENT_LEAVE, 5500);
                            break;
                        case EVENT_LEAVE:
                            SummonAlysrazor();
                            me->GetMotionMaster()->MovePoint(0, staghelmLeavePos, false);
                            me->DespawnOrUnsummon(me->GetSplineDuration());
                            break;
                        default:
                            break;
                    }
                }
            }

        private:
            void StartScene()
            {
                if (_started)
                    return;

                _started = true;
                me->setActive(true); // he flies out of the players' sight at the end
                Talk(SAY_VISITORS);
                _events.ScheduleEvent(EVENT_ROOT_PLAYERS, 3500);
            }

            void SummonAlysrazor()
            {
                if (Creature* bunny = ObjectAccessor::GetCreature(*me, _instance->GetData64(DATA_EVENT_BUNNY)))
                    bunny->SummonCreature(NPC_ALYSRAZOR, *bunny, TempSummonType::TEMPSUMMON_DEAD_DESPAWN);
                else
                    SF_LOG_ERROR("scripts", "npc_firelands_majordomo_staghelm_event: creature %u is not in the volcano, Alysrazor cannot be summoned", uint32(NPC_FIRELANDS_EVENT_BUNNY));
            }

            InstanceScript* _instance;
            EventMap _events;
            bool _started;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return GetFirelandsAI<npc_firelands_majordomo_staghelm_eventAI>(creature);
        }
};

void AddSC_firelands()
{
    new npc_firelands_majordomo_staghelm_event();
}
