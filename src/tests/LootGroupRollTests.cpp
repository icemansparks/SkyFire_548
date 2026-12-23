/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "LootGroupRoll.h"

#include <cmath>
#include <iostream>
#include <list>
#include <map>
#include <set>
#include <vector>

namespace
{
    struct Item
    {
        int id;
        float chance;
    };

    int const NOTHING = 0;
    int const ROLLS = 10000;

    struct IsDropped
    {
        explicit IsDropped(std::set<int> const& ids) : _ids(ids) { }
        bool operator()(Item const* item) const { return _ids.count(item->id) != 0; }

    private:
        std::set<int> const& _ids;
    };

    bool Expect(bool condition, char const* message)
    {
        if (!condition)
            std::cerr << message << '\n';

        return condition;
    }

    // Share in percent of evenly spread rolls that give each item; ids count from 1.
    std::map<int, float> Shares(std::vector<float> const& chances, std::set<int> const& dropped)
    {
        std::vector<Item> items;
        for (size_t i = 0; i < chances.size(); ++i)
        {
            Item const item = { int(i) + 1, chances[i] };
            items.push_back(item);
        }

        std::list<Item const*> group;
        for (size_t i = 0; i < items.size(); ++i)
            group.push_back(&items[i]);

        std::map<int, float> shares;
        for (int i = 0; i < ROLLS; ++i)
        {
            float const roll = (i + 0.5f) * 100.0f / ROLLS;
            Item const* item = Skyfire::Looting::PickExplicitlyChanced(group, IsDropped(dropped), roll);
            shares[item ? item->id : NOTHING] += 100.0f / ROLLS;
        }
        return shares;
    }

    bool Near(float value, float expected)
    {
        return std::fabs(value - expected) < 0.1f;
    }

    bool TestFirstRollKeepsTheChances()
    {
        std::map<int, float> shares = Shares({ 20.0f, 30.0f, 10.0f }, {});
        return Expect(Near(shares[1], 20.0f) && Near(shares[2], 30.0f) && Near(shares[3], 10.0f) && Near(shares[NOTHING], 40.0f),
            "With nothing dropped yet every item should keep its own chance");
    }

    bool TestFullGroupNeverMisses()
    {
        std::map<int, float> shares = Shares({ 20.0f, 20.0f, 20.0f, 20.0f, 20.0f }, { 2 });
        return Expect(Near(shares[NOTHING], 0.0f) && Near(shares[2], 0.0f) && Near(shares[1], 25.0f) && Near(shares[5], 25.0f),
            "A group of 100 percent should always give one of the items left");
    }

    bool TestUnevenChancesStayInProportion()
    {
        std::map<int, float> shares = Shares({ 50.0f, 40.0f, 10.0f }, { 1 });
        return Expect(Near(shares[2], 80.0f) && Near(shares[3], 20.0f),
            "The items left should share the free chance in proportion to their own");
    }

    bool TestPartialGroupKeepsItsMiss()
    {
        std::map<int, float> shares = Shares({ 20.0f, 20.0f, 20.0f }, { 1 });
        return Expect(Near(shares[NOTHING], 40.0f) && Near(shares[2], 30.0f) && Near(shares[3], 30.0f),
            "A group below 100 percent should miss as often as on its first roll");
    }

    bool TestAllDroppedGivesNothing()
    {
        std::map<int, float> shares = Shares({ 50.0f, 50.0f }, { 1, 2 });
        return Expect(Near(shares[NOTHING], 100.0f), "A group with every item dropped should give nothing")
            && Expect(Near(Shares({}, {})[NOTHING], 100.0f), "An empty group should give nothing");
    }

    bool TestGuaranteedItem()
    {
        std::map<int, float> shares = Shares({ 100.0f, 100.0f }, { 1 });
        return Expect(Near(shares[2], 100.0f), "The second item of 100 percent should follow the first");
    }
}

int main()
{
    bool passed = true;

    passed &= TestFirstRollKeepsTheChances();
    passed &= TestFullGroupNeverMisses();
    passed &= TestUnevenChancesStayInProportion();
    passed &= TestPartialGroupKeepsItsMiss();
    passed &= TestAllDroppedGivesNothing();
    passed &= TestGuaranteedItem();

    return passed ? 0 : 1;
}
