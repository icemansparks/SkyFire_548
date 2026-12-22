/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "MountFactionRules.h"

#include <iostream>

using namespace Skyfire::MountFactions;

namespace
{
    // race masks of the 5.4.8 mount items
    constexpr std::uint32_t ALLIANCE = 0x0120044D, HORDE = 0x020003B2, ALL = 0xFFFFFFFF;
    constexpr std::uint32_t NIGHT_ELF = 0x8;

    bool Expect(bool condition, char const* message)
    {
        if (!condition)
            std::cerr << message << '\n';

        return condition;
    }

    std::uint8_t Item(std::uint32_t races, bool allianceOnly = false, bool hordeOnly = false)
    {
        return GetItemFactions(races, allianceOnly, hordeOnly, ALLIANCE, HORDE);
    }

    bool TestItemFactions()
    {
        return Expect(Item(ALLIANCE) == FACTION_ALLIANCE, "An Alliance race mask should mean Alliance")
            & Expect(Item(HORDE) == FACTION_HORDE, "A Horde race mask should mean Horde")
            & Expect(Item(ALL) == FACTION_BOTH && Item(0) == FACTION_BOTH, "No race limit should mean both factions")
            & Expect(Item(ALL, true) == FACTION_ALLIANCE, "The Alliance-only flag should win over an open race mask")
            & Expect(Item(ALL, false, true) == FACTION_HORDE, "The Horde-only flag should win over an open race mask")
            & Expect(Item(NIGHT_ELF) == FACTION_ALLIANCE, "One race should count for its whole faction");
    }

    bool TestIsUsableBy()
    {
        return Expect(IsUsableBy(FACTION_ALLIANCE, FACTION_ALLIANCE), "An Alliance mount should suit the Alliance")
            & Expect(!IsUsableBy(FACTION_ALLIANCE, FACTION_HORDE), "An Alliance mount should not suit the Horde")
            & Expect(!IsUsableBy(FACTION_HORDE, FACTION_ALLIANCE), "A Horde mount should not suit the Alliance")
            & Expect(IsUsableBy(FACTION_BOTH, FACTION_HORDE) && IsUsableBy(FACTION_NONE, FACTION_HORDE),
                "A mount without a faction should suit everyone")
            & Expect(!IsUsableBy(FACTION_HORDE, FACTION_NONE) && IsUsableBy(FACTION_BOTH, FACTION_NONE),
                "A character without a faction should get only the shared mounts");
    }
}

int main()
{
    bool ok = TestItemFactions();
    ok &= TestIsUsableBy();
    return ok ? 0 : 1;
}
