/*
 * This file is part of Project SkyFire https://www.projectskyfire.org.
 * See LICENSE.md file for Copyright information
 */
#include "ModifierTreeRules.h"
#include <map>
#include <vector>

using namespace ModifierTreeRules;

struct Row
{
    unsigned int ID;
    unsigned int conditionType;
    unsigned int conditionValue[2];
    unsigned int op;
    unsigned int amount;
    unsigned int parent;
};

static unsigned int const GROUP = 0;
static unsigned int const REFERENCE = ACHIEVEMENT_CRITERIA_ADDITIONAL_CONDITION_MODIFIER_TREE;
static unsigned int const DIFFICULTY = ACHIEVEMENT_CRITERIA_ADDITIONAL_CONDITION_MAP_DIFFICULTY_ID;
static unsigned int const GUILD_GROUP = ACHIEVEMENT_CRITERIA_ADDITIONAL_CONDITION_REQUIRES_GUILD_GROUP;
static unsigned int const UNREAD = 2;

static unsigned int const IS = MODIFIER_TREE_OPERATOR_SINGLE;
static unsigned int const NOT = MODIFIER_TREE_OPERATOR_NOT;
static unsigned int const ALL = MODIFIER_TREE_OPERATOR_ALL;
static unsigned int const ANY = MODIFIER_TREE_OPERATOR_ANY;

// Judges the tree `root` in a guild group on `difficulty`.
static Result Judge(std::vector<Row> const& rows, unsigned int root, unsigned int difficulty)
{
    std::map<unsigned int, Row const*> byId;
    std::map<unsigned int, std::vector<Row const*>> byParent;
    for (Row const& row : rows)
    {
        byId[row.ID] = &row;
        if (row.parent)
            byParent[row.parent].push_back(&row);
    }

    return Evaluate(byId[root],
        [&](Row const* row, bool& judged)
        {
            if (row->conditionType == UNREAD)
                judged = false;
            return row->conditionType == GUILD_GROUP || row->conditionValue[0] == difficulty;
        },
        [&](unsigned int id)
        {
            auto const itr = byParent.find(id);
            return itr != byParent.end() ? &itr->second : nullptr;
        },
        [&](unsigned int id)
        {
            auto const itr = byId.find(id);
            return itr != byId.end() ? itr->second : nullptr;
        });
}

int main()
{
    // "Heroic: Sha of Fear Guild Run": a reference to the heroic list and a guild group
    std::vector<Row> const guildRun = {
        { 4048, GROUP, { 0, 0 }, ANY, 1, 0 },
        { 4049, DIFFICULTY, { 5, 0 }, IS, 1, 4048 },
        { 4050, DIFFICULTY, { 6, 0 }, IS, 1, 4048 },
        { 4051, GROUP, { 0, 0 }, ALL, 1, 0 },
        { 4052, REFERENCE, { 4048, 0 }, IS, 1, 4051 },
        { 4053, GUILD_GROUP, { 0, 0 }, IS, 1, 4051 },
    };
    if (Judge(guildRun, 4051, 3) != RESULT_NOT_MET) return 1;
    if (Judge(guildRun, 4051, 5) != RESULT_MET) return 2;
    if (Judge(guildRun, 4051, 6) != RESULT_MET) return 3;

    // "Straight Six": "not in raid finder" in a group of its own, next to a condition the core cannot judge
    std::vector<Row> const nested = {
        { 1, GROUP, { 0, 0 }, ALL, 1, 0 },
        { 2, GROUP, { 0, 0 }, ALL, 1, 1 },
        { 3, DIFFICULTY, { 7, 0 }, NOT, 1, 2 },
        { 4, UNREAD, { 0, 0 }, IS, 1, 1 },
    };
    if (Judge(nested, 1, 7) != RESULT_NOT_MET) return 4;
    if (Judge(nested, 1, 3) != RESULT_UNKNOWN) return 5;

    // "not" on a reference turns the whole group, and leaves an unknown result or a missing row unknown
    std::vector<Row> const notReference = {
        { 1, GROUP, { 0, 0 }, ANY, 1, 0 },
        { 2, DIFFICULTY, { 5, 0 }, IS, 1, 1 },
        { 3, REFERENCE, { 1, 0 }, NOT, 1, 0 },
        { 4, UNREAD, { 0, 0 }, NOT, 1, 0 },
        { 5, REFERENCE, { 99, 0 }, NOT, 1, 0 },
    };
    if (Judge(notReference, 3, 5) != RESULT_NOT_MET) return 6;
    if (Judge(notReference, 3, 3) != RESULT_MET) return 7;
    if (Judge(notReference, 4, 3) != RESULT_UNKNOWN) return 8;
    if (Judge(notReference, 5, 3) != RESULT_UNKNOWN) return 9;

    // "Weighed Down": an "any" group that needs two of its children
    std::vector<Row> const two = {
        { 1, GROUP, { 0, 0 }, ANY, 2, 0 },
        { 2, GUILD_GROUP, { 0, 0 }, IS, 1, 1 },
        { 3, DIFFICULTY, { 5, 0 }, IS, 1, 1 },
    };
    if (Judge(two, 1, 5) != RESULT_MET) return 10;
    if (Judge(two, 1, 3) != RESULT_NOT_MET) return 11;

    // a condition the core cannot judge may be the one an "any" group still needs
    std::vector<Row> const anyUnread = {
        { 1, GROUP, { 0, 0 }, ANY, 1, 0 },
        { 2, DIFFICULTY, { 5, 0 }, IS, 1, 1 },
        { 3, UNREAD, { 0, 0 }, IS, 1, 1 },
        { 4, GROUP, { 0, 0 }, ANY, 2, 0 },
        { 5, DIFFICULTY, { 5, 0 }, IS, 1, 4 },
        { 6, UNREAD, { 0, 0 }, IS, 1, 4 },
    };
    if (Judge(anyUnread, 1, 3) != RESULT_UNKNOWN) return 13;
    if (Judge(anyUnread, 1, 5) != RESULT_MET) return 14;
    if (Judge(anyUnread, 4, 3) != RESULT_NOT_MET) return 15;

    // a group without rows asks for nothing
    std::vector<Row> const empty = { { 1, GROUP, { 0, 0 }, ALL, 1, 0 } };
    if (Judge(empty, 1, 3) != RESULT_MET) return 12;
    return 0;
}
