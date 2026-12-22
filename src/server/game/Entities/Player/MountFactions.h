/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SKYFIRE_MOUNT_FACTIONS_H
#define SKYFIRE_MOUNT_FACTIONS_H

#include "Define.h"

class SpellInfo;

namespace Skyfire::MountFactions
{
    // Needs the item templates and the faction change spell pairs.
    void Load();

    // False for a mount that belongs to the other faction. Always true for spells that are no mount.
    bool CanKnow(SpellInfo const* spellInfo, uint32 raceMask);
}

#endif
