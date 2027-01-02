/*
 * This file is part of Project SkyFire https://www.projectskyfire.org.
 * See LICENSE.md file for Copyright information
 */
#ifndef SKYFIRE_MODIFIER_TREE_RULES_H
#define SKYFIRE_MODIFIER_TREE_RULES_H

#include "DBCEnums.h"

// ModifierTree.dbc: a group row (conditionType 0) combines its children, any other row is one condition.
namespace ModifierTreeRules
{
    enum Result
    {
        RESULT_NOT_MET,
        RESULT_MET,
        RESULT_UNKNOWN      // the core cannot judge the condition; "not" keeps it unknown
    };

    // conditionMet(row, judged) judges one plain condition, children(id) returns the rows below a group
    // (null for none), lookup(id) the row a MODIFIER_TREE condition refers to. The 18414 file has no reference loops.
    template<class Row, class ConditionMet, class Children, class Lookup>
    Result Evaluate(Row const* row, ConditionMet const& conditionMet, Children const& children, Lookup const& lookup)
    {
        if (row->conditionType)
        {
            Result result = RESULT_UNKNOWN;
            if (row->conditionType == ACHIEVEMENT_CRITERIA_ADDITIONAL_CONDITION_MODIFIER_TREE)
            {
                if (Row const* target = lookup(row->conditionValue[0]))
                    result = Evaluate(target, conditionMet, children, lookup);
            }
            else
            {
                bool judged = true;
                bool const met = conditionMet(row, judged);
                if (judged)
                    result = met ? RESULT_MET : RESULT_NOT_MET;
            }

            if (row->op != MODIFIER_TREE_OPERATOR_NOT || result == RESULT_UNKNOWN)
                return result;
            return result == RESULT_MET ? RESULT_NOT_MET : RESULT_MET;
        }

        auto const* list = children(row->ID);
        if (!list)
            return RESULT_MET;

        bool const any = row->op == MODIFIER_TREE_OPERATOR_ANY;
        unsigned int met = 0;
        unsigned int unknown = 0;
        for (Row const* child : *list)
        {
            Result const result = Evaluate(child, conditionMet, children, lookup);
            if (result == RESULT_MET)
                ++met;
            else if (result == RESULT_UNKNOWN)
                ++unknown;
            else if (!any)
                return RESULT_NOT_MET;

            if (any && met >= row->amount)
                return RESULT_MET;
        }

        if (any && met + unknown < row->amount)
            return RESULT_NOT_MET;
        return unknown ? RESULT_UNKNOWN : RESULT_MET;
    }
}

#endif
