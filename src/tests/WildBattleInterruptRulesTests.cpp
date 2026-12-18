/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "WildBattleInterruptRules.h"

#include <iostream>

namespace
{
    using Skyfire::WildBattleInterrupt::AttackEndsBattle;

    bool Expect(bool condition, char const* message)
    {
        if (!condition)
            std::cerr << message << '\n';

        return condition;
    }

    bool TestPlayerAttackEndsWildBattle()
    {
        return Expect(AttackEndsBattle(true, false, true, false),
            "Another player attacking someone in a wild pet battle should end it");
    }

    bool TestCreatureAttackDoesNotEndBattle()
    {
        return Expect(!AttackEndsBattle(true, false, false, false),
            "A creature no player controls should not end a wild pet battle");
    }

    bool TestOwnUnitDoesNotEndBattle()
    {
        return Expect(!AttackEndsBattle(true, false, true, true),
            "The player's own units should not end their wild pet battle");
    }

    bool TestOnlyRunningWildBattlesEnd()
    {
        return Expect(!AttackEndsBattle(false, false, true, false)
                && !AttackEndsBattle(true, true, true, false),
            "Only a running wild pet battle should end on a player attack, not a finished or PvP one");
    }
}

int main()
{
    bool ok = true;
    ok &= TestPlayerAttackEndsWildBattle();
    ok &= TestCreatureAttackDoesNotEndBattle();
    ok &= TestOwnUnitDoesNotEndBattle();
    ok &= TestOnlyRunningWildBattlesEnd();
    return ok ? 0 : 1;
}
