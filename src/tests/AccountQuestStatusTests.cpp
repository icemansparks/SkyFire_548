/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/
#include "AccountQuestStatus.h"
#include <iostream>

int main()
{
    unsigned failures = 0;
    auto check = [&](bool result, char const* message)
    {
        if (!result) { ++failures; std::cerr << message << '\n'; }
    };

    AccountQuestStatus alt;
    check(!alt.IsRewarded(31308), "A quest no character was rewarded must stay open");
    check(alt.LoadRewarded(31308, true, false), "An account-level reward of another character must be recorded");
    check(alt.IsRewarded(31308), "A recorded reward must count for this character");
    check(!alt.LoadRewarded(26452, false, false) && !alt.IsRewarded(26452), "A quest without the account flag must stay per character");
    check(!alt.LoadRewarded(31693, true, true) && !alt.IsRewarded(31693), "A repeatable quest must not be locked for good");

    check(alt.LoadDaily(31693, true, 2000, 1000) && !alt.CanTakeDaily(31693), "Today's account daily must be locked");
    check(!alt.LoadDaily(31780, true, 999, 1000) && alt.CanTakeDaily(31780), "A daily done before the last reset must be open");
    check(!alt.LoadDaily(26452, false, 2000, 1000) && alt.CanTakeDaily(26452), "A daily without the account flag must stay open");
    check(alt.LoadWeekly(32863, true) && !alt.CanTakeWeekly(32863), "This week's account weekly must be locked");
    check(!alt.LoadWeekly(32610, false) && alt.CanTakeWeekly(32610), "A weekly without the account flag must stay open");

    alt.ResetDaily();
    check(alt.CanTakeDaily(31693), "The daily reset must reopen the daily");
    check(!alt.CanTakeWeekly(32863) && alt.IsRewarded(31308), "The daily reset must leave weeklies and rewards alone");
    alt.ResetWeekly();
    check(alt.CanTakeWeekly(32863) && alt.IsRewarded(31308), "The weekly reset must reopen only the weekly");
    return failures ? 1 : 0;
}
