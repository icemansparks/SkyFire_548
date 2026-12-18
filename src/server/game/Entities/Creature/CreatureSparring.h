/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SKYFIRESERVER_CREATURE_SPARRING_H
#define SKYFIRESERVER_CREATURE_SPARRING_H

#include <cstdint>

namespace Skyfire
{
namespace Sparring
{
    // Damage an NPC victim takes from another NPC when it spars down to sparringPct of its health
    // (TrinityCore creature_template_sparring). Never drops the victim below that line and never kills it.
    uint32_t CalculateDamage(uint32_t health, uint32_t maxHealth, float sparringPct, uint32_t damage);

    // Whether a melee swing from another NPC is shown as fake damage (victim already at or below its line).
    bool ShouldFakeDamage(float healthPct, float sparringPct);
}
}

#endif
