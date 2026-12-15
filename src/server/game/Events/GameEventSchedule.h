/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#ifndef SKYFIRE_GAME_EVENT_SCHEDULE_H
#define SKYFIRE_GAME_EVENT_SCHEDULE_H

#include "Define.h"

#include <ctime>
#include <vector>

namespace GameEventSchedule
{
    struct EventWindow
    {
        time_t Start;
        time_t End;
    };

    bool GetMonthlyFirstWeekdayWindow(time_t currentTime, int weekday, uint32 durationMinutes, EventWindow& window);
    bool IsMonthlyFirstWeekdayActive(time_t currentTime, int weekday, uint32 durationMinutes);
    uint32 GetSecondsUntilMonthlyFirstWeekdayTransition(time_t currentTime, int weekday, uint32 durationMinutes);

    // Preserve a configured local weekday/time across daylight-saving changes.
    bool GetWeeklyDateWindow(time_t currentTime, time_t firstStart, uint32 durationMinutes, EventWindow& window);
    bool IsWeeklyDateActive(time_t currentTime, time_t firstStart, uint32 durationMinutes);
    uint32 GetSecondsUntilWeeklyDateTransition(time_t currentTime, time_t firstStart, uint32 durationMinutes);

    // Seven local calendar days, starting the Sunday before November's fourth Thursday.
    bool GetPilgrimsBountyWindow(time_t currentTime, EventWindow& window);
    bool IsPilgrimsBountyActive(time_t currentTime);
    uint32 GetSecondsUntilPilgrimsBountyTransition(time_t currentTime);

    // Repeat the configured local month/day and time without 365-day leap-year drift.
    struct CalendarOverride
    {
        bool Active;
        time_t Until;
    };

    // A GM override expires at the next real calendar boundary, without moving it.
    bool GetAnnualOverride(time_t currentTime, time_t firstStart, uint32 durationMinutes, bool active, CalendarOverride& result);
    bool GetAnnualDateWindow(time_t currentTime, time_t firstStart, uint32 durationMinutes, EventWindow& window);
    bool IsAnnualDateActive(time_t currentTime, time_t firstStart, uint32 durationMinutes);
    uint32 GetSecondsUntilAnnualDateTransition(time_t currentTime, time_t firstStart, uint32 durationMinutes);

    enum class Rule
    {
        Interval,            // every occurenceMinutes after firstStart
        MonthlyFirstWeekday, // GetMonthlyFirstWeekdayWindow
        PilgrimsBounty,      // GetPilgrimsBountyWindow
        AnnualDate           // GetAnnualDateWindow
    };

    // Window starts in order, beginning with the window running at currentTime or else the next one.
    // At most maxCount; none before firstStart and none at or after end.
    std::vector<time_t> GetUpcomingStarts(Rule rule, time_t currentTime, time_t firstStart, time_t end,
        uint32 occurenceMinutes, uint32 durationMinutes, int weekday, uint32 maxCount);
}

#endif
