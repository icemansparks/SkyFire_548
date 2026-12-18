/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "CreatureSparring.h"

#include <iostream>

namespace
{
    bool Expect(bool condition, char const* message)
    {
        if (condition)
            return true;

        std::cerr << message << '\n';
        return false;
    }

    bool TestNoSparringKeepsDamage()
    {
        return Expect(Skyfire::Sparring::CalculateDamage(100, 100, 0.0f, 150) == 150,
            "A creature without a sparring line takes the full damage");
    }

    bool TestDamageStopsAtSparringLine()
    {
        bool passed = true;
        passed &= Expect(Skyfire::Sparring::CalculateDamage(100, 100, 85.0f, 10) == 10,
            "Damage that keeps the creature above its line is unchanged");
        passed &= Expect(Skyfire::Sparring::CalculateDamage(90, 100, 85.0f, 10) == 5,
            "Damage that crosses the line stops at the line");
        passed &= Expect(Skyfire::Sparring::CalculateDamage(85, 100, 85.0f, 10) == 0,
            "A creature at its line takes no damage");
        passed &= Expect(Skyfire::Sparring::CalculateDamage(80, 100, 85.0f, 10) == 0,
            "A creature below its line takes no damage");
        return passed;
    }

    bool TestDamageAboveHealthDoesNotWrap()
    {
        bool passed = true;
        passed &= Expect(Skyfire::Sparring::CalculateDamage(90, 100, 85.0f, 500) == 5,
            "Damage larger than the remaining health still stops at the line");
        passed &= Expect(Skyfire::Sparring::CalculateDamage(3, 3, 1.0f, 500) == 2,
            "A line that rounds to zero health never lets the hit kill");
        return passed;
    }

    bool TestFakeDamageAtOrBelowLine()
    {
        bool passed = true;
        passed &= Expect(!Skyfire::Sparring::ShouldFakeDamage(90.0f, 85.0f), "Above the line swings are real");
        passed &= Expect(Skyfire::Sparring::ShouldFakeDamage(85.0f, 85.0f), "At the line swings are fake");
        passed &= Expect(!Skyfire::Sparring::ShouldFakeDamage(10.0f, 0.0f), "Without a line swings are real");
        return passed;
    }
}

int main()
{
    bool passed = true;
    passed &= TestNoSparringKeepsDamage();
    passed &= TestDamageStopsAtSparringLine();
    passed &= TestDamageAboveHealthDoesNotWrap();
    passed &= TestFakeDamageAtOrBelowLine();
    return passed ? 0 : 1;
}
