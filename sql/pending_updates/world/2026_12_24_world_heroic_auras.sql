-- 50 kinds of creatures in the Wrath and Cataclysm dungeons and raids (and the Ethereal Beacon and Broken Sentinel in Outland)
-- had no auras on their heroic or 25-man template: the core reads `creature_template_addon` by the template of the mode, and those had no row.
-- They get the row of the normal template. A spawn with its own `creature_addon` row keeps that one in every mode, so nothing changes
-- for the spawns of 24078, 24849, 36494, 43778, 47626, 47739, 48338, 48351 and 48417, and for part of those of 23961 and 24071.
-- Sources: the alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, which has one row or script per creature for all modes;
-- the TrinityCore 3.3.5 world DB (TDB 335.26091) and the AzerothCore world DB for the Wrath creatures.
-- Left out, as these auras belong to a moment of the fight: Stormforged Lieutenant 30973 (52097, Bjarngrim's charge on units
-- near him), Corborus 49642 (81237, his charge), Lord Godfrey 49712 (93597, his script casts it with Pistol Barrage).
DELETE FROM `creature_template_addon` WHERE `entry` IN (
    20254, 25546, 29229, 29575, 30097, 30389, 30522, 30747, 30928, 30964, 30966, 30967, 30980, 30981, 30982, 30998,
    30999, 31000, 31457, 31660, 31661, 31676, 31678, 37564, 37613, 38133, 48350, 48676, 48745, 48746, 48792, 48820,
    48821, 48941, 48943, 48944, 48973, 49126, 49286, 49292, 49294, 49299, 49303, 49306, 49624, 49661, 49669, 54165,
    56370, 56373);
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `mode`.`entry`, `addon`.`path_id`, `addon`.`mount`, `addon`.`bytes1`, `addon`.`bytes2`, `addon`.`emote`, `addon`.`auras`
FROM `creature_template_addon` AS `addon`
JOIN `creature_template` AS `normal` ON `normal`.`entry` = `addon`.`entry`
JOIN `creature_template` AS `mode` ON `mode`.`entry` = `normal`.`difficulty_entry_1`
WHERE `mode`.`entry` IN (
    20254, 25546, 29229, 29575, 30097, 30389, 30522, 30747, 30928, 30964, 30966, 30967, 30980, 30981, 30982, 30998,
    30999, 31000, 31457, 31660, 31661, 31676, 31678, 37564, 37613, 38133, 48350, 48676, 48745, 48746, 48792, 48820,
    48821, 48941, 48943, 48944, 48973, 49126, 49286, 49292, 49294, 49299, 49303, 49306, 49624, 49661, 49669, 54165,
    56370, 56373);

-- These have another aura than the normal template: the heroic version of the spell, or the auras the sources give in both modes.
UPDATE `creature_template_addon` SET `auras` = '53703' WHERE `entry` = 29229; -- Poisonous Skitterer: Poisoned Fangs, TDB 335
UPDATE `creature_template_addon` SET `auras` = '56623' WHERE `entry` = 30389; -- Crypt Reaver: Virulent Poison, TDB 335
UPDATE `creature_template_addon` SET `auras` = '59143' WHERE `entry` = 30967; -- Hardened Steel Reaver: Dull Weapons, AzerothCore
UPDATE `creature_template_addon` SET `auras` = '59140' WHERE `entry` = 30964; -- Blistering Steamrager: Scald, AzerothCore
UPDATE `creature_template_addon` SET `auras` = '16245 52898' WHERE `entry` = 30980; -- Titanium Siegebreaker: the statue's pose as in normal, Spell Damping from AzerothCore
UPDATE `creature_template_addon` SET `auras` = '16245 52881' WHERE `entry` = 30982; -- Titanium Thunderer: the statue's pose as in normal, Counterattack from AzerothCore
UPDATE `creature_template_addon` SET `auras` = '58944' WHERE `entry` = 30998; -- Onyx Blaze Mistress: Devotion Aura, AzerothCore
UPDATE `creature_template_addon` SET `auras` = '58944' WHERE `entry` = 30999; -- Onyx Brood General: Devotion Aura, AzerothCore
UPDATE `creature_template_addon` SET `auras` = '58944' WHERE `entry` = 31000; -- Onyx Flight Captain: Devotion Aura, AzerothCore
UPDATE `creature_template_addon` SET `auras` = '77458' WHERE `entry` = 49303; -- Void Lord: Darkness State, alexkulya; his script casts Void Infusion 77470 when the fight starts
