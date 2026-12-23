/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SKYFIRE_LOOT_GROUP_ROLL_H
#define SKYFIRE_LOOT_GROUP_ROLL_H

namespace Skyfire
{
namespace Looting
{
    // Picks one of a loot group's explicitly chanced items, or nullptr when the roll misses them all.
    // Items the loot already holds often enough are not picked. Their chance goes to the explicitly
    // chanced items left, in proportion, so this pick misses as often as on the first roll and the
    // group's equal-chanced items keep their share.
    // items:     pointers to entries with a float `chance` (percent)
    // isDropped: tells whether an item may not drop again
    // roll:      0 to below 100
    template <class Container, class IsDropped>
    typename Container::value_type PickExplicitlyChanced(Container const& items, IsDropped const& isDropped, float roll)
    {
        float totalChance = 0.0f;
        float remainingChance = 0.0f;
        for (typename Container::const_iterator itr = items.begin(); itr != items.end(); ++itr)
        {
            totalChance += (*itr)->chance;
            if (!isDropped(*itr))
                remainingChance += (*itr)->chance;
        }

        if (remainingChance <= 0.0f)
            return nullptr;

        if (remainingChance < totalChance)
            roll *= remainingChance / totalChance;

        for (typename Container::const_iterator itr = items.begin(); itr != items.end(); ++itr)
        {
            if (isDropped(*itr))
                continue;

            if ((*itr)->chance >= 100.0f)
                return *itr;

            roll -= (*itr)->chance;
            if (roll < 0)
                return *itr;
        }

        return nullptr;
    }
}
}

#endif
