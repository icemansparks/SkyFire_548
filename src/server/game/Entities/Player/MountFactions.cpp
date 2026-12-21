/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "MountFactions.h"
#include "MountFactionRules.h"

#include "ItemPrototype.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "SharedDefines.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "Timer.h"

#include <unordered_map>

namespace
{
    // mount spell -> factions; mounts missing here belong to nobody in particular
    std::unordered_map<uint32, uint8> MountFactionStore;

    bool IsMount(uint32 spellId)
    {
        SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId);
        return spellInfo && spellInfo->IsAbilityOfSkillType(SKILL_MOUNTS);
    }
}

namespace Skyfire::MountFactions
{
    void Load()
    {
        uint32 oldMSTime = getMSTime();
        MountFactionStore.clear();

        // Most faction mounts carry no faction flag on the spell; the item teaching them does. A mount
        // taught by several items is open to every faction that can use one of them.
        for (auto const& itemPair : *sObjectMgr->GetItemTemplateStore())
        {
            ItemTemplate const& item = itemPair.second;
            for (_Spell const& itemSpell : item.Spells)
            {
                if (itemSpell.SpellId <= 0 || itemSpell.SpellTrigger != ITEM_SPELLTRIGGER_LEARN_SPELL_ID || !IsMount(itemSpell.SpellId))
                    continue;

                MountFactionStore[itemSpell.SpellId] |= GetItemFactions(item.AllowableRace,
                    (item.Flags2 & ITEM_FLAGS_EXTRA_ALLIANCE_ONLY) != 0, (item.Flags2 & ITEM_FLAGS_EXTRA_HORDE_ONLY) != 0,
                    RACEMASK_ALLIANCE, RACEMASK_HORDE);
            }
        }

        // A mount a faction change swaps for a counterpart belongs to its side, whatever its items say.
        for (auto const& spellPair : sObjectMgr->FactionChangeSpells)
        {
            if (IsMount(spellPair.first))
                MountFactionStore[spellPair.first] = FACTION_ALLIANCE;
            if (IsMount(spellPair.second))
                MountFactionStore[spellPair.second] = FACTION_HORDE;
        }

        uint32 alliance = 0;
        uint32 horde = 0;
        for (auto const& mount : MountFactionStore)
        {
            if (mount.second == FACTION_ALLIANCE)
                ++alliance;
            else if (mount.second == FACTION_HORDE)
                ++horde;
        }

        SF_LOG_INFO("server.loading", ">> Loaded %u Alliance and %u Horde mounts in %u ms", alliance, horde, GetMSTimeDiffToNow(oldMSTime));
    }

    bool CanKnow(SpellInfo const* spellInfo, uint32 raceMask)
    {
        auto itr = MountFactionStore.find(spellInfo->Id);
        if (itr == MountFactionStore.end())
            return true;

        uint8 playerFaction = FACTION_NONE;
        if (raceMask & RACEMASK_ALLIANCE)
            playerFaction = FACTION_ALLIANCE;
        else if (raceMask & RACEMASK_HORDE)
            playerFaction = FACTION_HORDE;

        return IsUsableBy(itr->second, playerFaction);
    }
}
