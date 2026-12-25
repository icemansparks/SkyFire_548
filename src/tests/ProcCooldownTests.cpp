/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "ProcCooldown.h"
#include <iostream>

namespace
{
    int failures = 0;

    void Check(bool ok, char const* what)
    {
        if (!ok)
        {
            std::cerr << what << "\n";
            ++failures;
        }
    }
}

int main()
{
    Check(ProcCooldown::GetLength(0, 12000) == 12000, "Without a table cooldown the client value counts");
    Check(ProcCooldown::GetLength(3, 1500) == 3000, "The table cooldown is in seconds and overrides the client value");
    Check(ProcCooldown::GetLength(0, 0) == 0, "An aura without a cooldown has none");

    ProcCooldown cooldown;
    Check(!cooldown.IsRunning(0) && !cooldown.IsRunning(5000), "A new aura can proc at once");

    cooldown.Start(1000, 12000);
    Check(cooldown.IsRunning(1000), "The cooldown runs from the proc itself");
    Check(cooldown.IsRunning(12999), "The cooldown runs until its last millisecond");
    Check(!cooldown.IsRunning(13000), "The aura can proc again when the cooldown is over");

    cooldown.Start(1000, 12000);
    cooldown.Reset();
    Check(!cooldown.IsRunning(1001), "A proc that did not happen leaves no cooldown");

    cooldown.Start(0xFFFFFF00u, 1000);
    Check(cooldown.IsRunning(100), "The cooldown runs on when the millisecond counter wraps");
    Check(!cooldown.IsRunning(1000), "The cooldown ends after the millisecond counter wraps");

    return failures ? 1 : 0;
}
