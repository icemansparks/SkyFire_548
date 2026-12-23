-- Creatures of five Mists dungeons (Temple of the Jade Serpent, Stormstout Brewery, Gate of the Setting Sun, Mogu'shan Palace,
-- Scarlet Halls) had no auras in heroic and challenge mode: the core reads `creature_template_addon` by the template of the
-- mode, and those templates had no row. They get the row of the normal template.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, which has one row per creature for all modes.
DELETE FROM `creature_template_addon` WHERE `entry` BETWEEN 900001 AND 900208;
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `mode`.`entry`, `addon`.`path_id`, `addon`.`mount`, `addon`.`bytes1`, `addon`.`bytes2`, `addon`.`emote`, `addon`.`auras`
FROM `creature_template_addon` AS `addon`
JOIN `creature_template` AS `normal` ON `normal`.`entry` = `addon`.`entry`
JOIN `creature_template` AS `mode` ON `mode`.`entry` IN (`normal`.`difficulty_entry_1`, `normal`.`difficulty_entry_2`)
WHERE `mode`.`entry` BETWEEN 900001 AND 900208;
