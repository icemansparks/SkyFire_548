/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/
#ifndef SKYFIRE_ACCOUNT_QUEST_STATUS_H
#define SKYFIRE_ACCOUNT_QUEST_STATUS_H

#include "DailyQuestStatus.h"
#include <cstdint>
#include <set>

// Account-level quests (QUEST_FLAGS2_ACCOUNT_LEVEL_QUEST) the other characters of the account were rewarded.
// Kept apart from the character's own quests, so saving the character never writes them as its own.
class AccountQuestStatus
{
public:
    // A repeatable quest is limited by its daily or weekly lockout, not by an earlier reward.
    bool LoadRewarded(std::uint32_t quest, bool accountLevel, bool repeatable)
    {
        return quest && accountLevel && !repeatable && _rewarded.insert(quest).second;
    }
    bool LoadDaily(std::uint32_t quest, bool accountLevel, std::uint64_t completedAt, std::uint64_t lastReset)
    {
        return accountLevel && _daily.Load(quest, completedAt, lastReset);
    }
    bool LoadWeekly(std::uint32_t quest, bool accountLevel)
    {
        return quest && accountLevel && _weekly.insert(quest).second;
    }

    bool IsRewarded(std::uint32_t quest) const { return _rewarded.count(quest) != 0; }
    bool CanTakeDaily(std::uint32_t quest) const { return _daily.CanTake(quest); }
    bool CanTakeWeekly(std::uint32_t quest) const { return _weekly.count(quest) == 0; }

    void ResetDaily() { _daily.Reset(); }
    void ResetWeekly() { _weekly.clear(); }

private:
    std::set<std::uint32_t> _rewarded;
    DailyQuestStatus _daily;
    std::set<std::uint32_t> _weekly;
};
#endif
