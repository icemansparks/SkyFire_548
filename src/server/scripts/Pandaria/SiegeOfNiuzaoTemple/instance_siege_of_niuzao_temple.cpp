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
#include "InstanceScript.h"
#include "siege_of_niuzao_temple.h"
#include "siege_of_niuzao_temple_save_data.h"

static DoorData const doorData[] =
{
    { GO_FIRE_WALL, BOSS_VOJAK, DOOR_TYPE_PASSAGE, BOUNDARY_NONE },
    { 0,            0,          DOOR_TYPE_ROOM,    BOUNDARY_NONE }
};

class instance_siege_of_niuzao_temple : public InstanceMapScript
{
    public:
        instance_siege_of_niuzao_temple() : InstanceMapScript(SiegeOfNiuzaoTempleScriptName, 1011) { }

        struct instance_siege_of_niuzao_temple_InstanceScript : public InstanceScript
        {
            instance_siege_of_niuzao_temple_InstanceScript(Map* map) : InstanceScript(map)
            {
                SetBossNumber(TOTAL_ENCOUNTERS);
                LoadDoorData(doorData);
                jinbakDoorGUID = 0;
                vojakDoorGUID = 0;
            }

            void OnGameObjectCreate(GameObject* go) OVERRIDE
            {
                switch (go->GetEntry())
                {
                    case GO_HARDENED_RESIN:
                        jinbakDoorGUID = go->GetGUID();

                        // SetBossState can't reach the object when it loads after the save data.
                        if (GetBossState(BOSS_JINBAK) == DONE)
                            go->RemoveFlag(GAMEOBJECT_FIELD_FLAGS, GO_FLAG_NOT_SELECTABLE);
                        break;
                    case GO_FIRE_WALL:
                        AddDoor(go, true);
                        break;
                    case GO_DOOR:
                        vojakDoorGUID = go->GetGUID();

                        // The gate Yang Ironclaw blasted open stays open after a reload.
                        if (GetBossState(BOSS_VOJAK) == DONE)
                            HandleGameObject(vojakDoorGUID, true, go);
                        break;
                    default:
                        break;
                }
            }

            void OnGameObjectRemove(GameObject* go) OVERRIDE
            {
                if (go->GetEntry() == GO_FIRE_WALL)
                    AddDoor(go, false);
            }

            void SetData(uint32 type, uint32 /*data*/) OVERRIDE
            {
                if (type == DATA_VOJAK_DOOR)
                    HandleGameObject(vojakDoorGUID, true);
            }

            bool SetBossState(uint32 type, EncounterState state) OVERRIDE
            {
                if (!InstanceScript::SetBossState(type, state))
                    return false;

                switch (type)
                {
                    case BOSS_JINBAK:
                        if (state == DONE)
                            if (GameObject* go = instance->GetGameObject(jinbakDoorGUID))
                                go->RemoveFlag(GAMEOBJECT_FIELD_FLAGS, GO_FLAG_NOT_SELECTABLE);
                        break;
                    default:
                        break;
                }

                return true;
            }

            std::string GetSaveData() OVERRIDE
            {
                OUT_SAVE_INST_DATA;

                std::string saveData = SiegeOfNiuzaoTempleSaveData::Write(GetBossSaveData());

                OUT_SAVE_INST_DATA_COMPLETE;
                return saveData;
            }

            void Load(char const* str) OVERRIDE
            {
                if (!str)
                {
                    OUT_LOAD_INST_DATA_FAIL;
                    return;
                }

                OUT_LOAD_INST_DATA(str);

                std::array<uint32, TOTAL_ENCOUNTERS> states;
                if (!SiegeOfNiuzaoTempleSaveData::Read(str, states))
                {
                    OUT_LOAD_INST_DATA_FAIL;
                    return;
                }

                for (uint32 i = 0; i < TOTAL_ENCOUNTERS; ++i)
                    SetBossState(i, EncounterState(states[i]));

                OUT_LOAD_INST_DATA_COMPLETE;
            }

        private:
            uint64 jinbakDoorGUID;
            uint64 vojakDoorGUID;
        };

        InstanceScript* GetInstanceScript(InstanceMap* map) const OVERRIDE
        {
            return new instance_siege_of_niuzao_temple_InstanceScript(map);
        }
};

void AddSC_instance_siege_of_niuzao_temple()
{
    new instance_siege_of_niuzao_temple();
}
