-- Quest objectives that differ from the 5.4.8 world DB (alexkulya) and that no spawn or script can credit.
-- Source: 5.4.8 quest_objective rows for these quests; ids, indexes and descriptions of the kept rows are unchanged.
-- The Spirits of Golakka Hot Springs (24706): 5.4.8 counts kills of Steaming Fury (38254), not the
-- Maximillian Prayer Credit (38253) that nothing grants.
UPDATE `quest_objective` SET `objectId` = 38254 WHERE `id` = 266337 AND `questId` = 24706;
-- Touching Ground (31766): 5.4.8 asks to use the Rappelling Rope (gameobject 215689), not to kill General Nazgrim.
UPDATE `quest_objective` SET `type` = 2, `objectId` = 215689 WHERE `id` = 269231 AND `questId` = 31766;
-- A Kind of Magic - DEPRECATED (32196): 5.4.8 has no objectives for the retired quest.
DELETE FROM `quest_objective` WHERE `questId` = 32196 AND `id` IN (269534,269535,269545);
-- To the Skies! (32277, 32652), The Secret Ingredient Is... (33027), Noodle Time (33146) and Noodle Time: Bonus (33358):
-- 5.4.8 has no "queue for the scenario" step; the core grants no queue kill credit (70112, 73365, 73416).
DELETE FROM `quest_objective` WHERE `id` IN (270170,270214,270949,270961,271162);
