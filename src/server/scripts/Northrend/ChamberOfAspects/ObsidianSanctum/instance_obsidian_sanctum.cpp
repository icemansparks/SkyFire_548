/*
* This file is part of Project SkyFire https://www.projectskyfire.org. 
* See LICENSE.md file for Copyright information
*/

#include "ScriptMgr.h"
#include "GameObject.h"
#include "InstanceScript.h"
#include "Player.h"
#include "obsidian_sanctum.h"

#include <set>

#define MAX_ENCOUNTER     1

uint32 const TWILIGHT_CHECK_INTERVAL = 1000;

/* Obsidian Sanctum encounters:
0 - Sartharion
*/

class instance_obsidian_sanctum : public InstanceMapScript
{
public:
    instance_obsidian_sanctum() : InstanceMapScript("instance_obsidian_sanctum", 615) { }

    InstanceScript* GetInstanceScript(InstanceMap* map) const OVERRIDE
    {
        return new instance_obsidian_sanctum_InstanceMapScript(map);
    }

    struct instance_obsidian_sanctum_InstanceMapScript : public InstanceScript
    {
        instance_obsidian_sanctum_InstanceMapScript(Map* map) : InstanceScript(map) { }

        uint32 m_auiEncounter[MAX_ENCOUNTER];
        uint64 m_uiSartharionGUID;
        uint64 m_uiTenebronGUID;
        uint64 m_uiShadronGUID;
        uint64 m_uiVesperonGUID;
        uint64 m_uiAcolyteOfShadronGUID;
        uint64 m_uiAcolyteOfVesperonGUID;

        std::set<uint64> m_twilightCreatures;               // acolytes and eggs, the reason to be in the twilight
        std::set<uint64> m_twilightPortals;
        uint32 m_uiTwilightCheckTimer;

        bool m_bTenebronKilled;
        bool m_bShadronKilled;
        bool m_bVesperonKilled;

        void Initialize() OVERRIDE
        {
            memset(&m_auiEncounter, 0, sizeof(m_auiEncounter));

            m_uiSartharionGUID = 0;
            m_uiTenebronGUID   = 0;
            m_uiShadronGUID    = 0;
            m_uiVesperonGUID   = 0;
            m_uiAcolyteOfShadronGUID  = 0;
            m_uiAcolyteOfVesperonGUID = 0;
            m_uiTwilightCheckTimer = TWILIGHT_CHECK_INTERVAL;

            m_bTenebronKilled = false;
            m_bShadronKilled = false;
            m_bVesperonKilled = false;
        }

        bool IsEncounterInProgress() const OVERRIDE
        {
            for (uint8 i = 0; i < MAX_ENCOUNTER; ++i)
                if (m_auiEncounter[i] == IN_PROGRESS)
                    return true;

            return false;
        }

        void OnCreatureCreate(Creature* creature) OVERRIDE
        {
            switch (creature->GetEntry())
            {
                case NPC_SARTHARION:
                    m_uiSartharionGUID = creature->GetGUID();
                    break;
                //three dragons below set to active state once created.
                //we must expect bigger raid to encounter main boss, and then three dragons must be active due to grid differences
                case NPC_TENEBRON:
                    m_uiTenebronGUID = creature->GetGUID();
                    creature->setActive(true);
                    break;
                case NPC_SHADRON:
                    m_uiShadronGUID = creature->GetGUID();
                    creature->setActive(true);
                    break;
                case NPC_VESPERON:
                    m_uiVesperonGUID = creature->GetGUID();
                    creature->setActive(true);
                    break;
                case NPC_ACOLYTE_OF_SHADRON:
                    m_uiAcolyteOfShadronGUID = creature->GetGUID();
                    m_twilightCreatures.insert(creature->GetGUID());
                    break;
                case NPC_ACOLYTE_OF_VESPERON:
                    m_uiAcolyteOfVesperonGUID = creature->GetGUID();
                    m_twilightCreatures.insert(creature->GetGUID());
                    break;
                case NPC_TWILIGHT_EGG:
                case NPC_SARTHARION_TWILIGHT_EGG:
                    m_twilightCreatures.insert(creature->GetGUID());
                    break;
            }
        }

        void OnGameObjectCreate(GameObject* go) OVERRIDE
        {
            if (go->GetEntry() == GO_TWILIGHT_PORTAL)
                m_twilightPortals.insert(go->GetGUID());
        }

        // The acolytes' death script skips players in a fight and those who enter later, and the
        // eggs have none. A player in the twilight sees neither the portal nor the drake, so
        // nothing but a script brings them out.
        void Update(uint32 diff) OVERRIDE
        {
            if (m_uiTwilightCheckTimer > diff)
            {
                m_uiTwilightCheckTimer -= diff;
                return;
            }
            m_uiTwilightCheckTimer = TWILIGHT_CHECK_INTERVAL;

            for (std::set<uint64>::iterator itr = m_twilightCreatures.begin(); itr != m_twilightCreatures.end();)
            {
                Creature* creature = instance->GetCreature(*itr);
                if (creature && creature->IsAlive())
                    ++itr;
                else
                    m_twilightCreatures.erase(itr++);
            }

            if (m_twilightCreatures.empty())
                CloseTwilight();
        }

        void CloseTwilight()
        {
            for (std::set<uint64>::const_iterator itr = m_twilightPortals.begin(); itr != m_twilightPortals.end(); ++itr)
            {
                // Not SetRespawnTime(0): an object without a respawn delay counts as spawned.
                GameObject* portal = instance->GetGameObject(*itr);
                if (portal && portal->isSpawned())
                    portal->SetLootState(LootState::GO_JUST_DEACTIVATED);
            }

            Map::PlayerList const& players = instance->GetPlayers();
            for (Map::PlayerList::const_iterator itr = players.begin(); itr != players.end(); ++itr)
            {
                Player* player = itr->GetSource();
                if (!player || (!player->HasAura(SPELL_TWILIGHT_SHIFT_ENTER) && !player->HasAura(SPELL_TWILIGHT_SHIFT)))
                    continue;

                if (player->IsAlive())
                {
                    player->CastSpell(player, SPELL_TWILIGHT_SHIFT_REMOVAL_ALL, true);
                    player->CastSpell(player, SPELL_TWILIGHT_RESIDUE, true);
                }
                player->RemoveAurasDueToSpell(SPELL_TWILIGHT_SHIFT_ENTER);
                player->RemoveAurasDueToSpell(SPELL_TWILIGHT_SHIFT);
            }
        }

        void SetData(uint32 uiType, uint32 uiData) OVERRIDE
        {
            if (uiType == TYPE_SARTHARION_EVENT)
                m_auiEncounter[0] = uiData;
            else if (uiType == TYPE_TENEBRON_PREKILLED)
                m_bTenebronKilled = true;
            else if (uiType == TYPE_SHADRON_PREKILLED)
                m_bShadronKilled = true;
            else if (uiType == TYPE_VESPERON_PREKILLED)
                m_bVesperonKilled = true;
        }

        uint32 GetData(uint32 uiType) const OVERRIDE
        {
            if (uiType == TYPE_SARTHARION_EVENT)
                return m_auiEncounter[0];
            else if (uiType == TYPE_TENEBRON_PREKILLED)
                return m_bTenebronKilled;
            else if (uiType == TYPE_SHADRON_PREKILLED)
                return m_bShadronKilled;
            else if (uiType == TYPE_VESPERON_PREKILLED)
                return m_bVesperonKilled;

            return 0;
        }

        uint64 GetData64(uint32 uiData) const OVERRIDE
        {
            switch (uiData)
            {
                case DATA_SARTHARION:
                    return m_uiSartharionGUID;
                case DATA_TENEBRON:
                    return m_uiTenebronGUID;
                case DATA_SHADRON:
                    return m_uiShadronGUID;
                case DATA_VESPERON:
                    return m_uiVesperonGUID;
                case DATA_ACOLYTE_OF_SHADRON:
                    return m_uiAcolyteOfShadronGUID;
                case DATA_ACOLYTE_OF_VESPERON:
                    return m_uiAcolyteOfVesperonGUID;
            }
            return 0;
        }
    };
};

// The default use of a goober hides it after the first click. The portal stays open for the
// raid until its time is up.
class go_obsidian_twilight_portal : public GameObjectScript
{
public:
    go_obsidian_twilight_portal() : GameObjectScript("go_obsidian_twilight_portal") { }

    bool OnGossipHello(Player* player, GameObject* go) OVERRIDE
    {
        if (go->isSpawned())
            player->CastSpell(player, SPELL_TWILIGHT_SHIFT_ENTER, true);
        return true;
    }
};

void AddSC_instance_obsidian_sanctum()
{
    new instance_obsidian_sanctum();
    new go_obsidian_twilight_portal();
}
