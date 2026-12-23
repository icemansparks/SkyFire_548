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
// Yang Ironclaw (the event controller), the siege waves and Commander Vo'jak. The helpers are in vojak_support.cpp.
// Left out: the 5.4.7 Challenge Gong (the core has no challenge mode).

#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "ScriptedGossip.h"
#include "SpellInfo.h"
#include "Map.h"
#include "MoveSplineInit.h"
#include "Player.h"
#include "siege_of_niuzao_temple.h"
#include "boss_commander_vojak_positions.h"
#include "vojak_support.h"

enum VojakEventData
{
    POINT_INTRO             = 10,
    POINT_BOMB
};

enum VojakEventSpells
{
    SPELL_MAKESHIFT_CHARGE          = 127408,
    SPELL_BREACH_DOOR_TARGET        = 127418,
    SPELL_BREACH_DOOR_EFFECT        = 127417
};

// Yang Ironclaw's staging platform, where the players stand during the event.
// alexkulya checks WMO area 59479 for this; the core has no WMO area lookup.
static float const StagingCenterX = 1527.0f;
static float const StagingCenterY = 5299.0f;
static float const StagingRadius  = 80.0f;
static float const StagingMinZ    = 150.0f;

enum Yells
{
    SAY_INTRO_1                 = 0,
    SAY_INTRO_2,
    SAY_INTRO_3,
    SAY_INTRO_4,
    SAY_AGGRO_1,
    SAY_AGGRO_2,
    SAY_AGGRO_3,
    SAY_AGGRO_4,
    SAY_AGGRO_5,
    SAY_WAVE_ONE                = 10, // 9, 11 and 13 repeat lines of the intro
    SAY_WAVE_TWO                = 12,
    SAY_WAVE_THREE              = 14,
    EMOTE_WAVE_FOUR,
    SAY_AMBERWING               = 17, // 16 repeats SAY_AGGRO_3
    SAY_OUTRO_1,
    SAY_OUTRO_2,
    SAY_GATE_1,
    SAY_GATE_2,
    SAY_GATE_3,
    SAY_GATE_4,

    SAY_VOJAK_WAVE_ONE          = 1,
    SAY_VOJAK_WAVE_TWO,
    SAY_VOJAK_WAVE_THREE,
    SAY_VOJAK_WAVE_FOUR
};

void MoveAlongPath(Creature* creature, Position const* path, uint8 length, float speed)
{
    Movement::MoveSplineInit init(creature);
    // Launch() replaces the first point with the creature's position, so the first path point needs a placeholder.
    init.Path().push_back(G3D::Vector3(creature->GetPositionX(), creature->GetPositionY(), creature->GetPositionZ()));
    for (uint8 i = 0; i < length; ++i)
        init.Path().push_back(G3D::Vector3(path[i].GetPositionX(), path[i].GetPositionY(), path[i].GetPositionZ()));

    init.SetWalk(false);
    init.SetVelocity(speed);
    init.Launch();
}

// Yang Ironclaw is the event controller: he summons and releases the waves and Vo'jak, resets the
// event when nobody is left on his platform, and blasts the gate open after the kill.
class npc_yang_ironclaw : public CreatureScript
{
    class CreatureTalkEvent final : public BasicEvent
    {
        public:
            CreatureTalkEvent(Creature* speaker, uint8 textId) : _speaker(speaker), _textId(textId) { }

            bool Execute(uint64 /*time*/, uint32 /*diff*/) OVERRIDE
            {
                if (_speaker->IsAIEnabled)
                    _speaker->AI()->Talk(_textId);
                return true;
            }

        private:
            Creature* _speaker;
            uint8 _textId;
    };

    enum Events
    {
        EVENT_CALL_FIRST_WAVE   = 1,
        EVENT_CALL_SECOND_WAVE,
        EVENT_CALL_THIRD_WAVE,
        EVENT_CALL_FOURTH_WAVE,
        EVENT_CALL_BOSS,
        EVENT_PLAYER_CHECK,
        EVENT_INTRO_MOVE,
        EVENT_OUTRO_MOVE,
        EVENT_PLACE_BOMBS,
        EVENT_DETONATE_SPEECH,
        EVENT_DETONATE_BOMBS,
        EVENT_RESET_ENCOUNTER
    };

    enum Waves
    {
        WAVE_ONE,
        WAVE_TWO,
        WAVE_THREE,
        WAVE_FOUR
    };

    enum Misc
    {
        ACTION_START_EVENT      = 1
    };

    public:
        npc_yang_ironclaw() : CreatureScript("npc_yang_ironclaw") { }

        bool OnGossipHello(Player* player, Creature* creature) OVERRIDE
        {
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_BATTLE, "We're ready to defend!", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1);
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "We will wait", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 2);

            // alexkulya sends npc_text 2475, which is another NPC's line; the intended "Thanks for saving us!"
            // text has no row in either DB, so the default greeting is shown.
            player->SEND_GOSSIP_MENU(DEFAULT_GOSSIP_MESSAGE, creature->GetGUID());
            return true;
        }

        bool OnGossipSelect(Player* player, Creature* creature, uint32 /*sender*/, uint32 action) OVERRIDE
        {
            player->PlayerTalkClass->ClearMenus();

            switch (action)
            {
                case GOSSIP_ACTION_INFO_DEF + 1:
                    if (creature->IsAIEnabled && !creature->GetVictim())
                        creature->AI()->DoAction(ACTION_START_EVENT);
                    break;
                default:
                    break;
            }

            player->CLOSE_GOSSIP_MENU();

            return true;
        }

        struct npc_yang_ironclawAI : public ScriptedAI
        {
            npc_yang_ironclawAI(Creature* creature) : ScriptedAI(creature), summons(me)
            {
                bombCnt = 0;
                vojakGUID = 0;
                amberwingGUID = 0;
                encounterInProgress = false;
            }

            void InitializeAI() OVERRIDE
            {
                instance = me->GetInstanceScript();
                encounterInProgress = false;
                me->setFaction(1665);
                me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);

                // A reset would flip a finished encounter back to NOT_STARTED and respawn Vo'jak.
                if (instance->GetBossState(BOSS_VOJAK) == DONE)
                {
                    me->DespawnOrUnsummon(500);
                    return;
                }

                ResetEncounter();
            }

            void Reset() OVERRIDE
            {
                me->setFaction(35);
                me->SetFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NON_ATTACKABLE | UNIT_FLAG_IMMUNE_TO_NPC | UNIT_FLAG_IMMUNE_TO_PC);
                if (instance->GetBossState(BOSS_VOJAK) == DONE)
                    me->DespawnOrUnsummon(500);
                else
                {
                    ResetEncounter();
                    events.Reset();
                }
            }

            void SummonWaveNPC(uint32 entry, Position const& spawnPos, uint8 waveId, uint8 addNumber, bool isLeftSide)
            {
                // send everything in a bitmask (8 bit / value)
                uint32 mask = waveId;
                mask |= (addNumber << 8);
                mask |= (isLeftSide << 16);

                if (Creature* creature = me->SummonCreature(entry, spawnPos))
                    creature->AI()->SetData(0, mask);
            }

            void SpellHitTarget(Unit* target, SpellInfo const* spell) OVERRIDE
            {
                if (spell->Id != SPELL_BREACH_DOOR_TARGET || target->GetEntry() != NPC_BREACHING_CHARGE)
                    return;

                target->CastSpell(target, SPELL_BREACH_DOOR_EFFECT, true);
                target->ToCreature()->DespawnOrUnsummon(300);
            }

            void DamageTaken(Unit* /*attacker*/, uint32& damage) OVERRIDE
            {
                damage = 0;
            }

            void DoAction(int32 actionId) OVERRIDE
            {
                if (instance->GetBossState(BOSS_VOJAK) == DONE)
                    return;

                if (actionId == ACTION_START_EVENT)
                    StartEncounter();
                else if (actionId == ACTION_RESET_COMBAT)
                    events.ScheduleEvent(EVENT_RESET_ENCOUNTER, 1); // not at once: Vo'jak calls this and the reset despawns him
            }

            void ResetEncounter()
            {
                me->GetMotionMaster()->MoveTargetedHome();
                instance->SetBossState(BOSS_VOJAK, NOT_STARTED);
                encounterInProgress = false;
                me->SetFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
                summons.DespawnAll();
                events.Reset();
                talks.Reset();
                bombCnt = 0;
                ResetVojakHelpers(me);

                // Summon waves
                me->GetMap()->LoadGrid(1509.67f, 5424.98f);

                for (int wave = 0; wave < WAVE_COUNT; ++wave)
                {
                    // left side spawns
                    uint8 spawnCounter = 0;
                    for (auto itr = LeftSpawns[wave].begin(); itr != LeftSpawns[wave].end(); ++itr, ++spawnCounter)
                        SummonWaveNPC(itr->entry, itr->spawnPos, wave, spawnCounter, true);

                    // right side spawns
                    spawnCounter = 0;
                    for (auto itr = RightSpawns[wave].begin(); itr != RightSpawns[wave].end(); ++itr, ++spawnCounter)
                        SummonWaveNPC(itr->entry, itr->spawnPos, wave, spawnCounter, false);
                }

                if (Creature* creature = me->SummonCreature(NPC_SIKTHIK_WARRIOR, 1498.52f, 5411.15f, 144.389f, 4.91132f))
                    creature->AI()->SetData(0, 3 | (1 << 16)); // join the fourth wave

                if (Creature* creature = me->SummonCreature(NPC_SIKTHIK_WARRIOR, 1523.97f, 5414.13f, 141.615f, 4.91132f))
                    creature->AI()->SetData(0, 2 | (1 << 16)); // join the third wave

                // boss spawn
                if (Creature* vojak = GetVojak())
                    vojak->DespawnOrUnsummon();

                if (Creature* creature = me->SummonCreature(NPC_VOJAK, 1509.67f, 5424.98f, 145.687f, 5.07204f))
                {
                    vojakGUID = creature->GetGUID();
                    creature->GetMotionMaster()->MoveRandom(5.0f);
                }
            }

            Creature* GetVojak() const
            {
                return Creature::GetCreature(*me, vojakGUID);
            }

            void CallAmberwing()
            {
                if (Creature* amberwing = Creature::GetCreature(*me, amberwingGUID))
                    if (amberwing->IsAlive())
                    {
                        amberwing->AI()->DoAction(ACTION_BOMBARDMENT);
                        talks.ScheduleEvent(SAY_AMBERWING, 3000);
                    }
            }

            void DelayedTalk(Creature* speaker, uint8 id, uint32 timer)
            {
                if (!speaker)
                    return;

                // The event sits in the speaker's own queue, so it never outlives the pointer.
                speaker->m_Events.AddEvent(new CreatureTalkEvent(speaker, id), speaker->m_Events.CalculateTime(timer));
            }

            void JustSummoned(Creature* summon) OVERRIDE
            {
                summon->setActive(true);
                if (summon->GetEntry() != NPC_VOJAK)
                    summons.Summon(summon);
            }

            void SummonedCreatureDies(Creature* summon, Unit* /*killer*/) OVERRIDE
            {
                if (summon->GetEntry() == NPC_VOJAK)
                {
                    instance->SetBossState(BOSS_VOJAK, DONE);
                    summons.DespawnAll();
                    events.Reset();
                    FinishVojakHelpers(me);

                    talks.ScheduleEvent(SAY_OUTRO_1, 2000);
                    talks.ScheduleEvent(SAY_OUTRO_2, 5000);
                    events.ScheduleEvent(EVENT_OUTRO_MOVE, 6000);
                }
            }

            void MovementInform(uint32 type, uint32 pointId) OVERRIDE
            {
                if (type == POINT_MOTION_TYPE)
                {
                    if (pointId == POINT_INTRO)
                    {
                        Talk(SAY_AGGRO_3);
                        talks.ScheduleEvent(SAY_AGGRO_4, 3000);
                        talks.ScheduleEvent(SAY_AGGRO_5, 7000);
                    }
                    else if (pointId == POINT_BOMB)
                    {
                        DoCast(me, SPELL_MAKESHIFT_CHARGE, false);
                        events.ScheduleEvent(bombCnt < BOMB_COUNT ? EVENT_PLACE_BOMBS : EVENT_DETONATE_SPEECH, 1000);
                    }
                }
            }

            void StartEncounter()
            {
                if (encounterInProgress)
                    return;

                me->RemoveFlag(UNIT_FIELD_NPC_FLAGS, UNIT_NPC_FLAG_GOSSIP);
                encounterInProgress = true;
                me->setActive(true); // he walks to the gate, out of sight of players still on the platform
                instance->SetBossState(BOSS_VOJAK, IN_PROGRESS);
                events.ScheduleEvent(EVENT_CALL_FIRST_WAVE, 20000);
                events.ScheduleEvent(EVENT_CALL_SECOND_WAVE, 60000);
                events.ScheduleEvent(EVENT_CALL_THIRD_WAVE, 100000);
                events.ScheduleEvent(EVENT_CALL_FOURTH_WAVE, 140000);
                events.ScheduleEvent(EVENT_CALL_BOSS, 180000);
                events.ScheduleEvent(EVENT_PLAYER_CHECK, 5000);

                Talk(SAY_AGGRO_1);
                talks.ScheduleEvent(SAY_AGGRO_2, 3000);
                events.ScheduleEvent(EVENT_INTRO_MOVE, 5000);
                StartVojakHelpers(me);

                me->SetReactState(REACT_PASSIVE);
                me->setFaction(35);
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                talks.Update(diff);
                if (uint32 textId = talks.ExecuteEvent())
                    Talk(textId);

                events.Update(diff);
                if (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_CALL_FIRST_WAVE: // Swarmers
                        {
                            DelayedTalk(GetVojak(), SAY_VOJAK_WAVE_ONE, 500);
                            talks.ScheduleEvent(SAY_WAVE_ONE, 6000);
                            EntryCheckPredicate pred(NPC_SIKTHIK_SWARMER);
                            summons.DoAction((ACTION_ENGAGE_COMBAT << WAVE_ONE), pred);
                            if (Creature* amberwing = me->SummonCreature(NPC_AMBERWING, AmberwingHomePos))
                                amberwingGUID = amberwing->GetGUID();
                            CallAmberwing();
                            break;
                        }
                        case EVENT_CALL_SECOND_WAVE: // Demolishers
                        {
                            DelayedTalk(GetVojak(), SAY_VOJAK_WAVE_TWO, 500);
                            talks.ScheduleEvent(SAY_WAVE_TWO, 5000);
                            EntryCheckPredicate pred(NPC_SIKTHIK_DEMOLISHER);
                            summons.DoAction((ACTION_ENGAGE_COMBAT << WAVE_TWO), pred);
                            CallAmberwing();
                            break;
                        }
                        case EVENT_CALL_THIRD_WAVE: // Swarmers + Warrior
                        {
                            DelayedTalk(GetVojak(), SAY_VOJAK_WAVE_THREE, 500);
                            talks.ScheduleEvent(SAY_WAVE_THREE, 5000);
                            EntryCheckPredicate pred(NPC_SIKTHIK_WARRIOR);
                            EntryCheckPredicate pred2(NPC_SIKTHIK_SWARMER);
                            summons.DoAction((ACTION_ENGAGE_COMBAT << WAVE_THREE), pred);
                            summons.DoAction((ACTION_ENGAGE_COMBAT << WAVE_THREE), pred2);
                            CallAmberwing();
                            break;
                        }
                        case EVENT_CALL_FOURTH_WAVE: // Demolishers + Warrior
                        {
                            Talk(EMOTE_WAVE_FOUR);
                            DelayedTalk(GetVojak(), SAY_VOJAK_WAVE_FOUR, 500);
                            EntryCheckPredicate pred(NPC_SIKTHIK_WARRIOR);
                            EntryCheckPredicate pred2(NPC_SIKTHIK_DEMOLISHER);
                            summons.DoAction((ACTION_ENGAGE_COMBAT << WAVE_FOUR), pred);
                            summons.DoAction((ACTION_ENGAGE_COMBAT << WAVE_FOUR), pred2);
                            summons.DespawnEntry(NPC_AMBERWING);
                            break;
                        }
                        case EVENT_CALL_BOSS: // Vo'Jak
                            if (Creature* vojak = GetVojak())
                                vojak->AI()->DoAction(ACTION_ENGAGE_COMBAT);
                            break;
                        case EVENT_INTRO_MOVE:
                            me->GetMotionMaster()->MovePoint(POINT_INTRO, 1523.673584f, 5313.781250f, 185.226746f);
                            break;
                        case EVENT_PLAYER_CHECK:
                        {
                            bool playersAlive = false;
                            Map::PlayerList const& players = me->GetMap()->GetPlayers();
                            for (auto itr = players.begin(); itr != players.end(); ++itr)
                            {
                                if (Player* player = itr->GetSource())
                                    if (player->IsAlive() && !player->IsGameMaster() && player->GetPositionZ() > StagingMinZ && player->GetExactDist2d(StagingCenterX, StagingCenterY) < StagingRadius)
                                    {
                                        playersAlive = true;
                                        break;
                                    }
                            }

                            if (!playersAlive)
                                ResetEncounter();
                            else
                                events.ScheduleEvent(EVENT_PLAYER_CHECK, 5000);
                            break;
                        }
                        case EVENT_RESET_ENCOUNTER:
                            ResetEncounter();
                            break;
                        case EVENT_OUTRO_MOVE:
                            SendVojakHelpersToGate(me);
                            MoveAlongPath(me, yangIronclawPath, yangIronclawPathLength, 5.0f);
                            talks.ScheduleEvent(SAY_GATE_1, me->GetSplineDuration());
                            events.ScheduleEvent(EVENT_PLACE_BOMBS, me->GetSplineDuration() + 5000);
                            break;
                        case EVENT_DETONATE_SPEECH:
                            Talk(SAY_GATE_2);
                            me->GetMotionMaster()->MovePoint(0, 1615.413f, 5407.448f, 138.68094f);
                            talks.ScheduleEvent(SAY_GATE_3, 5000);
                            events.ScheduleEvent(EVENT_DETONATE_BOMBS, 7500);
                            break;
                        case EVENT_PLACE_BOMBS:
                            me->GetMotionMaster()->MovePoint(POINT_BOMB, bombsPos[bombCnt++]);
                            break;
                        case EVENT_DETONATE_BOMBS:
                            instance->SetData(DATA_VOJAK_DOOR, 0);
                            DoCast(me, SPELL_BREACH_DOOR_TARGET, true);
                            me->GetMotionMaster()->MovePoint(0, 1615.413f, 5407.448f, 138.68094f);
                            talks.ScheduleEvent(SAY_GATE_4, 4000);
                            break;
                        default:
                            break;
                    }
                }
            }

        private:
            uint8 bombCnt;
            EventMap events;
            EventMap talks; // Yang's own delayed lines, by text id
            SummonList summons;
            InstanceScript* instance;
            uint64 vojakGUID;
            uint64 amberwingGUID;
            bool encounterInProgress;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_yang_ironclawAI(creature);
        }
};

// Runs a creature from the lower court up the ramp to Yang's platform, each point shifted at random.
static void MoveUpTheRamp(Creature* creature)
{
    // MoveRandom() of the waiting Vo'jak would start again once the path is done.
    creature->GetMotionMaster()->MoveIdle();

    Movement::MoveSplineInit init(creature);
    // Launch() replaces the first point with the creature's position, so the first path point needs a placeholder.
    init.Path().push_back(G3D::Vector3(creature->GetPositionX(), creature->GetPositionY(), creature->GetPositionZ()));
    for (Position const& point : PATH_POINTS)
    {
        float x, y, z;
        creature->GetRandomPoint(point, 5.0f, x, y, z);
        init.Path().push_back(G3D::Vector3(x, y, z));
    }

    init.SetSmooth();
    init.SetUncompressed();
    init.Launch();
}

// Shared by the Demolishers, Swarmers and Warriors: waits for its wave, runs up the ramp after a delay
// that depends on the side and the place in the row, and fights once it is on the platform.
struct npc_vojak_addAI : public ScriptedAI
{
    enum
    {
        ADD_STEP_DELAY          = 1000, // delay per add number
        RIGHT_SIDE_DELAY        = 3000  // added delay if on right side
    };

    npc_vojak_addAI(Creature* creature) : ScriptedAI(creature)
    {
        triggerTimer = 0;
        triggerDelay = 0;
        aggroTimer = 0;
        waveNumber = 0;
    }

    void DoAction(int32 actionId) OVERRIDE
    {
        if (actionId & (ACTION_ENGAGE_COMBAT << waveNumber))
        {
            me->SetReactState(REACT_PASSIVE);
            triggerTimer = triggerDelay;
        }
    }

    void SetData(uint32 type, uint32 data) OVERRIDE
    {
        if (type == 0)
        {
            // read the mask (left side, add number, wave Id)
            bool leftSideAdd = (data >> 16) & 0xFF;
            uint8 addCounter = (data >> 8) & 0xFF;
            waveNumber = data & 0xFF;

            triggerDelay = ADD_STEP_DELAY + addCounter * ADD_STEP_DELAY + (leftSideAdd ? 0 : RIGHT_SIDE_DELAY);
        }
    }

    void UpdateAI(uint32 diff) OVERRIDE
    {
        if (triggerTimer)
        {
            if (triggerTimer <= diff)
            {
                MoveUpTheRamp(me);
                me->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_NPC | UNIT_FLAG_IMMUNE_TO_PC);
                aggroTimer = me->GetSplineDuration();
                triggerTimer = 0;
            }
            else
                triggerTimer -= diff;
        }

        if (aggroTimer)
        {
            if (aggroTimer <= diff)
            {
                me->SetReactState(REACT_AGGRESSIVE);
                DoZoneInCombat(me, 500.0f);
                aggroTimer = 0;
            }
            else
                aggroTimer -= diff;
        }

        if (me->HasReactState(REACT_PASSIVE))
            return;

        if (!UpdateVictim())
            return;

        DoMeleeAttackIfReady();
    }

private:
    uint8 waveNumber;
    uint32 triggerTimer;
    uint32 triggerDelay;
    uint32 aggroTimer;
};

class boss_commander_vojak : public CreatureScript
{
    enum Spells
    {
        SPELL_FRANTIC_FIGHTER       = 120757,
        SPELL_DASHING_STRIKE        = 120789,
        SPELL_THOUSAND_BLADES       = 120759
    };

    enum Events
    {
        EVENT_ENGAGE_COMBAT     = 1,
        EVENT_RISING_SPEED,
        EVENT_DASHING_STRIKE,
        EVENT_THOUSAND_BLADES,
        EVENT_THOUSAND_BLADES_END
    };

    public:
        boss_commander_vojak() : CreatureScript("boss_commander_vojak") { }

        struct boss_commander_vojakAI : public ScriptedAI
        {
            boss_commander_vojakAI(Creature* creature) : ScriptedAI(creature)
            {
                moving = true;
            }

            void Reset() OVERRIDE
            {
                events.Reset();
                me->GetMap()->SetWorldState(WORLDSTATE_WHERE_IS_MY_AIR_SUPPORT, 0);
            }

            // He has left the platform and his abilities are gone, so Yang starts the event over.
            void EnterEvadeMode() OVERRIDE
            {
                ScriptedAI::EnterEvadeMode();

                if (TempSummon* summon = me->ToTempSummon())
                    if (Unit* yang = summon->GetSummoner())
                        if (yang->ToCreature() && yang->ToCreature()->IsAIEnabled)
                            yang->ToCreature()->AI()->DoAction(ACTION_RESET_COMBAT);
            }

            void DoAction(int32 actionId) OVERRIDE
            {
                if (actionId == ACTION_ENGAGE_COMBAT)
                {
                    moving = true;
                    me->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_NPC | UNIT_FLAG_IMMUNE_TO_PC | UNIT_FLAG_UNK_6 | UNIT_FLAG_UNK_15);
                    me->SetReactState(REACT_PASSIVE);
                    DoZoneInCombat(me);

                    MoveUpTheRamp(me);
                    events.ScheduleEvent(EVENT_RISING_SPEED, 3 * IN_MILLISECONDS);
                    events.ScheduleEvent(EVENT_ENGAGE_COMBAT, me->GetSplineDuration());
                }
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (!moving)
                    if (!UpdateVictimWithGaze() || !UpdateVictim())
                        return;

                events.Update(diff);

                if (me->HasUnitState(UNIT_STATE_CASTING))
                    return;

                if (uint32 eventId = events.ExecuteEvent())
                {
                    switch (eventId)
                    {
                        case EVENT_ENGAGE_COMBAT:
                            moving = false;
                            me->SetReactState(REACT_AGGRESSIVE);
                            events.ScheduleEvent(EVENT_DASHING_STRIKE, 5000);
                            break;
                        case EVENT_RISING_SPEED:
                            DoCast(me, SPELL_FRANTIC_FIGHTER, true);
                            break;
                        case EVENT_DASHING_STRIKE:
                            if (Unit* target = SelectTarget(SELECT_TARGET_RANDOM, 1, 0.0f, true))
                            {
                                SetGazeOn(target);
                                DoCast(target, SPELL_DASHING_STRIKE, false);
                            }
                            events.ScheduleEvent(EVENT_THOUSAND_BLADES, 3000);
                            events.ScheduleEvent(EVENT_DASHING_STRIKE, 13500);
                            break;
                        case EVENT_THOUSAND_BLADES:
                            DoCast(me, SPELL_THOUSAND_BLADES, false);
                            events.ScheduleEvent(EVENT_THOUSAND_BLADES_END, 4000);
                            break;
                        case EVENT_THOUSAND_BLADES_END:
                            me->SetReactState(REACT_AGGRESSIVE);
                            break;
                        default:
                            break;
                    }
                }

                if (!moving)
                    DoMeleeAttackIfReady();
            }

        private:
            bool moving;
            EventMap events;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new boss_commander_vojakAI(creature);
        }
};

// 63106
class npc_sikthik_swarmer : public CreatureScript
{
    public:
        npc_sikthik_swarmer() : CreatureScript("npc_sikthik_swarmer") { }

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_vojak_addAI(creature);
        }
};

// 61670
class npc_sikthik_demolisher : public CreatureScript
{
    public:
        npc_sikthik_demolisher() : CreatureScript("npc_sikthik_demolisher") { }

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_vojak_addAI(creature);
        }
};

// 61701
class npc_sikthik_warrior : public CreatureScript
{
    public:
        npc_sikthik_warrior() : CreatureScript("npc_sikthik_warrior") { }

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_vojak_addAI(creature);
        }
};

void AddSC_boss_commander_vojak()
{
    new boss_commander_vojak();
    new npc_yang_ironclaw();

    new npc_sikthik_demolisher();
    new npc_sikthik_swarmer();
    new npc_sikthik_warrior();
}
