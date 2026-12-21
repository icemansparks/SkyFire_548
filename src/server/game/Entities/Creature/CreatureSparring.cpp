/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "CreatureSparring.h"

namespace Skyfire
{
namespace Sparring
{
    uint32_t CalculateDamage(uint32_t health, uint32_t maxHealth, float sparringPct, uint32_t damage)
    {
        if (sparringPct <= 0.0f)
            return damage;

        if (health == 0)
            return 0;

        uint32_t const sparringHealth = uint32_t(float(maxHealth) * sparringPct / 100.0f);
        if (health <= sparringHealth)
            return 0;

        // Upstream computes health - damage on unsigned values, which wraps when damage exceeds health.
        uint32_t const headroom = health - sparringHealth;
        if (damage >= headroom)
            damage = headroom;

        if (damage >= health)
            return health - 1;

        return damage;
    }

    bool ShouldFakeDamage(float healthPct, float sparringPct)
    {
        return sparringPct > 0.0f && healthPct <= sparringPct;
    }
}
}
