/*
* This file is part of Project SkyFire https://www.projectskyfire.org. 
* See LICENSE.md file for Copyright information
*/

#include "ScriptMgr.h"
#include "InstanceScript.h"
#include "firelands.h"

class instance_firelands : public InstanceMapScript
{
    public:
        instance_firelands() : InstanceMapScript(FirelandsScriptName, 720) { }

        struct instance_firelands_InstanceScript : public InstanceScript
        {
            instance_firelands_InstanceScript(InstanceMap* map) : InstanceScript(map),
                _alysrazorGUID(0), _volcanoGUID(0), _eventBunnyGUID(0)
            {
            }

            void Initialize() OVERRIDE
            {
                SetBossNumber(EncounterCount);
            }

            void Load(char const* data) OVERRIDE
            {
                InstanceScript::Load(data);

                // She is summoned, so after a reload no creature is there to reset her fight, and a fight in
                // progress keeps everyone out of the raid.
                if (GetBossState(DATA_ALYSRAZOR) == IN_PROGRESS)
                    SetBossState(DATA_ALYSRAZOR, NOT_STARTED);
            }

            void OnCreatureCreate(Creature* creature) OVERRIDE
            {
                switch (creature->GetEntry())
                {
                    case NPC_ALYSRAZOR:
                        _alysrazorGUID = creature->GetGUID();
                        break;
                    case NPC_FIRELANDS_EVENT_BUNNY:
                        _eventBunnyGUID = creature->GetGUID();
                        break;
                    case NPC_SMOULDERING_HATCHLING:
                        // Cannot directly start attacking here as the creature is not yet on map
                        creature->m_Events.AddEvent(new DelayedAttackStartEvent(creature), creature->m_Events.CalculateTime(500));
                        break;
                }
            }

            void OnGameObjectCreate(GameObject* go) OVERRIDE
            {
                if (go->GetEntry() == GO_VOLCANO)
                    _volcanoGUID = go->GetGUID();
            }

            uint64 GetData64(uint32 type) const OVERRIDE
            {
                switch (type)
                {
                    case DATA_ALYSRAZOR:
                        return _alysrazorGUID;
                    case DATA_VOLCANO:
                        return _volcanoGUID;
                    case DATA_EVENT_BUNNY:
                        return _eventBunnyGUID;
                    default:
                        return 0;
                }
            }

        private:
            uint64 _alysrazorGUID;
            uint64 _volcanoGUID;
            uint64 _eventBunnyGUID;
        };

        InstanceScript* GetInstanceScript(InstanceMap* map) const OVERRIDE
        {
            return new instance_firelands_InstanceScript(map);
        }
};

void AddSC_instance_firelands()
{
    new instance_firelands();
}
