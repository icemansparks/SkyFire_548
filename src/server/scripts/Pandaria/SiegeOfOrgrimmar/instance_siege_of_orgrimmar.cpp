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

enum SiegeOfOrgrimmarCreatures
{
    NPC_IMMERSEUS = 71543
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
    { NPC_IMMERSEUS, 232092, 233028 },
    { 71734, 232164, 233029 }, // Sha of Pride
    { 71889, 232166, 233030 }  // Spoils of Pandaria: not attackable, its encounter has to kill it at the end
};

uint32 const MAX_BOSS_CHESTS = sizeof(BossChests) / sizeof(BossChests[0]);

// The bosses whose defeat opens a door. The index is the boss's place in the saved data.
enum SiegeOfOrgrimmarBosses
{
    DATA_IMMERSEUS              = 0,
    DATA_FALLEN_PROTECTORS      = 1,
    DATA_IRON_JUGGERNAUT        = 2,
    DATA_KORKRON_DARK_SHAMANS   = 3,
    DATA_GENERAL_NAZGRIM        = 4,
    DATA_MALKOROK               = 5,
    DATA_SIEGECRAFTER_BLACKFUSE = 6,
    MAX_DOOR_BOSSES
};

struct SiegeOfOrgrimmarBossCreature
{
    uint32 Entry;
    uint32 BossId;
};

// A boss of several creatures is defeated when all of them are dead
SiegeOfOrgrimmarBossCreature const BossCreatures[] =
{
    { NPC_IMMERSEUS, DATA_IMMERSEUS },
    { 71475, DATA_FALLEN_PROTECTORS },      // Rook Stonetoe
    { 71479, DATA_FALLEN_PROTECTORS },      // He Softfoot
    { 71480, DATA_FALLEN_PROTECTORS },      // Sun Tenderheart
    { 71466, DATA_IRON_JUGGERNAUT },
    { 71859, DATA_KORKRON_DARK_SHAMANS },   // Earthbreaker Haromm
    { 71858, DATA_KORKRON_DARK_SHAMANS },   // Wavebinder Kardris
    { 71515, DATA_GENERAL_NAZGRIM },
    { 71454, DATA_MALKOROK },
    { 71504, DATA_SIEGECRAFTER_BLACKFUSE }
};

uint32 const MAX_BOSS_CREATURES = sizeof(BossCreatures) / sizeof(BossCreatures[0]);

enum SiegeOfOrgrimmarSpells
{
    // Not in the 5.4.8 client: the criteria of the wing and boss achievements name it as their spell target
    SPELL_IMMERSEUS_KILL_CREDIT = 145889
};

enum SiegeOfOrgrimmarWorldStates
{
    // No More Tears: 1 once the raid has killed 10 Tears of the Vale
    WORLDSTATE_NO_MORE_TEARS = 14463
};

// Norushen, the Spoils of Pandaria and the Paragons of the Klaxxi have no encounter, and the
// events that open some doors on the way have no script. Until they do, such a door opens at the
// defeat of the last boss before it, so that it does not end the raid. Each of these encounters
// and events has to take over its doors.
DoorData const SiegeDoors[] =
{
    { 221245, DATA_IMMERSEUS,              DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Immerseus Door
    { 221663, DATA_IMMERSEUS,              DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Massive Ancient Door: event before the Fallen Protectors
    { 221611, DATA_FALLEN_PROTECTORS,      DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Sha Field
    { 221602, DATA_FALLEN_PROTECTORS,      DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Sha Energy Wall: event before Norushen
    { 221620, DATA_FALLEN_PROTECTORS,      DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Mysterious Ornate Door: event before Norushen
    { 221447, DATA_FALLEN_PROTECTORS,      DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Norushen Exit: Norushen
    { 221446, DATA_FALLEN_PROTECTORS,      DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Pride Entrance: closed only during the Sha of Pride
    { 223739, DATA_IRON_JUGGERNAUT,        DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // The Gates of Orgrimmar: event after the Iron Juggernaut
    { 223231, DATA_KORKRON_DARK_SHAMANS,   DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Rusted Iron Portcullis
    { 221793, DATA_GENERAL_NAZGRIM,        DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Massive Ironbound Door
    { 221785, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Jagged Iron Gate
    { 221794, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Iron Gate, into the storerooms: Spoils of Pandaria
    { 221795, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Iron Gate, into the storerooms: Spoils of Pandaria
    { 221796, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Iron Gate, into the storerooms: Spoils of Pandaria
    { 221797, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Iron Gate, into the storerooms: Spoils of Pandaria
    { 221798, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Iron Gate, out of the storerooms: Spoils of Pandaria
    { 221799, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Iron Gate, out of the storerooms: Spoils of Pandaria
    { 221800, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Iron Gate, out of the storerooms: Spoils of Pandaria
    { 221801, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Iron Gate, out of the storerooms: Spoils of Pandaria
    { 223058, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Massive Ironbound Door: Spoils of Pandaria
    { 223222, DATA_MALKOROK,               DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Thok's cage: event before Thok the Bloodthirsty
    { 221912, DATA_SIEGECRAFTER_BLACKFUSE, DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Massive Ironbound Door
    { 223235, DATA_SIEGECRAFTER_BLACKFUSE, DOOR_TYPE_PASSAGE, BOUNDARY_NONE }, // Massive Ironbound Door: Paragons of the Klaxxi
    { 0,      0,                           DOOR_TYPE_ROOM,    BOUNDARY_NONE }
};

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
            uint64 BossGUIDs[MAX_BOSS_CREATURES];

            void Initialize() OVERRIDE
            {
                SetBossNumber(MAX_DOOR_BOSSES);
                LoadDoorData(SiegeDoors);

                // Nothing counts the Tears yet. An unset state passes, and every kill would earn the achievement
                instance->SetWorldState(WORLDSTATE_NO_MORE_TEARS, 0);

                for (uint32 i = 0; i < MAX_DOOR_BOSSES; ++i)
                    SetBossState(i, NOT_STARTED);

                for (uint32 i = 0; i < MAX_BOSS_CREATURES; ++i)
                    BossGUIDs[i] = 0;

                for (uint32 i = 0; i < MAX_BOSS_CHESTS; ++i)
                {
                    ChestGUIDs[i] = 0;
                    ChestStates[i] = CHEST_HIDDEN;
                }
            }

            void OnCreatureCreate(Creature* creature) OVERRIDE
            {
                for (uint32 i = 0; i < MAX_BOSS_CREATURES; ++i)
                    if (creature->GetEntry() == BossCreatures[i].Entry)
                        BossGUIDs[i] = creature->GetGUID();

                // A boss killed before its defeat was in the saved data loads dead
                if (!creature->IsAlive())
                    UpdateDefeatedBoss(creature);
            }

            // A creature gets a new GUID when its grid loads again
            void OnCreatureRemove(Creature* creature) OVERRIDE
            {
                for (uint32 i = 0; i < MAX_BOSS_CREATURES; ++i)
                    if (BossGUIDs[i] == creature->GetGUID())
                        BossGUIDs[i] = 0;
            }

            void OnGameObjectRemove(GameObject* gameObject) OVERRIDE
            {
                AddDoor(gameObject, false);
            }

            void OnGameObjectCreate(GameObject* gameObject) OVERRIDE
            {
                // Takes only the entries of SiegeDoors
                AddDoor(gameObject, true);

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

            void UpdateDefeatedBoss(Creature* creature)
            {
                uint32 bossId = MAX_DOOR_BOSSES;
                for (uint32 i = 0; i < MAX_BOSS_CREATURES; ++i)
                    if (creature->GetEntry() == BossCreatures[i].Entry)
                        bossId = BossCreatures[i].BossId;

                if (bossId == MAX_DOOR_BOSSES)
                    return;

                for (uint32 i = 0; i < MAX_BOSS_CREATURES; ++i)
                {
                    if (BossCreatures[i].BossId != bossId || BossCreatures[i].Entry == creature->GetEntry())
                        continue;

                    // Not loaded: its own load decides
                    if (!BossGUIDs[i])
                        return;

                    Creature* other = instance->GetCreature(BossGUIDs[i]);
                    if (other && other->IsAlive())
                        return;
                }

                SetBossState(bossId, DONE);
            }

            void OnUnitDeath(Unit* unit) OVERRIDE
            {
                Creature* creature = unit->ToCreature();
                if (!creature)
                    return;

                UpdateDefeatedBoss(creature);

                if (creature->GetEntry() == NPC_IMMERSEUS)
                    DoUpdateAchievementCriteria(ACHIEVEMENT_CRITERIA_TYPE_BE_SPELL_TARGET, SPELL_IMMERSEUS_KILL_CREDIT);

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
                saveStream << ' ' << GetBossSaveData();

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

                // Data saved before the doors were scripted ends after the chests
                uint32 bossState = 0;
                for (uint32 i = 0; i < MAX_DOOR_BOSSES && loadStream >> bossState; ++i)
                    if (bossState == DONE)
                        SetBossState(i, DONE);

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
