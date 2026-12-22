-- Beth'tilac, Lord Rhyolith, Shannox and Alysrazor in Firelands: 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- Left out: Ironforge Rations (69981), a quest food that the source has among Beth'tilac's 10-man epics.
-- Beth'tilac in 10-man: the source has Lord Rhyolith's Dreadfire Drape (70992) and lacks Spidersilk Spindle (68981) and Mandible of
-- Beth'tilac (70922). Corrected here after her 25-man list; the 4.3.4 TDB agrees.
-- Alysrazor's 10-man damage multiplier of 17.7 (125 in the other modes) is the source's.
-- Shannox and Alysrazor had no loot list in any mode.
-- Beth'tilac had templates for the harder modes that nothing pointed to: level 1, friendly and without flags. Linked here.
-- Shannox, Alysrazor: no spawn, so the damage update for this raid left them out; every mode gets its source values.
-- Shannox's templates for the harder modes were linked, but level 1, friendly and without flags.
-- The harder modes take level, faction, flags, speeds, attack times and skinning loot from the normal template; movement
-- type, immunities and damage are the source's for the mode. Their health was right already.

UPDATE `creature_template` SET `difficulty_entry_1` = 53576, `difficulty_entry_2` = 53577, `difficulty_entry_3` = 53578 WHERE `entry` = 52498; -- Beth'tilac

UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 154, `dmg_multiplier` = 97 WHERE `entry` = 53691; -- Shannox
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 17.7 WHERE `entry` = 52530; -- Alysrazor

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = 3, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_class` = n.`unit_class`,
    d.`unit_flags` = n.`unit_flags`, d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`,
    d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`, d.`HoverHeight` = n.`HoverHeight`, d.`skinloot` = n.`skinloot`
WHERE n.`entry` IN (52498, 53691, 52530);

-- The core reads auras and stand state from the addon row of the mode's own template, so each one gets the normal template's row.
DELETE FROM `creature_template_addon` WHERE `entry` IN (53576, 53577, 53578, 53979, 54079, 54080);
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT d.`entry`, a.`path_id`, a.`mount`, a.`bytes1`, a.`bytes2`, a.`emote`, a.`auras` FROM `creature_template_addon` a
JOIN `creature_template` n ON n.`entry` = a.`entry`
JOIN `creature_template` d ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
WHERE n.`entry` IN (52498, 53691);

UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 125 WHERE `entry` IN (53576, 53577, 53578, 54044, 54045, 54046);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 97 WHERE `entry` IN (53979);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 110 WHERE `entry` IN (54079, 54080);

UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (53576, 53577, 53578, 52559, 52560, 52561, 53691, 53979, 54079, 54080, 52530, 54044, 54045, 54046);
UPDATE `creature_template` SET `mingold` = 3302702, `maxgold` = 3302702 WHERE `entry` IN (53576, 53577, 53578);
UPDATE `creature_template` SET `mingold` = 3509408, `maxgold` = 3509408 WHERE `entry` IN (52559, 52560, 52561);
UPDATE `creature_template` SET `mingold` = 3762111, `maxgold` = 3762111 WHERE `entry` IN (53691, 53979, 54079, 54080);
UPDATE `creature_template` SET `mingold` = 3729806, `maxgold` = 3729806 WHERE `entry` IN (52530, 54044, 54045, 54046);

DELETE FROM `creature_loot_template` WHERE `entry` IN (52498, 53576, 53577, 53578, 52558, 52559, 52560, 52561, 53691, 53979, 54079, 54080, 52530, 54044, 54045, 54046);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(53576, 71039, 100, 1, 1, -71039, 6), -- 6 rolls on list 71039
(53577, 71409, 100, 1, 0, -71409, 2), -- 2 rolls on list 71409
(53578, 71409, 100, 1, 0, -71409, 5), -- 5 rolls on list 71409
(52559, 71006, 100, 1, 1, -71006, 6), -- 6 rolls on list 71006
(52560, 71424, 100, 1, 0, -71424, 2), -- 2 rolls on list 71424
(52561, 71424, 100, 1, 0, -71424, 5), -- 5 rolls on list 71424
(53979, 71024, 100, 1, 1, -71024, 6), -- 6 rolls on list 71024
(54079, 71449, 100, 1, 0, -71449, 1), -- one roll on list 71449
(54079, 71685, 100, 1, 1, -71685, 1), -- one roll on list 71685
(54080, 71449, 100, 1, 0, -71449, 2), -- 2 rolls on list 71449
(54080, 71685, 100, 1, 1, -71685, 3), -- 3 rolls on list 71685
(54044, 70990, 100, 1, 1, -70990, 6), -- 6 rolls on list 70990
(54045, 71434, 100, 1, 0, -71434, 1), -- one roll on list 71434
(54045, 71672, 100, 1, 1, -71672, 1), -- one roll on list 71672
(54046, 71434, 100, 1, 0, -71434, 2), -- 2 rolls on list 71434
(54046, 71672, 100, 1, 1, -71672, 3), -- 3 rolls on list 71672
(52498, 69237, 50, 1, 0, 1, 2), -- Living Ember
(52498, 69815, 25, 1, 0, 18, 66), -- Seething Cinder
(52498, 71141, 75, 1, 0, 1, 3), -- Eternal Ember
(52498, 71031, 0, 1, 1, 1, 1), -- Cinderweb Leggings
(52498, 71039, 0, 1, 1, 1, 1), -- Funeral Pyre
(52498, 71040, 0, 1, 1, 1, 1), -- Cowl of the Clicking Menace
(52498, 71041, 0, 1, 1, 1, 1), -- Robes of Smoldering Devastation
(52498, 71043, 0, 1, 1, 1, 1), -- Spaulders of Manifold Eyes
(52498, 71044, 0, 1, 1, 1, 1), -- Cindersilk Gloves
(52498, 71776, 0, 1, 1, 1, 1), -- Eye of Purification
(52498, 71780, 0, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(52498, 71782, 0, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(52498, 71787, 0, 1, 1, 1, 1), -- Entrail Disgorger
(52498, 70914, 0, 1, 2, 1, 1), -- Carapace of Imbibed Flame
(52498, 71029, 0, 1, 2, 1, 1), -- Arachnaflame Treads
(52498, 71030, 0, 1, 2, 1, 1), -- Flickering Shoulders
(52498, 71032, 0, 1, 2, 1, 1), -- Widow's Kiss
(52498, 71038, 0, 1, 2, 1, 1), -- Ward of the Red Widow
(52498, 71042, 0, 1, 2, 1, 1), -- Thoracic Flame Kilt
(52498, 71775, 0, 1, 2, 1, 1), -- Smoldering Censer of Purity
(52498, 71779, 0, 1, 2, 1, 1), -- Avool's Incendiary Shanker
(52498, 71785, 0, 1, 2, 1, 1), -- Firethorn Mindslicer
(52498, 68981, 0, 1, 2, 1, 1), -- Spidersilk Spindle
(52498, 70922, 0, 1, 2, 1, 1), -- Mandible of Beth'tilac
(53576, 69237, 50, 1, 0, 1, 2), -- Living Ember
(53576, 69815, 80, 1, 0, 18, 66), -- Seething Cinder
(53576, 71141, 80, 1, 0, 1, 3), -- Eternal Ember
(53577, 71617, 30, 1, 0, 1, 1), -- Crystallized Firestone
(53578, 71617, 35, 1, 0, 1, 1), -- Crystallized Firestone
(52558, 69237, 50, 1, 0, 1, 2), -- Living Ember
(52558, 69815, 25, 1, 0, 18, 66), -- Seething Cinder
(52558, 71141, 75, 1, 0, 1, 3), -- Eternal Ember
(52558, 70912, 0, 1, 1, 1, 1), -- Cracked Obsidian Stompers
(52558, 70993, 0, 1, 1, 1, 1), -- Fireskin Gauntlets
(52558, 71005, 0, 1, 1, 1, 1), -- Flaming Core Chestguard
(52558, 71006, 0, 1, 1, 1, 1), -- Volcanospike
(52558, 71007, 0, 1, 1, 1, 1), -- Grips of the Raging Giant
(52558, 71009, 0, 1, 1, 1, 1), -- Lava Line Wristbands
(52558, 71012, 0, 1, 1, 1, 1), -- Heartstone of Rhyolith
(52558, 71775, 0, 1, 1, 1, 1), -- Smoldering Censer of Purity
(52558, 71785, 0, 1, 1, 1, 1), -- Firethorn Mindslicer
(52558, 71787, 0, 1, 1, 1, 1), -- Entrail Disgorger
(52558, 70991, 0, 1, 2, 1, 1), -- Arbalest of Erupting Fury
(52558, 70992, 0, 1, 2, 1, 1), -- Dreadfire Drape
(52558, 71003, 0, 1, 2, 1, 1), -- Hood of Rampant Disdain
(52558, 71004, 0, 1, 2, 1, 1), -- Earthcrack Bracers
(52558, 71010, 0, 1, 2, 1, 1), -- Incendic Chestguard
(52558, 71011, 0, 1, 2, 1, 1), -- Flickering Cowl
(52558, 71776, 0, 1, 2, 1, 1), -- Eye of Purification
(52558, 71779, 0, 1, 2, 1, 1), -- Avool's Incendiary Shanker
(52558, 71780, 0, 1, 2, 1, 1), -- Zoid's Firelit Greatsword
(52558, 71782, 0, 1, 2, 1, 1), -- Shatterskull Bonecrusher
(53691, 69237, 50, 1, 0, 1, 2), -- Living Ember
(53691, 69815, 25, 1, 0, 18, 66), -- Seething Cinder
(53691, 71141, 75, 1, 0, 1, 3), -- Eternal Ember
(53691, 71716, 15, 1, 0, 1, 1), -- Soothsayer's Runes
(53691, 70913, 0, 1, 1, 1, 1), -- Legplates of Frenzied Devotion
(53691, 71019, 0, 1, 1, 1, 1), -- Necklace of Fetishes
(53691, 71020, 0, 1, 1, 1, 1), -- Gloves of Dissolving Smoke
(53691, 71023, 0, 1, 1, 1, 1), -- Coalwalker Sandals
(53691, 71024, 0, 1, 1, 1, 1), -- Crystal Prison Band
(53691, 71026, 0, 1, 1, 1, 1), -- Bracers of the Dread Hunter
(53691, 71027, 0, 1, 1, 1, 1), -- Treads of Implicit Obedience
(53691, 71779, 0, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(53691, 71780, 0, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(53691, 71782, 0, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(53691, 71785, 0, 1, 1, 1, 1), -- Firethorn Mindslicer
(53691, 71013, 0, 1, 2, 1, 1), -- Feeding Frenzy
(53691, 71014, 0, 1, 2, 1, 1), -- Skullstealer Greataxe
(53691, 71018, 0, 1, 2, 1, 1), -- Scalp of the Bandit Prince
(53691, 71021, 0, 1, 2, 1, 1), -- Uncrushable Belt of Fury
(53691, 71022, 0, 1, 2, 1, 1), -- Goblet of Anger
(53691, 71025, 0, 1, 2, 1, 1), -- Flickering Shoulderpads
(53691, 71028, 0, 1, 2, 1, 1), -- Legplates of Absolute Control
(53691, 71775, 0, 1, 2, 1, 1), -- Smoldering Censer of Purity
(53691, 71776, 0, 1, 2, 1, 1), -- Eye of Purification
(53691, 71787, 0, 1, 2, 1, 1), -- Entrail Disgorger
(53979, 69237, 50, 1, 0, 1, 2), -- Living Ember
(53979, 69815, 80, 1, 0, 18, 66), -- Seething Cinder
(53979, 71141, 80, 1, 0, 1, 3), -- Eternal Ember
(54079, 71617, 30, 1, 0, 1, 1), -- Crystallized Firestone
(54080, 71617, 35, 1, 0, 1, 1), -- Crystallized Firestone
(52530, 69237, 50, 1, 0, 1, 2), -- Living Ember
(52530, 69815, 25, 1, 0, 18, 66), -- Seething Cinder
(52530, 71141, 75, 1, 0, 1, 3), -- Eternal Ember
(52530, 71665, 2, 1, 0, 1, 1), -- Flametalon of Alysrazor
(52530, 68983, 0, 1, 1, 1, 1), -- Eye of Blazing Power
(52530, 70735, 0, 1, 1, 1, 1), -- Flickering Wristbands
(52530, 70736, 0, 1, 1, 1, 1), -- Moltenfeather Leggings
(52530, 70739, 0, 1, 1, 1, 1), -- Lavaworm Legplates
(52530, 70985, 0, 1, 1, 1, 1), -- Craterflame Spaulders
(52530, 70987, 0, 1, 1, 1, 1), -- Phoenix-Down Treads
(52530, 70990, 0, 1, 1, 1, 1), -- Wings of Flame
(52530, 71775, 0, 1, 1, 1, 1), -- Smoldering Censer of Purity
(52530, 71776, 0, 1, 1, 1, 1), -- Eye of Purification
(52530, 71782, 0, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(52530, 71787, 0, 1, 1, 1, 1), -- Entrail Disgorger
(52530, 70733, 0, 1, 2, 1, 1), -- Alysra's Razor
(52530, 70734, 0, 1, 2, 1, 1), -- Greathelm of the Voracious Maw
(52530, 70737, 0, 1, 2, 1, 1), -- Spaulders of Recurring Flame
(52530, 70738, 0, 1, 2, 1, 1), -- Alysrazor's Band
(52530, 70986, 0, 1, 2, 1, 1), -- Clawshaper Gauntlets
(52530, 70988, 0, 1, 2, 1, 1), -- Clutch of the Firemother
(52530, 70989, 0, 1, 2, 1, 1), -- Leggings of Billowing Fire
(52530, 71779, 0, 1, 2, 1, 1), -- Avool's Incendiary Shanker
(52530, 71780, 0, 1, 2, 1, 1), -- Zoid's Firelit Greatsword
(52530, 71785, 0, 1, 2, 1, 1), -- Firethorn Mindslicer
(54044, 69237, 82, 1, 0, 1, 2), -- Living Ember
(54044, 69815, 80, 1, 0, 18, 66), -- Seething Cinder
(54044, 71141, 80, 1, 0, 1, 3), -- Eternal Ember
(54044, 71665, 2, 1, 0, 1, 1), -- Flametalon of Alysrazor
(54045, 71617, 30, 1, 0, 1, 1), -- Crystallized Firestone
(54045, 71665, 2, 1, 2, 1, 1), -- Flametalon of Alysrazor
(54046, 71617, 35, 1, 0, 1, 1), -- Crystallized Firestone
(54046, 71665, 2, 1, 2, 1, 1); -- Flametalon of Alysrazor

DELETE FROM `reference_loot_template` WHERE `entry` IN (70990, 71006, 71024, 71039, 71409, 71424, 71434, 71449, 71672, 71685);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(70990, 68983, 4.76, 1, 1, 1, 1), -- Eye of Blazing Power
(70990, 70733, 4.76, 1, 1, 1, 1), -- Alysra's Razor
(70990, 70734, 4.76, 1, 1, 1, 1), -- Greathelm of the Voracious Maw
(70990, 70735, 4.76, 1, 1, 1, 1), -- Flickering Wristbands
(70990, 70736, 4.76, 1, 1, 1, 1), -- Moltenfeather Leggings
(70990, 70737, 4.76, 1, 1, 1, 1), -- Spaulders of Recurring Flame
(70990, 70738, 4.76, 1, 1, 1, 1), -- Alysrazor's Band
(70990, 70739, 4.76, 1, 1, 1, 1), -- Lavaworm Legplates
(70990, 70985, 4.76, 1, 1, 1, 1), -- Craterflame Spaulders
(70990, 70986, 4.76, 1, 1, 1, 1), -- Clawshaper Gauntlets
(70990, 70987, 4.76, 1, 1, 1, 1), -- Phoenix-Down Treads
(70990, 70988, 4.76, 1, 1, 1, 1), -- Clutch of the Firemother
(70990, 70989, 4.76, 1, 1, 1, 1), -- Leggings of Billowing Fire
(70990, 70990, 4.76, 1, 1, 1, 1), -- Wings of Flame
(70990, 71775, 4.76, 1, 1, 1, 1), -- Smoldering Censer of Purity
(70990, 71776, 4.76, 1, 1, 1, 1), -- Eye of Purification
(70990, 71779, 4.8, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(70990, 71780, 4.76, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(70990, 71782, 4.76, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(70990, 71785, 4.76, 1, 1, 1, 1), -- Firethorn Mindslicer
(70990, 71787, 4.76, 1, 1, 1, 1), -- Entrail Disgorger
(71006, 70912, 5, 1, 1, 1, 1), -- Cracked Obsidian Stompers
(71006, 70991, 5, 1, 1, 1, 1), -- Arbalest of Erupting Fury
(71006, 70992, 5, 1, 1, 1, 1), -- Dreadfire Drape
(71006, 70993, 5, 1, 1, 1, 1), -- Fireskin Gauntlets
(71006, 71003, 5, 1, 1, 1, 1), -- Hood of Rampant Disdain
(71006, 71004, 5, 1, 1, 1, 1), -- Earthcrack Bracers
(71006, 71005, 5, 1, 1, 1, 1), -- Flaming Core Chestguard
(71006, 71006, 5, 1, 1, 1, 1), -- Volcanospike
(71006, 71007, 5, 1, 1, 1, 1), -- Grips of the Raging Giant
(71006, 71009, 5, 1, 1, 1, 1), -- Lava Line Wristbands
(71006, 71010, 5, 1, 1, 1, 1), -- Incendic Chestguard
(71006, 71011, 5, 1, 1, 1, 1), -- Flickering Cowl
(71006, 71012, 5, 1, 1, 1, 1), -- Heartstone of Rhyolith
(71006, 71775, 5, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71006, 71776, 5, 1, 1, 1, 1), -- Eye of Purification
(71006, 71779, 5, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71006, 71780, 5, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71006, 71782, 5, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71006, 71785, 5, 1, 1, 1, 1), -- Firethorn Mindslicer
(71006, 71787, 5, 1, 1, 1, 1), -- Entrail Disgorger
(71024, 70913, 4.76, 1, 1, 1, 1), -- Legplates of Frenzied Devotion
(71024, 71013, 4.76, 1, 1, 1, 1), -- Feeding Frenzy
(71024, 71014, 4.76, 1, 1, 1, 1), -- Skullstealer Greataxe
(71024, 71018, 4.76, 1, 1, 1, 1), -- Scalp of the Bandit Prince
(71024, 71019, 4.76, 1, 1, 1, 1), -- Necklace of Fetishes
(71024, 71020, 4.76, 1, 1, 1, 1), -- Gloves of Dissolving Smoke
(71024, 71021, 4.76, 1, 1, 1, 1), -- Uncrushable Belt of Fury
(71024, 71022, 4.76, 1, 1, 1, 1), -- Goblet of Anger
(71024, 71023, 4.76, 1, 1, 1, 1), -- Coalwalker Sandals
(71024, 71024, 4.76, 1, 1, 1, 1), -- Crystal Prison Band
(71024, 71025, 4.76, 1, 1, 1, 1), -- Flickering Shoulderpads
(71024, 71026, 4.76, 1, 1, 1, 1), -- Bracers of the Dread Hunter
(71024, 71027, 4.76, 1, 1, 1, 1), -- Treads of Implicit Obedience
(71024, 71028, 4.76, 1, 1, 1, 1), -- Legplates of Absolute Control
(71024, 71775, 4.76, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71024, 71776, 4.76, 1, 1, 1, 1), -- Eye of Purification
(71024, 71779, 4.76, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71024, 71780, 4.76, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71024, 71782, 4.76, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71024, 71785, 4.76, 1, 1, 1, 1), -- Firethorn Mindslicer
(71024, 71787, 4.8, 1, 1, 1, 1), -- Entrail Disgorger
(71039, 68981, 4.76, 1, 1, 1, 1), -- Spidersilk Spindle
(71039, 70914, 4.76, 1, 1, 1, 1), -- Carapace of Imbibed Flame
(71039, 70922, 4.76, 1, 1, 1, 1), -- Mandible of Beth'tilac
(71039, 71029, 4.76, 1, 1, 1, 1), -- Arachnaflame Treads
(71039, 71030, 4.76, 1, 1, 1, 1), -- Flickering Shoulders
(71039, 71031, 4.76, 1, 1, 1, 1), -- Cinderweb Leggings
(71039, 71032, 4.76, 1, 1, 1, 1), -- Widow's Kiss
(71039, 71038, 4.76, 1, 1, 1, 1), -- Ward of the Red Widow
(71039, 71039, 4.76, 1, 1, 1, 1), -- Funeral Pyre
(71039, 71040, 4.76, 1, 1, 1, 1), -- Cowl of the Clicking Menace
(71039, 71041, 4.76, 1, 1, 1, 1), -- Robes of Smoldering Devastation
(71039, 71042, 4.76, 1, 1, 1, 1), -- Thoracic Flame Kilt
(71039, 71043, 4.76, 1, 1, 1, 1), -- Spaulders of Manifold Eyes
(71039, 71044, 4.76, 1, 1, 1, 1), -- Cindersilk Gloves
(71039, 71775, 4.76, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71039, 71776, 4.76, 1, 1, 1, 1), -- Eye of Purification
(71039, 71779, 4.8, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71039, 71780, 4.76, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71039, 71782, 4.76, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71039, 71785, 4.76, 1, 1, 1, 1), -- Firethorn Mindslicer
(71039, 71787, 4.76, 1, 1, 1, 1), -- Entrail Disgorger
(71409, 69138, 4.76, 1, 1, 1, 1), -- Spidersilk Spindle
(71409, 71401, 4.76, 1, 1, 1, 1), -- Widow's Kiss
(71409, 71402, 4.76, 1, 1, 1, 1), -- Cinderweb Leggings
(71409, 71403, 4.76, 1, 1, 1, 1), -- Flickering Shoulders
(71409, 71404, 4.76, 1, 1, 1, 1), -- Arachnaflame Treads
(71409, 71405, 4.76, 1, 1, 1, 1), -- Carapace of Imbibed Flame
(71409, 71406, 4.76, 1, 1, 1, 1), -- Mandible of Beth'tilac
(71409, 71407, 4.76, 1, 1, 1, 1), -- Robes of Smoldering Devastation
(71409, 71408, 4.76, 1, 1, 1, 1), -- Ward of the Red Widow
(71409, 71409, 4.8, 1, 1, 1, 1), -- Funeral Pyre
(71409, 71410, 4.76, 1, 1, 1, 1), -- Cindersilk Gloves
(71409, 71411, 4.76, 1, 1, 1, 1), -- Cowl of the Clicking Menace
(71409, 71412, 4.76, 1, 1, 1, 1), -- Thoracic Flame Kilt
(71409, 71413, 4.76, 1, 1, 1, 1), -- Spaulders of Manifold Eyes
(71409, 71774, 4.76, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71409, 71777, 4.76, 1, 1, 1, 1), -- Eye of Purification
(71409, 71778, 4.76, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71409, 71781, 4.76, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71409, 71783, 4.76, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71409, 71784, 4.76, 1, 1, 1, 1), -- Firethorn Mindslicer
(71409, 71786, 4.76, 1, 1, 1, 1), -- Entrail Disgorger
(71424, 71414, 5, 1, 1, 1, 1), -- Arbalest of Erupting Fury
(71424, 71415, 5, 1, 1, 1, 1), -- Dreadfire Drape
(71424, 71416, 5, 1, 1, 1, 1), -- Hood of Rampant Disdain
(71424, 71417, 5, 1, 1, 1, 1), -- Flaming Core Chestguard
(71424, 71418, 5, 1, 1, 1, 1), -- Earthcrack Bracers
(71424, 71419, 5, 1, 1, 1, 1), -- Fireskin Gauntlets
(71424, 71420, 5, 1, 1, 1, 1), -- Cracked Obsidian Stompers
(71424, 71421, 5, 1, 1, 1, 1), -- Flickering Cowl
(71424, 71422, 5, 1, 1, 1, 1), -- Volcanospike
(71424, 71423, 5, 1, 1, 1, 1), -- Heartstone of Rhyolith
(71424, 71424, 5, 1, 1, 1, 1), -- Incendic Chestguard
(71424, 71425, 5, 1, 1, 1, 1), -- Lava Line Wristbands
(71424, 71426, 5, 1, 1, 1, 1), -- Grips of the Raging Giant
(71424, 71774, 5, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71424, 71777, 5, 1, 1, 1, 1), -- Eye of Purification
(71424, 71778, 5, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71424, 71781, 5, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71424, 71783, 5, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71424, 71784, 5, 1, 1, 1, 1), -- Firethorn Mindslicer
(71424, 71786, 5, 1, 1, 1, 1), -- Entrail Disgorger
(71434, 69149, 4.76, 1, 1, 1, 1), -- Eye of Blazing Power
(71434, 71427, 4.76, 1, 1, 1, 1), -- Alysra's Razor
(71434, 71428, 4.76, 1, 1, 1, 1), -- Flickering Wristbands
(71434, 71429, 4.76, 1, 1, 1, 1), -- Moltenfeather Leggings
(71434, 71430, 4.76, 1, 1, 1, 1), -- Greathelm of the Voracious Maw
(71434, 71431, 4.76, 1, 1, 1, 1), -- Lavaworm Legplates
(71434, 71432, 4.76, 1, 1, 1, 1), -- Spaulders of Recurring Flame
(71434, 71433, 4.76, 1, 1, 1, 1), -- Alysrazor's Band
(71434, 71434, 4.8, 1, 1, 1, 1), -- Wings of Flame
(71434, 71435, 4.76, 1, 1, 1, 1), -- Leggings of Billowing Fire
(71434, 71436, 4.76, 1, 1, 1, 1), -- Phoenix-Down Treads
(71434, 71437, 4.76, 1, 1, 1, 1), -- Clawshaper Gauntlets
(71434, 71438, 4.76, 1, 1, 1, 1), -- Craterflame Spaulders
(71434, 71439, 4.76, 1, 1, 1, 1), -- Clutch of the Firemother
(71434, 71774, 4.76, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71434, 71777, 4.76, 1, 1, 1, 1), -- Eye of Purification
(71434, 71778, 4.76, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71434, 71781, 4.76, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71434, 71783, 4.76, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71434, 71784, 4.76, 1, 1, 1, 1), -- Firethorn Mindslicer
(71434, 71786, 4.76, 1, 1, 1, 1), -- Entrail Disgorger
(71449, 71440, 4.76, 1, 1, 1, 1), -- Gloves of Dissolving Smoke
(71449, 71441, 4.76, 1, 1, 1, 1), -- Feeding Frenzy
(71449, 71442, 4.76, 1, 1, 1, 1), -- Scalp of the Bandit Prince
(71449, 71443, 4.76, 1, 1, 1, 1), -- Uncrushable Belt of Fury
(71449, 71444, 4.76, 1, 1, 1, 1), -- Legplates of Frenzied Devotion
(71449, 71445, 4.76, 1, 1, 1, 1), -- Skullstealer Greataxe
(71449, 71446, 4.76, 1, 1, 1, 1), -- Necklace of Fetishes
(71449, 71447, 4.76, 1, 1, 1, 1), -- Coalwalker Sandals
(71449, 71448, 4.76, 1, 1, 1, 1), -- Goblet of Anger
(71449, 71449, 4.8, 1, 1, 1, 1), -- Crystal Prison Band
(71449, 71450, 4.76, 1, 1, 1, 1), -- Flickering Shoulderpads
(71449, 71451, 4.76, 1, 1, 1, 1), -- Treads of Implicit Obedience
(71449, 71452, 4.76, 1, 1, 1, 1), -- Bracers of the Dread Hunter
(71449, 71453, 4.76, 1, 1, 1, 1), -- Legplates of Absolute Control
(71449, 71774, 4.76, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71449, 71777, 4.76, 1, 1, 1, 1), -- Eye of Purification
(71449, 71778, 4.76, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71449, 71781, 4.76, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71449, 71783, 4.76, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71449, 71784, 4.76, 1, 1, 1, 1), -- Firethorn Mindslicer
(71449, 71786, 4.76, 1, 1, 1, 1), -- Entrail Disgorger
(71672, 71672, 34, 1, 1, 1, 1), -- Chest of the Fiery Vanquisher
(71672, 71679, 33, 1, 1, 1, 1), -- Chest of the Fiery Conqueror
(71672, 71686, 33, 1, 1, 1, 1), -- Chest of the Fiery Protector
(71685, 71671, 33, 1, 1, 1, 1), -- Leggings of the Fiery Vanquisher
(71685, 71678, 33, 1, 1, 1, 1), -- Leggings of the Fiery Conqueror
(71685, 71685, 34, 1, 1, 1, 1); -- Leggings of the Fiery Protector
