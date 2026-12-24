/*
* This file is part of Project SkyFire https://www.projectskyfire.org. 
* See LICENSE.md file for Copyright information
*/

#include "ScriptMgr.h"
#include "InstanceScript.h"
#include "Player.h"
#include "ScriptedCreature.h"
#include "halls_of_lightning.h"

DoorData const doorData[] =
{
    { GO_VOLKHAN_DOOR, DATA_VOLKHAN, DOOR_TYPE_PASSAGE, BOUNDARY_NONE },
    { GO_IONAR_DOOR,   DATA_IONAR,   DOOR_TYPE_PASSAGE, BOUNDARY_NONE },
    { GO_LOKEN_DOOR,   DATA_LOKEN,   DOOR_TYPE_PASSAGE, BOUNDARY_NONE },
    { 0,               0,            DOOR_TYPE_ROOM,    BOUNDARY_NONE } // END
};

class instance_halls_of_lightning : public InstanceMapScript
{
    public:
        instance_halls_of_lightning() : InstanceMapScript(HoLScriptName, 602) { }

        struct instance_halls_of_lightning_InstanceMapScript : public InstanceScript
        {
            instance_halls_of_lightning_InstanceMapScript(Map* map) : InstanceScript(map)
            {
                SetBossNumber(EncounterCount);
                LoadDoorData(doorData);

                GeneralBjarngrimGUID = 0;
                VolkhanGUID          = 0;
                IonarGUID            = 0;
                LokenGUID            = 0;

                LokenGlobeGUID       = 0;

                HallOfWatchersMask   = 0;
            }

            void OnCreatureCreate(Creature* creature) OVERRIDE
            {
                switch (creature->GetEntry())
                {
                    case NPC_BJARNGRIM:
                        GeneralBjarngrimGUID = creature->GetGUID();
                        break;
                    case NPC_VOLKHAN:
                        VolkhanGUID = creature->GetGUID();
                        break;
                    case NPC_IONAR:
                        IonarGUID = creature->GetGUID();
                        break;
                    case NPC_LOKEN:
                        LokenGUID = creature->GetGUID();
                        break;
                    default:
                        break;
                }
            }

            void OnGameObjectCreate(GameObject* go) OVERRIDE
            {
                switch (go->GetEntry())
                {
                    case GO_VOLKHAN_DOOR:
                    case GO_IONAR_DOOR:
                    case GO_LOKEN_DOOR:
                        AddDoor(go, true);
                        break;
                    case GO_LOKEN_THRONE:
                        LokenGlobeGUID = go->GetGUID();
                        break;
                    default:
                        break;
                }
            }

            void OnGameObjectRemove(GameObject* go) OVERRIDE
            {
                switch (go->GetEntry())
                {
                    case GO_VOLKHAN_DOOR:
                    case GO_IONAR_DOOR:
                    case GO_LOKEN_DOOR:
                        AddDoor(go, false);
                        break;
                    default:
                        break;
                }
            }

            bool SetBossState(uint32 type, EncounterState state) OVERRIDE
            {
                if (!InstanceScript::SetBossState(type, state))
                    return false;

                switch (type)
                {
                    case DATA_LOKEN:
                        if (state == DONE)
                            if (GameObject* globe = instance->GetGameObject(LokenGlobeGUID))
                                globe->SendCustomAnim(0);
                        break;
                    default:
                        break;
                }

                return true;
            }

            void SetData(uint32 type, uint32 data) OVERRIDE
            {
                if (type == DATA_HALL_OF_WATCHERS)
                    HallOfWatchersMask |= data;
            }

            uint32 GetData(uint32 type) const OVERRIDE
            {
                if (type == DATA_HALL_OF_WATCHERS)
                    return HallOfWatchersMask;
                return 0;
            }

            uint64 GetData64(uint32 type) const OVERRIDE
            {
                switch (type)
                {
                    case DATA_BJARNGRIM:
                        return GeneralBjarngrimGUID;
                    case DATA_VOLKHAN:
                        return VolkhanGUID;
                    case DATA_IONAR:
                        return IonarGUID;
                    case DATA_LOKEN:
                        return LokenGUID;
                    default:
                        break;
                }
                return 0;
            }

            std::string GetSaveData() OVERRIDE
            {
                OUT_SAVE_INST_DATA;

                std::ostringstream saveStream;
                saveStream << "H L " << GetBossSaveData();

                OUT_SAVE_INST_DATA_COMPLETE;
                return saveStream.str();
            }

            void Load(const char* str) OVERRIDE
            {
                if (!str)
                {
                    OUT_LOAD_INST_DATA_FAIL;
                    return;
                }

                OUT_LOAD_INST_DATA(str);

                char dataHead1, dataHead2;

                std::istringstream loadStream(str);
                loadStream >> dataHead1 >> dataHead2;

                if (dataHead1 == 'H' && dataHead2 == 'L')
                {
                    for (uint32 i = 0; i < EncounterCount; ++i)
                    {
                        uint32 tmpState;
                        loadStream >> tmpState;
                        if (tmpState == IN_PROGRESS || tmpState > SPECIAL)
                            tmpState = NOT_STARTED;
                        SetBossState(i, EncounterState(tmpState));
                    }
                }
                else
                    OUT_LOAD_INST_DATA_FAIL;

                OUT_LOAD_INST_DATA_COMPLETE;
            }

        protected:
            uint64 GeneralBjarngrimGUID;
            uint64 VolkhanGUID;
            uint64 IonarGUID;
            uint64 LokenGUID;

            uint64 LokenGlobeGUID;

            uint32 HallOfWatchersMask;
        };

        InstanceScript* GetInstanceScript(InstanceMap* map) const OVERRIDE
        {
            return new instance_halls_of_lightning_InstanceMapScript(map);
        }
};

enum HallOfWatchers
{
    SPELL_FREEZE_ANIM         = 16245,
    SPELL_AWAKEN              = 52875,

    AT_HALL_OF_WATCHERS_1     = 5082,
    AT_HALL_OF_WATCHERS_2     = 5083,
    AT_HALL_OF_WATCHERS_3     = 5084
};

// The statues stand frozen, unselectable and immune in four groups. Each trigger wakes some of the two groups next to it.
class at_hall_of_watchers : public AreaTriggerScript
{
    public:
        at_hall_of_watchers() : AreaTriggerScript("at_hall_of_watchers") { }

        bool OnTrigger(Player* player, AreaTriggerEntry const* trigger) OVERRIDE
        {
            static float const groups[4][2] =
            {
                { 1256.571655f, -164.643295f },
                { 1217.440186f, -164.711990f },
                { 1178.418945f, -163.393524f },
                { 1175.898926f, -210.360596f }
            };

            uint32 triggerBit = 0;
            uint32 firstGroup = 0;
            uint32 count = 0;

            switch (trigger->id)
            {
                case AT_HALL_OF_WATCHERS_1:
                    triggerBit = 0x1;
                    firstGroup = 0;
                    count = 3;
                    break;
                case AT_HALL_OF_WATCHERS_2:
                    triggerBit = 0x2;
                    firstGroup = 1;
                    count = 3;
                    break;
                case AT_HALL_OF_WATCHERS_3:
                    triggerBit = 0x4;
                    firstGroup = 2;
                    count = 4;
                    break;
                default:
                    return true;
            }

            // Woken statues ignore a game master, so one must not use up the trigger
            if (player->IsGameMaster())
                return true;

            InstanceScript* instance = player->GetInstanceScript();
            if (!instance || (instance->GetData(DATA_HALL_OF_WATCHERS) & triggerBit))
                return true;

            instance->SetData(DATA_HALL_OF_WATCHERS, triggerBit);

            std::list<Creature*> statues;
            GetCreatureListWithEntryInGrid(statues, player, NPC_TITANIUM_SIEGEBREAKER, 200.0f);
            GetCreatureListWithEntryInGrid(statues, player, NPC_TITANIUM_THUNDERER, 200.0f);

            statues.remove_if([firstGroup](Creature* statue)
            {
                if (!statue->HasFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NOT_SELECTABLE))
                    return true;

                for (uint32 i = firstGroup; i < firstGroup + 2; ++i)
                    if (statue->GetExactDist2d(groups[i][0], groups[i][1]) <= 25.0f)
                        return false;

                return true;
            });

            Skyfire::Containers::RandomResizeList(statues, count);

            for (Creature* statue : statues)
            {
                statue->CastSpell(statue, SPELL_AWAKEN, true);
                statue->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_NOT_SELECTABLE);
                statue->m_Events.Schedule(2 * IN_MILLISECONDS, [statue]()
                {
                    statue->RemoveAurasDueToSpell(SPELL_FREEZE_ANIM);
                    statue->RemoveFlag(UNIT_FIELD_FLAGS, UNIT_FLAG_IMMUNE_TO_PC | UNIT_FLAG_IMMUNE_TO_NPC);
                    statue->AI()->DoZoneInCombat(statue, 200.0f);
                });
            }

            return true;
        }
};

void AddSC_instance_halls_of_lightning()
{
    new instance_halls_of_lightning();
    new at_hall_of_watchers();
}
