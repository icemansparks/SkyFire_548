/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "GameObject.h"
#include "InstanceScript.h"
#include "Map.h"
#include "ScriptedCreature.h"
#include "ScriptMgr.h"

#include <sstream>

enum SiegeOfOrgrimmarData
{
    DATA_CHEST_OPENED = 0
};

// Saved in the instance data
enum SiegeOfOrgrimmarChestState
{
    CHEST_HIDDEN      = 0,
    CHEST_SHOWN       = 1,
    CHEST_OPENED      = 2
};

struct SiegeOfOrgrimmarChest
{
    uint32 Boss;
    uint32 Normal;
    uint32 Heroic;
};

// The index is the chest's place in the saved data
SiegeOfOrgrimmarChest const BossChests[] =
{
    { 71543, 232092, 233028 }, // Immerseus
    { 71734, 232164, 233029 }, // Sha of Pride
    { 71889, 232166, 233030 }  // Spoils of Pandaria: not attackable, its encounter has to kill it at the end
};

uint32 const MAX_BOSS_CHESTS = sizeof(BossChests) / sizeof(BossChests[0]);

class instance_siege_of_orgrimmar : public InstanceMapScript
{
    public:
        instance_siege_of_orgrimmar() : InstanceMapScript("instance_siege_of_orgrimmar", 1136) { }

        struct instance_siege_of_orgrimmar_InstanceMapScript : public InstanceScript
        {
            instance_siege_of_orgrimmar_InstanceMapScript(Map* map) : InstanceScript(map) { }

            // The spawn masks load one chest per boss, the one of the instance's raid mode
            uint64 ChestGUIDs[MAX_BOSS_CHESTS];
            uint32 ChestStates[MAX_BOSS_CHESTS];

            void Initialize() OVERRIDE
            {
                for (uint32 i = 0; i < MAX_BOSS_CHESTS; ++i)
                {
                    ChestGUIDs[i] = 0;
                    ChestStates[i] = CHEST_HIDDEN;
                }
            }

            void OnGameObjectCreate(GameObject* gameObject) OVERRIDE
            {
                for (uint32 i = 0; i < MAX_BOSS_CHESTS; ++i)
                {
                    if (gameObject->GetEntry() != BossChests[i].Normal && gameObject->GetEntry() != BossChests[i].Heroic)
                        continue;

                    ChestGUIDs[i] = gameObject->GetGUID();
                    // The chests are hidden by default, and the core saves no state for such a spawn:
                    // a reloaded instance shows them again only from the saved state.
                    if (ChestStates[i] == CHEST_SHOWN)
                        gameObject->SetRespawnTime(gameObject->GetRespawnDelay());
                    return;
                }
            }

            void OnUnitDeath(Unit* unit) OVERRIDE
            {
                Creature* creature = unit->ToCreature();
                if (!creature)
                    return;

                for (uint32 i = 0; i < MAX_BOSS_CHESTS; ++i)
                {
                    if (creature->GetEntry() != BossChests[i].Boss)
                        continue;

                    if (ChestStates[i] != CHEST_HIDDEN)
                        return;

                    ChestStates[i] = CHEST_SHOWN;
                    DoRespawnGameObject(ChestGUIDs[i], WEEK);
                    SaveToDB();
                    return;
                }
            }

            void SetData(uint32 type, uint32 data) OVERRIDE
            {
                if (type != DATA_CHEST_OPENED)
                    return;

                // Counts from the first opening, not the last item: the rolled loot lives only in
                // memory, so a chest shown again after a reload would roll a new set.
                for (uint32 i = 0; i < MAX_BOSS_CHESTS; ++i)
                {
                    if ((data != BossChests[i].Normal && data != BossChests[i].Heroic) || ChestStates[i] != CHEST_SHOWN)
                        continue;

                    ChestStates[i] = CHEST_OPENED;
                    SaveToDB();
                    return;
                }
            }

            std::string GetSaveData() OVERRIDE
            {
                OUT_SAVE_INST_DATA;

                std::ostringstream saveStream;
                saveStream << "S O";
                for (uint32 i = 0; i < MAX_BOSS_CHESTS; ++i)
                    saveStream << ' ' << ChestStates[i];

                OUT_SAVE_INST_DATA_COMPLETE;
                return saveStream.str();
            }

            void Load(char const* strIn) OVERRIDE
            {
                if (!strIn)
                {
                    OUT_LOAD_INST_DATA_FAIL;
                    return;
                }

                OUT_LOAD_INST_DATA(strIn);

                std::istringstream loadStream(strIn);
                char dataHead1 = 0;
                char dataHead2 = 0;
                loadStream >> dataHead1 >> dataHead2;

                uint32 states[MAX_BOSS_CHESTS];
                for (uint32 i = 0; i < MAX_BOSS_CHESTS; ++i)
                    loadStream >> states[i];

                if (!loadStream || dataHead1 != 'S' || dataHead2 != 'O')
                {
                    OUT_LOAD_INST_DATA_FAIL;
                    return;
                }

                for (uint32 i = 0; i < MAX_BOSS_CHESTS; ++i)
                    ChestStates[i] = states[i];

                OUT_LOAD_INST_DATA_COMPLETE;
            }
        };

        InstanceScript* GetInstanceScript(InstanceMap* map) const OVERRIDE
        {
            return new instance_siege_of_orgrimmar_InstanceMapScript(map);
        }
};

class go_siege_of_orgrimmar_boss_chest : public GameObjectScript
{
    public:
        go_siege_of_orgrimmar_boss_chest() : GameObjectScript("go_siege_of_orgrimmar_boss_chest") { }

        void OnLootStateChanged(GameObject* go, uint32 state, Unit* /*unit*/) OVERRIDE
        {
            if (state != uint32(LootState::GO_ACTIVATED))
                return;

            if (InstanceScript* instance = go->GetInstanceScript())
                instance->SetData(DATA_CHEST_OPENED, go->GetEntry());
        }
};

void AddSC_instance_siege_of_orgrimmar()
{
    new instance_siege_of_orgrimmar();
    new go_siege_of_orgrimmar_boss_chest();
}
