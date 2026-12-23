-- The bosses of the Shado-Pan Monastery and the Siege of Niuzao Temple get heroic and challenge mode versions and drop the loot of the played mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, which marks each loot row with its mode.
-- They had one template for every mode, so heroic had the normal level, health, damage and loot list, and that list held the items of
-- both modes at 100 percent each. Now a boss drops one item of the mode's list, two for a last boss.
-- Equal chances in a list: the core never drops the same item twice, so a fixed chance per item leaves a gap in the second roll.
-- Heroic template = 1000000 + normal entry, challenge = 2000000 + normal entry: copies with the source's values for the mode.
-- Challenge mode bosses drop no equipment in the source.
-- Pa'valak, Jin'bak and Ner'onok keep their normal level and damage, which are the source's heroic ones: its normal melee
-- damage for them (427 to 870, times 9 or 10) is far below that of the other normal bosses. Ner'onok hits the same in both modes.
-- Master Snowdrift and Taran Zhu drop nothing themselves: their loot is in the chest of the mode.

DELETE FROM `creature_template` WHERE `entry` IN (1056541, 1056719, 1056747, 1056884, 1061485, 1061567, 1061634, 1062205, 2056541, 2056719, 2056747, 2056884, 2061485, 2061567, 2061634, 2062205);
DROP TEMPORARY TABLE IF EXISTS `tmp_mode_template`;
CREATE TEMPORARY TABLE `tmp_mode_template` AS SELECT * FROM `creature_template` WHERE `entry` IN (56541, 56719, 56747, 56884, 61485, 61567, 61634, 62205);
UPDATE `tmp_mode_template` SET `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0, `ScriptName` = '', `AIName` = '', `lootid` = 0, `pickpocketloot` = 0;

-- Heroic
UPDATE `tmp_mode_template` SET `entry` = 1056541, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 35, `mindmg` = 11839, `maxdmg` = 13339, `attackpower` = 45299, `dmg_multiplier` = 3 WHERE `entry` = 56541; -- Master Snowdrift
UPDATE `tmp_mode_template` SET `entry` = 1056719, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 35, `mindmg` = 11839, `maxdmg` = 13339, `attackpower` = 45299, `dmg_multiplier` = 3 WHERE `entry` = 56719; -- Sha of Violence
UPDATE `tmp_mode_template` SET `entry` = 1056747, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 28, `mindmg` = 11839, `maxdmg` = 15339, `attackpower` = 45299, `dmg_multiplier` = 3 WHERE `entry` = 56747; -- Gu Cloudstrike
UPDATE `tmp_mode_template` SET `entry` = 1056884, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 30, `mindmg` = 11839, `maxdmg` = 13339, `attackpower` = 45299, `dmg_multiplier` = 3 WHERE `entry` = 56884; -- Taran Zhu
UPDATE `tmp_mode_template` SET `entry` = 1061485, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 65, `mindmg` = 12684, `maxdmg` = 19052, `attackpower` = 55538, `dmg_multiplier` = 5 WHERE `entry` = 61485; -- General Pa'valak
UPDATE `tmp_mode_template` SET `entry` = 1061567, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 30, `mindmg` = 12684, `maxdmg` = 19052, `attackpower` = 55538, `dmg_multiplier` = 5 WHERE `entry` = 61567; -- Vizier Jin'bak
UPDATE `tmp_mode_template` SET `entry` = 1061634, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 30, `mindmg` = 29841, `maxdmg` = 40568, `attackpower` = 32493, `dmg_multiplier` = 2 WHERE `entry` = 61634; -- Commander Vo'jak
UPDATE `tmp_mode_template` SET `entry` = 1062205, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 30, `mindmg` = 11839, `maxdmg` = 13339, `attackpower` = 45299, `dmg_multiplier` = 3 WHERE `entry` = 62205; -- Wing Leader Ner'onok
INSERT INTO `creature_template` SELECT * FROM `tmp_mode_template`;

-- Challenge mode
UPDATE `tmp_mode_template` SET `entry` = 2056541, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 45, `mindmg` = 11839, `maxdmg` = 13339, `attackpower` = 45299, `dmg_multiplier` = 6 WHERE `entry` = 1056541; -- Master Snowdrift
UPDATE `tmp_mode_template` SET `entry` = 2056719, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 135, `mindmg` = 11839, `maxdmg` = 13339, `attackpower` = 45299, `dmg_multiplier` = 6 WHERE `entry` = 1056719; -- Sha of Violence
UPDATE `tmp_mode_template` SET `entry` = 2056747, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 40, `mindmg` = 11839, `maxdmg` = 15339, `attackpower` = 45299, `dmg_multiplier` = 6 WHERE `entry` = 1056747; -- Gu Cloudstrike
UPDATE `tmp_mode_template` SET `entry` = 2056884, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 45, `mindmg` = 11839, `maxdmg` = 13339, `attackpower` = 45299, `dmg_multiplier` = 6 WHERE `entry` = 1056884; -- Taran Zhu
UPDATE `tmp_mode_template` SET `entry` = 2061485, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 85, `mindmg` = 12684, `maxdmg` = 19052, `attackpower` = 55538, `dmg_multiplier` = 10 WHERE `entry` = 1061485; -- General Pa'valak
UPDATE `tmp_mode_template` SET `entry` = 2061567, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 45, `mindmg` = 12684, `maxdmg` = 19052, `attackpower` = 55538, `dmg_multiplier` = 10 WHERE `entry` = 1061567; -- Vizier Jin'bak
UPDATE `tmp_mode_template` SET `entry` = 2061634, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 45, `mindmg` = 29841, `maxdmg` = 40568, `attackpower` = 32493, `dmg_multiplier` = 4 WHERE `entry` = 1061634; -- Commander Vo'jak
UPDATE `tmp_mode_template` SET `entry` = 2062205, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 45, `mindmg` = 11839, `maxdmg` = 13339, `attackpower` = 45299, `dmg_multiplier` = 6 WHERE `entry` = 1062205; -- Wing Leader Ner'onok
INSERT INTO `creature_template` SELECT * FROM `tmp_mode_template`;
DROP TEMPORARY TABLE `tmp_mode_template`;

UPDATE `creature_template` SET `difficulty_entry_1` = 1000000 + `entry`, `difficulty_entry_2` = 2000000 + `entry` WHERE `entry` IN (56541, 56719, 56747, 56884, 61485, 61567, 61634, 62205);

-- The core reads auras from the addon row of the mode's own template
DELETE FROM `creature_template_addon` WHERE `entry` IN (1056541, 1056719, 1056747, 1056884, 1061485, 1061567, 1061634, 1062205, 2056541, 2056719, 2056747, 2056884, 2061485, 2061567, 2061634, 2062205);
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT a.`entry` + m.`base`, a.`path_id`, a.`mount`, a.`bytes1`, a.`bytes2`, a.`emote`, a.`auras`
FROM `creature_template_addon` a JOIN (SELECT 1000000 AS `base` UNION SELECT 2000000) m
WHERE a.`entry` IN (56541, 56719, 56747, 56884, 61485, 61567, 61634, 62205);


UPDATE `creature_template` SET `lootid` = 0 WHERE `entry` IN (56541, 56884); -- Master Snowdrift, Taran Zhu
DELETE FROM `creature_loot_template` WHERE `entry` IN (56541, 56884);

-- Taran Zhu's chests roll their list twice too
UPDATE `reference_loot_template` SET `ChanceOrQuestChance` = 0 WHERE `entry` IN (80936, 81107);

UPDATE `creature_template` SET `pickpocketloot` = 61485 WHERE `entry` = 1061485; -- General Pa'valak
UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (1056719, 1056747, 1061485, 1061567, 1061634, 1062205);

DELETE FROM `reference_loot_template` WHERE `entry` IN (100971, 81283);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(100971, 100965, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Ner'onok's Razor Katar
(100971, 100967, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Windblast Helm
(100971, 100968, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Galedodger Chestguard
(100971, 100969, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Anchoring Sabatons
(100971, 100970, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Spaulders of Immovable Stone
(100971, 100971, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Breezeswept Hood
(100971, 100972, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Whisperwind Spaulders
(100971, 100973, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Gustwalker Staff
(100971, 100974, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Belt of Totemic Binding
(100971, 100975, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok: Airbender Sandals
(81283, 81283, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok, heroic: Windblast Helm
(81283, 81284, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok, heroic: Anchoring Sabatons
(81283, 81285, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok, heroic: Galedodger Chestguard
(81283, 81286, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok, heroic: Ner'onok's Razor Katar
(81283, 81287, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok, heroic: Spaulders of Immovable Stone
(81283, 81288, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok, heroic: Gustwalker Staff
(81283, 81289, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok, heroic: Breezeswept Hood
(81283, 81290, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok, heroic: Belt of Totemic Binding
(81283, 81291, 0, 1, 1, 1, 1), -- Wing Leader Ner'onok, heroic: Whisperwind Spaulders
(81283, 81292, 0, 1, 1, 1, 1); -- Wing Leader Ner'onok, heroic: Airbender Sandals

DELETE FROM `creature_loot_template` WHERE `entry` IN (56719, 1056719, 56747, 1056747, 61485, 1061485, 61567, 1061567, 61634, 1061634, 62205, 1062205);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(56719, 80883, 0, 1, 1, 1, 1), -- Sha of Violence: Crescent of Ichor
(56719, 80913, 0, 1, 1, 1, 1), -- Sha of Violence: Gloves of Enraged Slaughter
(56719, 80915, 0, 1, 1, 1, 1), -- Sha of Violence: Spike-Soled Stompers
(1056719, 81089, 0, 1, 1, 1, 1), -- Sha of Violence, heroic: Crescent of Ichor
(1056719, 81102, 0, 1, 1, 1, 1), -- Sha of Violence, heroic: Gloves of Enraged Slaughter
(1056719, 81113, 0, 1, 1, 1, 1), -- Sha of Violence, heroic: Spike-Soled Stompers
(1056719, 81184, 0, 1, 1, 1, 1), -- Sha of Violence, heroic: Necklace of Disorientation
(1056719, 81185, 0, 1, 1, 1, 1), -- Sha of Violence, heroic: Bladed Smoke Bracers
(56747, 80908, 0, 1, 1, 1, 1), -- Gu Cloudstrike: Sparkbreath Girdle
(56747, 80909, 0, 1, 1, 1, 1), -- Gu Cloudstrike: Azure Serpent Chestguard
(56747, 80910, 0, 1, 1, 1, 1), -- Gu Cloudstrike: Leggings of the Charging Soul
(1056747, 81086, 0, 1, 1, 1, 1), -- Gu Cloudstrike, heroic: Sparkbreath Girdle
(1056747, 81092, 0, 1, 1, 1, 1), -- Gu Cloudstrike, heroic: Leggings of the Charging Soul
(1056747, 81110, 0, 1, 1, 1, 1), -- Gu Cloudstrike, heroic: Azure Serpent Chestguard
(1056747, 81179, 0, 1, 1, 1, 1), -- Gu Cloudstrike, heroic: Star Summoner Bracers
(1056747, 81180, 0, 1, 1, 1, 1), -- Gu Cloudstrike, heroic: Cloudstrike Pendant
(61485, 71715, 7, 1, 0, 1, 1), -- General Pa'valak: A Treatise on Strategy
(61485, 100960, 0, 1, 1, 1, 1), -- General Pa'valak: Tempestuous Longbow
(61485, 100961, 0, 1, 1, 1, 1), -- General Pa'valak: Aerial Bombardment Cloak
(61485, 100962, 0, 1, 1, 1, 1), -- General Pa'valak: Breezebinder Handwraps
(61485, 100963, 0, 1, 1, 1, 1), -- General Pa'valak: Vial of Ichorous Blood
(61485, 100964, 0, 1, 1, 1, 1), -- General Pa'valak: Siegeworn Bracers
(1061485, 71715, 7, 1, 0, 1, 1), -- General Pa'valak, heroic: A Treatise on Strategy
(1061485, 81264, 0, 1, 1, 1, 1), -- General Pa'valak, heroic: Vial of Ichorous Blood
(1061485, 81279, 0, 1, 1, 1, 1), -- General Pa'valak, heroic: Tempestuous Longbow
(1061485, 81280, 0, 1, 1, 1, 1), -- General Pa'valak, heroic: Siegeworn Bracers
(1061485, 81281, 0, 1, 1, 1, 1), -- General Pa'valak, heroic: Breezebinder Handwraps
(1061485, 81282, 0, 1, 1, 1, 1), -- General Pa'valak, heroic: Aerial Bombardment Cloak
(61567, 100950, 0, 1, 1, 1, 1), -- Vizier Jin'bak: Engraved Amber Pendant
(61567, 100951, 0, 1, 1, 1, 1), -- Vizier Jin'bak: Flashfrozen Resin Globule
(61567, 100952, 0, 1, 1, 1, 1), -- Vizier Jin'bak: Hood of Viridian Residue
(61567, 100953, 0, 1, 1, 1, 1), -- Vizier Jin'bak: Girdle of Soothing Detonation
(61567, 100954, 0, 1, 1, 1, 1), -- Vizier Jin'bak: Sap-Encrusted Legplates
(1061567, 81262, 0, 1, 1, 1, 1), -- Vizier Jin'bak, heroic: Hood of Viridian Residue
(1061567, 81263, 0, 1, 1, 1, 1), -- Vizier Jin'bak, heroic: Flashfrozen Resin Globule
(1061567, 81270, 0, 1, 1, 1, 1), -- Vizier Jin'bak, heroic: Sap-Encrusted Legplates
(1061567, 81271, 0, 1, 1, 1, 1), -- Vizier Jin'bak, heroic: Engraved Amber Pendant
(1061567, 81272, 0, 1, 1, 1, 1), -- Vizier Jin'bak, heroic: Girdle of Soothing Detonation
(61634, 100955, 0, 1, 1, 1, 1), -- Commander Vo'jak: Siege-Captain's Scimitar
(61634, 100956, 0, 1, 1, 1, 1), -- Commander Vo'jak: Bombardment Bracers
(61634, 100957, 0, 1, 1, 1, 1), -- Commander Vo'jak: Chestwrap of Arcing Flame
(61634, 100958, 0, 1, 1, 1, 1), -- Commander Vo'jak: Archer's Precision Grips
(61634, 100959, 0, 1, 1, 1, 1), -- Commander Vo'jak: Sightfinder Helm
(1061634, 81273, 0, 1, 1, 1, 1), -- Commander Vo'jak, heroic: Siege-Captain's Scimitar
(1061634, 81274, 0, 1, 1, 1, 1), -- Commander Vo'jak, heroic: Sightfinder Helm
(1061634, 81275, 0, 1, 1, 1, 1), -- Commander Vo'jak, heroic: Chestwrap of Arcing Flame
(1061634, 81276, 0, 1, 1, 1, 1), -- Commander Vo'jak, heroic: Bombardment Bracers
(1061634, 81277, 0, 1, 1, 1, 1), -- Commander Vo'jak, heroic: Archer's Precision Grips
(62205, 100971, 100, 1, 0, -100971, 2), -- Wing Leader Ner'onok: 2 rolls on list 100971
(1062205, 81283, 100, 1, 0, -81283, 2), -- Wing Leader Ner'onok, heroic: 2 rolls on list 81283
(1062205, 87547, 1.5, 1, 0, 1, 1); -- Wing Leader Ner'onok, heroic: Tolakesh, Horn of the Black Ox
