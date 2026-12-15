-- Test Your Strength (29433, Darkmoon Faire): repeatable with a monthly reset, like the Faire's
-- profession quests 29506-29520 (SpecialFlags 17). With SpecialFlags 0 it could be done only once.
UPDATE `quest_template` SET `SpecialFlags` = `SpecialFlags` | 17 WHERE `Id` = 29433;
