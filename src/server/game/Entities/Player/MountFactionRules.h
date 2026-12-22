/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SKYFIRE_MOUNT_FACTION_RULES_H
#define SKYFIRE_MOUNT_FACTION_RULES_H

#include <cstdint>

// Which factions a mount belongs to. Kept free of game headers so unit tests can include it.
namespace Skyfire::MountFactions
{
    enum FactionMask : std::uint8_t
    {
        FACTION_NONE     = 0x0,
        FACTION_ALLIANCE = 0x1,
        FACTION_HORDE    = 0x2,
        FACTION_BOTH     = FACTION_ALLIANCE | FACTION_HORDE
    };

    // Factions that can use an item, from its race mask and its faction-only flags. A race mask
    // naming one race of a faction counts for that whole faction.
    inline std::uint8_t GetItemFactions(std::uint32_t allowableRace, bool allianceOnly, bool hordeOnly,
        std::uint32_t allianceRaces, std::uint32_t hordeRaces)
    {
        std::uint8_t factions = FACTION_NONE;
        if (!hordeOnly && (!allowableRace || (allowableRace & allianceRaces)))
            factions |= FACTION_ALLIANCE;
        if (!allianceOnly && (!allowableRace || (allowableRace & hordeRaces)))
            factions |= FACTION_HORDE;
        return factions;
    }

    // A mount nothing ties to a faction (FACTION_NONE) is open to everyone. A character without a
    // faction yet (neutral pandaren) gets only the mounts open to both.
    inline bool IsUsableBy(std::uint8_t mountFactions, std::uint8_t playerFaction)
    {
        if (mountFactions == FACTION_NONE || mountFactions == FACTION_BOTH)
            return true;
        return (mountFactions & playerFaction) != 0;
    }
}

#endif
