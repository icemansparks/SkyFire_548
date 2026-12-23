-- The bosses of the Temple of the Jade Serpent, Stormstout Brewery, Gate of the Setting Sun and Mogu'shan Palace get heroic and
-- challenge mode versions and drop the loot of the played mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, which marks each loot row with its mode.
-- They had one template for every mode, so heroic had the normal level, health, damage and loot list, and that list held the items of
-- both modes at 100 percent each. Now a boss drops one item of the mode's list, two for a last boss.
-- Equal chances in a list: the core never drops the same item twice, so a fixed chance per item leaves a gap in the second roll.
-- Heroic template = 1000000 + normal entry, challenge = 2000000 + normal entry: copies with the source's values for the mode.
-- Challenge mode bosses drop no equipment in the source.
-- The chests of the Trial of the King (Legacy of the Clan Leaders) get the list of their mode too.

UPDATE `creature_template` SET `mindmg` = 435, `maxdmg` = 522, `attackpower` = 44, `dmg_multiplier` = 1 WHERE `entry` = 58826; -- Zao Sunseeker had no melee damage

DELETE FROM `creature_template` WHERE `entry` IN (1056439, 1056448, 1056732, 1058826, 1056637, 1056717, 1056589, 1056636, 1056877, 1056906, 1061398, 2056439, 2056448, 2056732, 2058826, 2056637, 2056717, 2056589, 2056636, 2056877, 2056906, 2061398);
DROP TEMPORARY TABLE IF EXISTS `tmp_mode_template`;
CREATE TEMPORARY TABLE `tmp_mode_template` AS SELECT * FROM `creature_template` WHERE `entry` IN (56439, 56448, 56732, 58826, 56637, 56717, 56589, 56636, 56877, 56906, 61398);
UPDATE `tmp_mode_template` SET `exp` = 4, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0, `ScriptName` = '', `AIName` = '', `lootid` = 0, `pickpocketloot` = 0;

-- Heroic. The source has no heroic melee values for Zao: the normal ones with the heroic multiplier.
-- Striker Ga'dok: maxdmg and attackpower as for the other three bosses of the Gate; the source has 12467 and 11118.
UPDATE `tmp_mode_template` SET `entry` = 1056439, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 30, `mindmg` = 7326, `maxdmg` = 9786, `attackpower` = 55538, `dmg_multiplier` = 4 WHERE `entry` = 56439; -- Sha of Doubt
UPDATE `tmp_mode_template` SET `entry` = 1056448, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 17.5, `mindmg` = 6939, `maxdmg` = 9786, `attackpower` = 55538, `dmg_multiplier` = 4 WHERE `entry` = 56448; -- Wise Mari
UPDATE `tmp_mode_template` SET `entry` = 1056732, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 25, `mindmg` = 29841, `maxdmg` = 40568, `attackpower` = 32493, `dmg_multiplier` = 2 WHERE `entry` = 56732; -- Liu Flameheart
UPDATE `tmp_mode_template` SET `entry` = 1058826, `minlevel` = 91, `maxlevel` = 91, `Health_mod` = 15.48, `mindmg` = 435, `maxdmg` = 522, `attackpower` = 44, `dmg_multiplier` = 3 WHERE `entry` = 58826; -- Zao Sunseeker
UPDATE `tmp_mode_template` SET `entry` = 1056637, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 40, `mindmg` = 43957, `maxdmg` = 55941, `attackpower` = 33400, `dmg_multiplier` = 2 WHERE `entry` = 56637; -- Ook-Ook
UPDATE `tmp_mode_template` SET `entry` = 1056717, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 30, `mindmg` = 43957, `maxdmg` = 55941, `attackpower` = 33400, `dmg_multiplier` = 2 WHERE `entry` = 56717; -- Hoptallus
UPDATE `tmp_mode_template` SET `entry` = 1056589, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 30, `mindmg` = 5750, `maxdmg` = 11118, `attackpower` = 55538, `dmg_multiplier` = 4 WHERE `entry` = 56589; -- Striker Ga'dok
UPDATE `tmp_mode_template` SET `entry` = 1056636, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 30, `mindmg` = 5750, `maxdmg` = 11118, `attackpower` = 55538, `dmg_multiplier` = 4 WHERE `entry` = 56636; -- Commander Ri'mok
UPDATE `tmp_mode_template` SET `entry` = 1056877, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 50, `mindmg` = 5750, `maxdmg` = 11118, `attackpower` = 55538, `dmg_multiplier` = 4 WHERE `entry` = 56877; -- Raigonn
UPDATE `tmp_mode_template` SET `entry` = 1056906, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 20, `mindmg` = 5750, `maxdmg` = 11118, `attackpower` = 55538, `dmg_multiplier` = 4 WHERE `entry` = 56906; -- Saboteur Kip'tilak
UPDATE `tmp_mode_template` SET `entry` = 1061398, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 35, `mindmg` = 9352, `maxdmg` = 12526, `attackpower` = 38286, `dmg_multiplier` = 5 WHERE `entry` = 61398; -- Xin the Weaponmaster
INSERT INTO `creature_template` SELECT * FROM `tmp_mode_template`;

-- Challenge mode
UPDATE `tmp_mode_template` SET `entry` = 2056439, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 45, `mindmg` = 7326, `maxdmg` = 9786, `attackpower` = 55538, `dmg_multiplier` = 8 WHERE `entry` = 1056439; -- Sha of Doubt
UPDATE `tmp_mode_template` SET `entry` = 2056448, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 24, `mindmg` = 6939, `maxdmg` = 9786, `attackpower` = 55538, `dmg_multiplier` = 8 WHERE `entry` = 1056448; -- Wise Mari
UPDATE `tmp_mode_template` SET `entry` = 2056732, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 40, `mindmg` = 29841, `maxdmg` = 40568, `attackpower` = 32493, `dmg_multiplier` = 4 WHERE `entry` = 1056732; -- Liu Flameheart
UPDATE `tmp_mode_template` SET `entry` = 2058826, `minlevel` = 92, `maxlevel` = 92, `Health_mod` = 21, `mindmg` = 435, `maxdmg` = 522, `attackpower` = 44, `dmg_multiplier` = 6 WHERE `entry` = 1058826; -- Zao Sunseeker
UPDATE `tmp_mode_template` SET `entry` = 2056637, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 60, `mindmg` = 43957, `maxdmg` = 55941, `attackpower` = 33400, `dmg_multiplier` = 4 WHERE `entry` = 1056637; -- Ook-Ook
UPDATE `tmp_mode_template` SET `entry` = 2056717, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 45, `mindmg` = 43957, `maxdmg` = 55941, `attackpower` = 33400, `dmg_multiplier` = 4 WHERE `entry` = 1056717; -- Hoptallus
UPDATE `tmp_mode_template` SET `entry` = 2056589, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 45, `mindmg` = 5750, `maxdmg` = 11118, `attackpower` = 55538, `dmg_multiplier` = 8 WHERE `entry` = 1056589; -- Striker Ga'dok
UPDATE `tmp_mode_template` SET `entry` = 2056636, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 45, `mindmg` = 5750, `maxdmg` = 11118, `attackpower` = 55538, `dmg_multiplier` = 8 WHERE `entry` = 1056636; -- Commander Ri'mok
UPDATE `tmp_mode_template` SET `entry` = 2056877, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 75, `mindmg` = 5750, `maxdmg` = 11118, `attackpower` = 55538, `dmg_multiplier` = 8 WHERE `entry` = 1056877; -- Raigonn
UPDATE `tmp_mode_template` SET `entry` = 2056906, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 35, `mindmg` = 5750, `maxdmg` = 11118, `attackpower` = 55538, `dmg_multiplier` = 8 WHERE `entry` = 1056906; -- Saboteur Kip'tilak
UPDATE `tmp_mode_template` SET `entry` = 2061398, `minlevel` = 93, `maxlevel` = 93, `Health_mod` = 50, `mindmg` = 9352, `maxdmg` = 12526, `attackpower` = 38286, `dmg_multiplier` = 10 WHERE `entry` = 1061398; -- Xin the Weaponmaster
INSERT INTO `creature_template` SELECT * FROM `tmp_mode_template`;
DROP TEMPORARY TABLE `tmp_mode_template`;

UPDATE `creature_template` SET `difficulty_entry_1` = 1000000 + `entry`, `difficulty_entry_2` = 2000000 + `entry` WHERE `entry` IN (56439, 56448, 56732, 58826, 56637, 56717, 56589, 56636, 56877, 56906, 61398);

-- The core reads auras from the addon row of the mode's own template
DELETE FROM `creature_template_addon` WHERE `entry` IN (1056439, 1056448, 1056732, 1058826, 1056637, 1056717, 1056589, 1056636, 1056877, 1056906, 1061398, 2056439, 2056448, 2056732, 2058826, 2056637, 2056717, 2056589, 2056636, 2056877, 2056906, 2061398);
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT a.`entry` + m.`base`, a.`path_id`, a.`mount`, a.`bytes1`, a.`bytes2`, a.`emote`, a.`auras`
FROM `creature_template_addon` a JOIN (SELECT 1000000 AS `base` UNION SELECT 2000000) m
WHERE a.`entry` IN (56439, 56448, 56732, 58826, 56637, 56717, 56589, 56636, 56877, 56906, 61398);

UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (1056439, 1056448, 1056732, 1058826, 1056637, 1056717, 1056589, 1056636, 1056877, 1056906, 1061398);

DELETE FROM `reference_loot_template` WHERE `entry` IN (80870, 81130, 80863, 80928, 81094, 85191, 81254);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(80870, 80868, 0, 1, 1, 1, 1), -- Sha of Doubt: Doubtridden Shoulderguards
(80870, 80869, 0, 1, 1, 1, 1), -- Sha of Doubt: Hopecrusher Gauntlets
(80870, 80870, 0, 1, 1, 1, 1), -- Sha of Doubt: Chestguard of Despair
(80870, 80871, 0, 1, 1, 1, 1), -- Sha of Doubt: Neverdare Shoulders
(80870, 80873, 0, 1, 1, 1, 1), -- Sha of Doubt: Dubious Handaxe
(80870, 80874, 0, 1, 1, 1, 1), -- Sha of Doubt: Staff of Trembling Will
(81130, 81063, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Dubious Handaxe
(81130, 81069, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Neverdare Shoulders
(81130, 81071, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Doubtridden Shoulderguards
(81130, 81074, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Hopecrusher Gauntlets
(81130, 81079, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Staff of Trembling Will
(81130, 81082, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Chestguard of Despair
(81130, 81129, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Cloak of Failing Will
(81130, 81130, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Binding of Broken Dreams
(81130, 81131, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Mindbreaker Pendant
(81130, 81132, 0, 1, 1, 1, 1), -- Sha of Doubt, heroic: Paralyzing Gloves
(80863, 80863, 0, 1, 1, 1, 1), -- Zao Sunseeker: Stonestep Boots
(80863, 80864, 0, 1, 1, 1, 1), -- Zao Sunseeker: Girdle of Endemic Anger
(80863, 80865, 0, 1, 1, 1, 1), -- Zao Sunseeker: Sunheart Waistband
(80928, 80927, 0, 1, 1, 1, 1), -- Raigonn: Hive Protector's Gauntlets
(80928, 80928, 0, 1, 1, 1, 1), -- Raigonn: Treads of Fixation
(80928, 80929, 0, 1, 1, 1, 1), -- Raigonn: Wall-Breaker Legguards
(80928, 80930, 0, 1, 1, 1, 1), -- Raigonn: Swarmbringer Chestguard
(80928, 80931, 0, 1, 1, 1, 1), -- Raigonn: Shield of the Protectorate
(80928, 80932, 0, 1, 1, 1, 1), -- Raigonn: Carapace Breaker
(81094, 81091, 0, 1, 1, 1, 1), -- Raigonn, heroic: Wall-Breaker Legguards
(81094, 81094, 0, 1, 1, 1, 1), -- Raigonn, heroic: Carapace Breaker
(81094, 81097, 0, 1, 1, 1, 1), -- Raigonn, heroic: Shield of the Protectorate
(81094, 81100, 0, 1, 1, 1, 1), -- Raigonn, heroic: Hive Protector's Gauntlets
(81094, 81109, 0, 1, 1, 1, 1), -- Raigonn, heroic: Swarmbringer Chestguard
(81094, 81112, 0, 1, 1, 1, 1), -- Raigonn, heroic: Treads of Fixation
(81094, 81233, 0, 1, 1, 1, 1), -- Raigonn, heroic: Impervious Carapace
(81094, 81234, 0, 1, 1, 1, 1), -- Raigonn, heroic: Drape of the Screeching Swarm
(81094, 81235, 0, 1, 1, 1, 1), -- Raigonn, heroic: Shoulders of Engulfing Winds
(81094, 81236, 0, 1, 1, 1, 1), -- Raigonn, heroic: Frenzyswarm Bracers
(85191, 85185, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Ghostheart
(85191, 85186, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Axebreaker Gauntlets
(85191, 85187, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Boots of Plummeting Death
(85191, 85188, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Blade Trap Signet
(85191, 85189, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Groundshaker Bracers
(85191, 85190, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Firescribe Dagger
(85191, 85191, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Mindcapture Pendant
(85191, 85192, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Soulbinder Treads
(85191, 85193, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Mind's Eye Breastplate
(85191, 85194, 0, 1, 1, 1, 1), -- Xin the Weaponmaster: Regal Silk Shoulderpads
(81254, 81247, 0, 1, 1, 1, 1), -- Xin the Weaponmaster, heroic: Ghostheart
(81254, 81248, 0, 1, 1, 1, 1), -- Xin the Weaponmaster, heroic: Axebreaker Gauntlets
(81254, 81249, 0, 1, 1, 1, 1), -- Xin the Weaponmaster, heroic: Boots of Plummeting Death
(81254, 81251, 0, 1, 1, 1, 1), -- Xin the Weaponmaster, heroic: Blade Trap Signet
(81254, 81252, 0, 1, 1, 1, 1), -- Xin the Weaponmaster, heroic: Groundshaker Bracers
(81254, 81253, 0, 1, 1, 1, 1), -- Xin the Weaponmaster, heroic: Firescribe Dagger
(81254, 81254, 0, 1, 1, 1, 1), -- Xin the Weaponmaster, heroic: Mindcapture Pendant
(81254, 81255, 0, 1, 1, 1, 1), -- Xin the Weaponmaster, heroic: Soulbinder Treads
(81254, 81256, 0, 1, 1, 1, 1), -- Xin the Weaponmaster, heroic: Mind's Eye Breastplate
(81254, 81257, 0, 1, 1, 1, 1); -- Xin the Weaponmaster, heroic: Regal Silk Shoulderpads

DELETE FROM `creature_loot_template` WHERE `entry` IN (56439, 1056439, 56448, 1056448, 56732, 1056732, 58826, 1058826, 56637, 1056637, 56717, 1056717, 56589, 1056589, 56636, 1056636, 56877, 1056877, 56906, 1056906, 61398, 1061398);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(56439, 71635, 11, 1, 0, 1, 1), -- Sha of Doubt: Imbued Crystal
(56439, 71715, 7, 1, 0, 1, 1), -- Sha of Doubt: A Treatise on Strategy
(56439, 80870, 100, 1, 0, -80870, 2), -- Sha of Doubt: 2 rolls on list 80870
(1056439, 81130, 100, 1, 0, -81130, 2), -- Sha of Doubt, heroic: 2 rolls on list 81130
(1056439, 87544, 1.5, 1, 0, 1, 1), -- Sha of Doubt, heroic: Je'lyu, Spirit of the Serpent
(56448, 80860, 0, 1, 1, 1, 1), -- Wise Mari: Waterburst Helm
(56448, 80861, 0, 1, 1, 1, 1), -- Wise Mari: Riverbed Chestguard
(56448, 80862, 0, 1, 1, 1, 1), -- Wise Mari: Treads of Corrupted Water
(1056448, 81072, 0, 1, 1, 1, 1), -- Wise Mari, heroic: Treads of Corrupted Water
(1056448, 81075, 0, 1, 1, 1, 1), -- Wise Mari, heroic: Waterburst Helm
(1056448, 81083, 0, 1, 1, 1, 1), -- Wise Mari, heroic: Riverbed Chestguard
(1056448, 81123, 0, 1, 1, 1, 1), -- Wise Mari, heroic: Wind-Soaked Drape
(1056448, 81124, 0, 1, 1, 1, 1), -- Wise Mari, heroic: Crystallized Droplet
(56732, 80866, 0, 1, 1, 1, 1), -- Liu Flameheart: Cape of Entanglement
(56732, 80867, 0, 1, 1, 1, 1), -- Liu Flameheart: Serpentstrike Shoulderpads
(56732, 80872, 0, 1, 1, 1, 1), -- Liu Flameheart: Firebelcher Hand Cannon
(1056732, 81067, 0, 1, 1, 1, 1), -- Liu Flameheart, heroic: Firebelcher Hand Cannon
(1056732, 81070, 0, 1, 1, 1, 1), -- Liu Flameheart, heroic: Serpentstrike Shoulderpads
(1056732, 81084, 0, 1, 1, 1, 1), -- Liu Flameheart, heroic: Cape of Entanglement
(1056732, 81127, 0, 1, 1, 1, 1), -- Liu Flameheart, heroic: Flameheart Sandals
(1056732, 81128, 0, 1, 1, 1, 1), -- Liu Flameheart, heroic: Signet of Dancing Jade
(58826, 80863, 100, 1, 0, -80863, 1), -- Zao Sunseeker: one roll on list 80863
(1058826, 81058, 0, 1, 1, 1, 1), -- Zao Sunseeker, heroic: Girdle of Endemic Anger
(1058826, 81060, 0, 1, 1, 1, 1), -- Zao Sunseeker, heroic: Sunheart Waistband
(1058826, 81073, 0, 1, 1, 1, 1), -- Zao Sunseeker, heroic: Stonestep Boots
(1058826, 81125, 0, 1, 1, 1, 1), -- Zao Sunseeker, heroic: Windswept Pages
(1058826, 81126, 0, 1, 1, 1, 1), -- Zao Sunseeker, heroic: Leggings of Whispered Dreams
(56637, 80892, 0, 1, 1, 1, 1), -- Ook-Ook: Ook's Hozen Slicer
(56637, 80896, 0, 1, 1, 1, 1), -- Ook-Ook: Nimbletoe Chestguard
(56637, 80897, 0, 1, 1, 1, 1), -- Ook-Ook: Bracers of Displaced Air
(1056637, 81061, 0, 1, 1, 1, 1), -- Ook-Ook, heroic: Ook's Hozen Slicer
(1056637, 81064, 0, 1, 1, 1, 1), -- Ook-Ook, heroic: Bracers of Displaced Air
(1056637, 81080, 0, 1, 1, 1, 1), -- Ook-Ook, heroic: Nimbletoe Chestguard
(1056637, 81133, 0, 1, 1, 1, 1), -- Ook-Ook, heroic: Empty Fruit Barrel
(1056637, 81134, 0, 1, 1, 1, 1), -- Ook-Ook, heroic: Barreldodger Boots
(56717, 71636, 11, 1, 0, 1, 1), -- Hoptallus: Monstrous Egg
(56717, 80893, 0, 1, 1, 1, 1), -- Hoptallus: Bottle of Potent Potables
(56717, 80898, 0, 1, 1, 1, 1), -- Hoptallus: Hopping Mad Leggings
(56717, 80899, 0, 1, 1, 1, 1), -- Hoptallus: Bubble-Breaker Bracers
(1056717, 71715, 7, 1, 0, 1, 1), -- Hoptallus, heroic: A Treatise on Strategy
(1056717, 81065, 0, 1, 1, 1, 1), -- Hoptallus, heroic: Bubble-Breaker Bracers
(1056717, 81076, 0, 1, 1, 1, 1), -- Hoptallus, heroic: Bottle of Potent Potables
(1056717, 81077, 0, 1, 1, 1, 1), -- Hoptallus, heroic: Hopping Mad Leggings
(1056717, 81135, 0, 1, 1, 1, 1), -- Hoptallus, heroic: Belt of Brazen Inebriation
(1056717, 81136, 0, 1, 1, 1, 1), -- Hoptallus, heroic: Cloak of Hidden Flasks
(56589, 80922, 0, 1, 1, 1, 1), -- Striker Ga'dok: Airstream Treads
(56589, 80923, 0, 1, 1, 1, 1), -- Striker Ga'dok: Impaler's Girdle
(56589, 80924, 0, 1, 1, 1, 1), -- Striker Ga'dok: Acid-Scarred Spaulders
(1056589, 81085, 0, 1, 1, 1, 1), -- Striker Ga'dok, heroic: Impaler's Girdle
(1056589, 81098, 0, 1, 1, 1, 1), -- Striker Ga'dok, heroic: Acid-Scarred Spaulders
(1056589, 81111, 0, 1, 1, 1, 1), -- Striker Ga'dok, heroic: Airstream Treads
(1056589, 81192, 0, 1, 1, 1, 1), -- Striker Ga'dok, heroic: Vision of the Predator
(1056589, 81229, 0, 1, 1, 1, 1), -- Striker Ga'dok, heroic: Bomber's Precision Gloves
(56636, 80925, 0, 1, 1, 1, 1), -- Commander Ri'mok: Swarmcall Helm
(56636, 80926, 0, 1, 1, 1, 1), -- Commander Ri'mok: Leggings of the Frenzy
(56636, 80933, 0, 1, 1, 1, 1), -- Commander Ri'mok: Mantid Trochanter
(1056636, 71715, 7, 1, 0, 1, 1), -- Commander Ri'mok, heroic: A Treatise on Strategy
(1056636, 81088, 0, 1, 1, 1, 1), -- Commander Ri'mok, heroic: Mantid Trochanter
(1056636, 81105, 0, 1, 1, 1, 1), -- Commander Ri'mok, heroic: Swarmcall Helm
(1056636, 81106, 0, 1, 1, 1, 1), -- Commander Ri'mok, heroic: Leggings of the Frenzy
(1056636, 81230, 0, 1, 1, 1, 1), -- Commander Ri'mok, heroic: Ri'mok's Shattered Scale
(1056636, 81232, 0, 1, 1, 1, 1), -- Commander Ri'mok, heroic: Viscous Ring
(56877, 80928, 100, 1, 0, -80928, 2), -- Raigonn: 2 rolls on list 80928
(1056877, 81094, 100, 1, 0, -81094, 2), -- Raigonn, heroic: 2 rolls on list 81094
(1056877, 87546, 1.5, 1, 0, 1, 1), -- Raigonn, heroic: Klatith, Fangs of the Swarm
(56906, 80920, 0, 1, 1, 1, 1), -- Saboteur Kip'tilak: Fallout Filter
(56906, 80921, 0, 1, 1, 1, 1), -- Saboteur Kip'tilak: Saboteur's Stabilizing Bracers
(56906, 80934, 0, 1, 1, 1, 1), -- Saboteur Kip'tilak: Pendant of Precise Timing
(1056906, 81090, 0, 1, 1, 1, 1), -- Saboteur Kip'tilak, heroic: Saboteur's Stabilizing Bracers
(1056906, 81095, 0, 1, 1, 1, 1), -- Saboteur Kip'tilak, heroic: Pendant of Precise Timing
(1056906, 81104, 0, 1, 1, 1, 1), -- Saboteur Kip'tilak, heroic: Fallout-Filtering Hood
(1056906, 81190, 0, 1, 1, 1, 1), -- Saboteur Kip'tilak, heroic: Grenadier's Belt
(1056906, 81191, 0, 1, 1, 1, 1), -- Saboteur Kip'tilak, heroic: Pulled Grenade Pin
(61398, 71638, 11, 1, 0, 1, 1), -- Xin the Weaponmaster: Ornate Weapon
(61398, 71715, 7, 1, 0, 1, 1), -- Xin the Weaponmaster: A Treatise on Strategy
(61398, 85191, 100, 1, 0, -85191, 2), -- Xin the Weaponmaster: 2 rolls on list 85191
(1061398, 81254, 100, 1, 0, -81254, 2), -- Xin the Weaponmaster, heroic: 2 rolls on list 81254
(1061398, 87542, 1.5, 1, 0, 1, 1); -- Xin the Weaponmaster, heroic: Mogu'Dar, Blade of the Thousand Slaves

DELETE FROM `gameobject_loot_template` WHERE `entry` IN (214520, 214521);
INSERT INTO `gameobject_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(214520, 85175, 0, 1, 1, 1, 1), -- Legacy of the Clan Leaders: Crest of the Clan Lords
(214520, 85176, 0, 1, 1, 1, 1), -- Legacy of the Clan Leaders: Hurricane Belt
(214520, 85177, 0, 1, 1, 1, 1), -- Legacy of the Clan Leaders: Whirling Dervish Choker
(214520, 85178, 0, 1, 1, 1, 1), -- Legacy of the Clan Leaders: Conflagrating Gloves
(214520, 85179, 0, 1, 1, 1, 1), -- Legacy of the Clan Leaders: Meteoric Greathelm
(214521, 81237, 0, 1, 1, 1, 1), -- Legacy of the Clan Leaders, heroic: Crest of the Clan Lords
(214521, 81238, 0, 1, 1, 1, 1), -- Legacy of the Clan Leaders, heroic: Hurricane Belt
(214521, 81239, 0, 1, 1, 1, 1), -- Legacy of the Clan Leaders, heroic: Whirling Dervish Choker
(214521, 81240, 0, 1, 1, 1, 1), -- Legacy of the Clan Leaders, heroic: Conflagrating Gloves
(214521, 81241, 0, 1, 1, 1, 1); -- Legacy of the Clan Leaders, heroic: Meteoric Greathelm
