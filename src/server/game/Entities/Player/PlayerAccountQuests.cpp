/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"

bool Player::IsQuestRewardedOnlyOnAccount(uint32 questId) const
{
    return m_accountQuestStatus.IsRewarded(questId) && m_RewardedQuests.find(questId) == m_RewardedQuests.end();
}

void Player::_LoadAccountQuestStatus(PreparedQueryResult rewarded, PreparedQueryResult daily, PreparedQueryResult weekly)
{
    m_accountQuestStatus = AccountQuestStatus();

    if (rewarded)
    {
        do
        {
            uint32 questId = rewarded->Fetch()[0].GetUInt32();
            if (Quest const* quest = sObjectMgr->GetQuestTemplate(questId))
                m_accountQuestStatus.LoadRewarded(questId, quest->HasFlag2(QUEST_FLAGS2_ACCOUNT_LEVEL_QUEST), quest->IsRepeatable());
        } while (rewarded->NextRow());
    }

    // A quest still in the log that another character finished meanwhile could never be handed in.
    for (uint16 slot = 0; slot < MAX_QUEST_LOG_SIZE; ++slot)
    {
        uint32 questId = GetQuestSlotQuestId(slot);
        if (!questId || !IsQuestRewardedOnlyOnAccount(questId))
            continue;

        RemoveTimedQuest(questId);
        RemoveActiveQuest(questId);
        SetQuestSlot(slot, 0);
    }

    if (daily)
    {
        uint64 lastReset = uint64(GetLastDailyQuestReset());
        do
        {
            uint32 questId = daily->Fetch()[0].GetUInt32();
            if (Quest const* quest = sObjectMgr->GetQuestTemplate(questId))
                m_accountQuestStatus.LoadDaily(questId, quest->HasFlag2(QUEST_FLAGS2_ACCOUNT_LEVEL_QUEST), daily->Fetch()[1].GetUInt32(), lastReset);
        } while (daily->NextRow());
    }

    if (weekly)
    {
        do
        {
            uint32 questId = weekly->Fetch()[0].GetUInt32();
            if (Quest const* quest = sObjectMgr->GetQuestTemplate(questId))
                m_accountQuestStatus.LoadWeekly(questId, quest->HasFlag2(QUEST_FLAGS2_ACCOUNT_LEVEL_QUEST));
        } while (weekly->NextRow());
    }
}
