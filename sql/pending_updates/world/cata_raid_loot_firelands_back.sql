-- Baleroc, Majordomo Staghelm and Ragnaros in Firelands: 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- Ragnaros in 25-man: the source fills only the chest of that mode (Cache of the Fire Lord 209261), which his boss script shows.
-- Without that script no chest appears, so his corpse carries its list, as it does in 10-man.
-- Its negative chances are the source's too: Seething Cinder and Eternal Ember only drop for players on their quests (29270, 29135).
-- Ragnaros's heroic head tokens (list 71684): the source has the Protector's shoulder token (71687) in place of the head token
-- (71684). Corrected here; the 4.3.4 TDB agrees.
-- Majordomo Staghelm's 25-man tokens: the source rolls group 2 of list 71674, which has only group 1, so nothing would drop. Group 1 here.
-- Baleroc, Ragnaros had templates for the harder modes that nothing pointed to: level 1, friendly and without flags. Linked here.
-- The harder modes take level, faction, flags, speeds, attack times and skinning loot from the normal template; movement
-- type, immunities and damage are the source's for the mode. Their health was right already.

UPDATE `creature_template` SET `difficulty_entry_1` = 53587, `difficulty_entry_2` = 53588, `difficulty_entry_3` = 53589 WHERE `entry` = 53494; -- Baleroc
UPDATE `creature_template` SET `difficulty_entry_1` = 53797, `difficulty_entry_2` = 53798, `difficulty_entry_3` = 53799 WHERE `entry` = 52409; -- Ragnaros

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = 3, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_class` = n.`unit_class`,
    d.`unit_flags` = n.`unit_flags`, d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`,
    d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`, d.`HoverHeight` = n.`HoverHeight`, d.`skinloot` = n.`skinloot`
WHERE n.`entry` IN (53494, 52409);

-- The core reads auras and stand state from the addon row of the mode's own template, so each one gets the normal template's row.
DELETE FROM `creature_template_addon` WHERE `entry` IN (53587, 53588, 53589, 53797, 53798, 53799);
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT d.`entry`, a.`path_id`, a.`mount`, a.`bytes1`, a.`bytes2`, a.`emote`, a.`auras` FROM `creature_template_addon` a
JOIN `creature_template` n ON n.`entry` = a.`entry`
JOIN `creature_template` d ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
WHERE n.`entry` IN (53494, 52409);

UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 97 WHERE `entry` IN (53587);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 125 WHERE `entry` IN (53588, 53589, 53797, 53798, 53799);

UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (53587, 53588, 53589, 53856, 53857, 53858, 53797, 53798, 53799);
UPDATE `creature_template` SET `mingold` = 3119149, `maxgold` = 3119149 WHERE `entry` IN (53587, 53588, 53589);
UPDATE `creature_template` SET `mingold` = 3362825, `maxgold` = 3362825 WHERE `entry` IN (53856, 53857, 53858);
UPDATE `creature_template` SET `mingold` = 6235964, `maxgold` = 6235964 WHERE `entry` IN (53797, 53798, 53799);

DELETE FROM `creature_loot_template` WHERE `entry` IN (53494, 53587, 53588, 53589, 52571, 53856, 53857, 53858, 52409, 53797, 53798, 53799);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(53797, 69815, -100, 1, 0, 18, 66), -- Seething Cinder
(53797, 71141, -75, 1, 0, 1, 3), -- Eternal Ember
(53587, 68982, 100, 1, 1, -68982, 6), -- 6 rolls on list 68982
(53588, 71457, 100, 1, 0, -71457, 1), -- one roll on list 71457
(53588, 71676, 100, 1, 1, -71676, 1), -- one roll on list 71676
(53589, 71457, 100, 1, 0, -71457, 2), -- 2 rolls on list 71457
(53589, 71676, 100, 1, 1, -71676, 3), -- 3 rolls on list 71676
(53856, 71348, 100, 1, 1, -71348, 3), -- 3 rolls on list 71348
(53856, 71674, 100, 1, 1, -71674, 3), -- 3 rolls on list 71674
(53857, 71472, 100, 1, 0, -71472, 1), -- one roll on list 71472
(53857, 71673, 100, 1, 1, -71673, 1), -- one roll on list 71673
(53858, 71472, 100, 1, 0, -71472, 2), -- 2 rolls on list 71472
(53858, 71673, 100, 1, 1, -71673, 3), -- 3 rolls on list 71673
(53798, 71611, 100, 1, 0, -71611, 1), -- one roll on list 71611
(53798, 71684, 100, 1, 1, -71684, 1), -- one roll on list 71684
(53799, 71611, 100, 1, 0, -71611, 2), -- 2 rolls on list 71611
(53799, 71684, 100, 1, 1, -71684, 3), -- 3 rolls on list 71684
(53494, 69237, 50, 1, 0, 1, 2), -- Living Ember
(53494, 69815, 25, 1, 0, 18, 66), -- Seething Cinder
(53494, 71141, 75, 1, 0, 1, 3), -- Eternal Ember
(53494, 68982, 0, 1, 1, 1, 1), -- Necromantic Focus
(53494, 70916, 0, 1, 1, 1, 1), -- Helm of Blazing Glory
(53494, 71315, 0, 1, 1, 1, 1), -- Decimation Treads
(53494, 71323, 0, 1, 1, 1, 1), -- Molten Scream
(53494, 71341, 0, 1, 1, 1, 1), -- Glowing Wing Bracers
(53494, 71342, 0, 1, 1, 1, 1), -- Casque of Flame
(53494, 71345, 0, 1, 1, 1, 1), -- Shoulderpads of the Forgotten Gate
(53494, 71776, 0, 1, 1, 1, 1), -- Eye of Purification
(53494, 71779, 0, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(53494, 71782, 0, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(53494, 70915, 0, 1, 2, 1, 1), -- Shard of Torment
(53494, 70917, 0, 1, 2, 1, 1), -- Flickering Handguards
(53494, 71312, 0, 1, 2, 1, 1), -- Gatecrasher
(53494, 71314, 0, 1, 2, 1, 1), -- Breastplate of the Incendiary Soul
(53494, 71340, 0, 1, 2, 1, 1), -- Gatekeeper's Embrace
(53494, 71343, 0, 1, 2, 1, 1), -- Mantle of Closed Doors
(53494, 71775, 0, 1, 2, 1, 1), -- Smoldering Censer of Purity
(53494, 71780, 0, 1, 2, 1, 1), -- Zoid's Firelit Greatsword
(53494, 71785, 0, 1, 2, 1, 1), -- Firethorn Mindslicer
(53494, 71787, 0, 1, 2, 1, 1), -- Entrail Disgorger
(53587, 69237, 50, 1, 0, 1, 2), -- Living Ember
(53587, 69815, 80, 1, 0, 18, 66), -- Seething Cinder
(53587, 71141, 80, 1, 0, 1, 3), -- Eternal Ember
(53588, 71617, 30, 1, 0, 1, 1), -- Crystallized Firestone
(53589, 71617, 35, 1, 0, 1, 1), -- Crystallized Firestone
(52571, 69237, 50, 1, 0, 1, 2), -- Living Ember
(52571, 69815, 25, 1, 0, 18, 66), -- Seething Cinder
(52571, 71141, 75, 1, 0, 1, 3), -- Eternal Ember
(52571, 71344, 0, 1, 1, 1, 1), -- Breastplate of Shifting Visions
(52571, 71346, 0, 1, 1, 1, 1), -- Grips of Unerring Precision
(52571, 71347, 0, 1, 1, 1, 1), -- Stinger of the Flaming Scorpion
(52571, 71348, 0, 1, 1, 1, 1), -- Flowform Choker
(52571, 71349, 0, 1, 1, 1, 1), -- Firecat Leggings
(52571, 71350, 0, 1, 1, 1, 1), -- Wristwraps of Arrogant Doom
(52571, 71775, 0, 1, 1, 1, 1), -- Smoldering Censer of Purity
(52571, 71776, 0, 1, 1, 1, 1), -- Eye of Purification
(52571, 71780, 0, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(52571, 71787, 0, 1, 1, 1, 1), -- Entrail Disgorger
(52571, 68926, 0, 1, 2, 1, 1), -- Jaws of Defeat
(52571, 68927, 0, 1, 2, 1, 1), -- The Hungerer
(52571, 69897, 0, 1, 2, 1, 1), -- Fandral's Flamescythe
(52571, 70920, 0, 1, 2, 1, 1), -- Bracers of the Fiery Path
(52571, 71313, 0, 1, 2, 1, 1), -- Sandals of Leaping Coals
(52571, 71351, 0, 1, 2, 1, 1), -- Treads of the Penitent Man
(52571, 71779, 0, 1, 2, 1, 1), -- Avool's Incendiary Shanker
(52571, 71782, 0, 1, 2, 1, 1), -- Shatterskull Bonecrusher
(52571, 71785, 0, 1, 2, 1, 1), -- Firethorn Mindslicer
(52571, 71674, 0, 1, 5, 1, 1), -- Mantle of the Fiery Vanquisher
(52571, 71681, 0, 1, 5, 1, 1), -- Mantle of the Fiery Conqueror
(52571, 71688, 0, 1, 5, 1, 1), -- Mantle of the Fiery Protector
(53856, 69237, 50, 1, 0, 1, 2), -- Living Ember
(53856, 69815, 80, 1, 0, 18, 66), -- Seething Cinder
(53856, 71141, 80, 1, 0, 1, 3), -- Eternal Ember
(53857, 71617, 30, 1, 0, 1, 1), -- Crystallized Firestone
(53858, 71617, 35, 1, 0, 1, 1), -- Crystallized Firestone
(52409, 69224, 1, 1, 0, 1, 1), -- Smoldering Egg of Millagazor
(52409, 69237, 50, 1, 0, 1, 2), -- Living Ember
(52409, 69815, 50, 1, 0, 18, 66), -- Seething Cinder
(52409, 71141, 75, 1, 0, 1, 3), -- Eternal Ember
(52409, 68994, 0, 1, 1, 1, 1), -- Matrix Restabilizer
(52409, 68995, 0, 1, 1, 1, 1), -- Vessel of Acceleration
(52409, 71352, 0, 1, 1, 1, 1), -- Sulfuras, the Extinguished Hand
(52409, 71353, 0, 1, 1, 1, 1), -- Arathar, the Eye of Flame
(52409, 71356, 0, 1, 1, 1, 1), -- Crown of Flame
(52409, 71357, 0, 1, 1, 1, 1), -- Majordomo's Chain of Office
(52409, 71776, 0, 1, 1, 1, 1), -- Eye of Purification
(52409, 71779, 0, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(52409, 71780, 0, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(52409, 71782, 0, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(52409, 68925, 0, 1, 2, 1, 1), -- Variable Pulse Lightning Capacitor
(52409, 70921, 0, 1, 2, 1, 1), -- Pauldrons of Roaring Flame
(52409, 71354, 0, 1, 2, 1, 1), -- Choker of the Vanquished Lord
(52409, 71355, 0, 1, 2, 1, 1), -- Ko'gun, Hammer of the Firelord
(52409, 71358, 0, 1, 2, 1, 1), -- Fingers of Incineration
(52409, 71775, 0, 1, 2, 1, 1), -- Smoldering Censer of Purity
(52409, 71785, 0, 1, 2, 1, 1), -- Firethorn Mindslicer
(52409, 71787, 0, 1, 2, 1, 1), -- Entrail Disgorger
(52409, 71798, 0, 1, 2, 1, 1), -- Sho'ravon, Greatstaff of Annihilation
(52409, 71668, 0, 1, 5, 1, 1), -- Helm of the Fiery Vanquisher
(52409, 71675, 0, 1, 5, 1, 1), -- Helm of the Fiery Conqueror
(52409, 71682, 0, 1, 5, 1, 1), -- Helm of the Fiery Protector
(53797, 69224, 1, 1, 0, 1, 1), -- Smoldering Egg of Millagazor
(53797, 69237, 50, 1, 0, 1, 2), -- Living Ember
(53797, 68995, 0, 1, 1, 1, 1), -- Vessel of Acceleration
(53797, 71353, 0, 1, 1, 1, 1), -- Arathar, the Eye of Flame
(53797, 71356, 0, 1, 1, 1, 1), -- Crown of Flame
(53797, 71779, 0, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(53797, 71782, 0, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(53797, 70921, 0, 1, 2, 1, 1), -- Pauldrons of Roaring Flame
(53797, 71355, 0, 1, 2, 1, 1), -- Ko'gun, Hammer of the Firelord
(53797, 71358, 0, 1, 2, 1, 1), -- Fingers of Incineration
(53797, 71775, 0, 1, 2, 1, 1), -- Smoldering Censer of Purity
(53797, 71787, 0, 1, 2, 1, 1), -- Entrail Disgorger
(53797, 68994, 0, 1, 3, 1, 1), -- Matrix Restabilizer
(53797, 71352, 0, 1, 3, 1, 1), -- Sulfuras, the Extinguished Hand
(53797, 71357, 0, 1, 3, 1, 1), -- Majordomo's Chain of Office
(53797, 71776, 0, 1, 3, 1, 1), -- Eye of Purification
(53797, 71780, 0, 1, 3, 1, 1), -- Zoid's Firelit Greatsword
(53797, 68925, 0, 1, 4, 1, 1), -- Variable Pulse Lightning Capacitor
(53797, 71354, 0, 1, 4, 1, 1), -- Choker of the Vanquished Lord
(53797, 71785, 0, 1, 4, 1, 1), -- Firethorn Mindslicer
(53797, 71798, 0, 1, 4, 1, 1), -- Sho'ravon, Greatstaff of Annihilation
(53797, 71668, 0, 1, 5, 1, 1), -- Helm of the Fiery Vanquisher
(53797, 71675, 0, 1, 5, 1, 1), -- Helm of the Fiery Conqueror
(53797, 71682, 0, 1, 5, 1, 1), -- Helm of the Fiery Protector
(53798, 69224, 2, 1, 2, 1, 1), -- Smoldering Egg of Millagazor
(53799, 69224, 2, 1, 2, 1, 1); -- Smoldering Egg of Millagazor

DELETE FROM `reference_loot_template` WHERE `entry` IN (68982, 71348, 71457, 71472, 71611, 71673, 71674, 71676, 71684);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(68982, 68982, 5, 1, 1, 1, 1), -- Necromantic Focus
(68982, 70915, 5, 1, 1, 1, 1), -- Shard of Torment
(68982, 70916, 5, 1, 1, 1, 1), -- Helm of Blazing Glory
(68982, 70917, 5, 1, 1, 1, 1), -- Flickering Handguards
(68982, 71312, 5, 1, 1, 1, 1), -- Gatecrasher
(68982, 71314, 5, 1, 1, 1, 1), -- Breastplate of the Incendiary Soul
(68982, 71315, 5, 1, 1, 1, 1), -- Decimation Treads
(68982, 71323, 5, 1, 1, 1, 1), -- Molten Scream
(68982, 71340, 5, 1, 1, 1, 1), -- Gatekeeper's Embrace
(68982, 71341, 5, 1, 1, 1, 1), -- Glowing Wing Bracers
(68982, 71342, 5, 1, 1, 1, 1), -- Casque of Flame
(68982, 71343, 5, 1, 1, 1, 1), -- Mantle of Closed Doors
(68982, 71345, 5, 1, 1, 1, 1), -- Shoulderpads of the Forgotten Gate
(68982, 71775, 5, 1, 1, 1, 1), -- Smoldering Censer of Purity
(68982, 71776, 5, 1, 1, 1, 1), -- Eye of Purification
(68982, 71779, 5, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(68982, 71780, 5, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(68982, 71782, 5, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(68982, 71785, 5, 1, 1, 1, 1), -- Firethorn Mindslicer
(68982, 71787, 5, 1, 1, 1, 1), -- Entrail Disgorger
(71348, 68926, 5.26, 1, 1, 1, 1), -- Jaws of Defeat
(71348, 68927, 5.26, 1, 1, 1, 1), -- The Hungerer
(71348, 69897, 5.26, 1, 1, 1, 1), -- Fandral's Flamescythe
(71348, 70920, 5.26, 1, 1, 1, 1), -- Bracers of the Fiery Path
(71348, 71313, 5.26, 1, 1, 1, 1), -- Sandals of Leaping Coals
(71348, 71344, 5.26, 1, 1, 1, 1), -- Breastplate of Shifting Visions
(71348, 71346, 5.26, 1, 1, 1, 1), -- Grips of Unerring Precision
(71348, 71347, 5.26, 1, 1, 1, 1), -- Stinger of the Flaming Scorpion
(71348, 71348, 5.26, 1, 1, 1, 1), -- Flowform Choker
(71348, 71349, 5.26, 1, 1, 1, 1), -- Firecat Leggings
(71348, 71350, 5.26, 1, 1, 1, 1), -- Wristwraps of Arrogant Doom
(71348, 71351, 5.26, 1, 1, 1, 1), -- Treads of the Penitent Man
(71348, 71775, 5.26, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71348, 71776, 5.26, 1, 1, 1, 1), -- Eye of Purification
(71348, 71779, 5.26, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71348, 71780, 5.26, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71348, 71782, 5.26, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71348, 71785, 5.26, 1, 1, 1, 1), -- Firethorn Mindslicer
(71348, 71787, 5.32, 1, 1, 1, 1), -- Entrail Disgorger
(71457, 69139, 5, 1, 1, 1, 1), -- Necromantic Focus
(71457, 71454, 5, 1, 1, 1, 1), -- Gatecrasher
(71457, 71455, 5, 1, 1, 1, 1), -- Breastplate of the Incendiary Soul
(71457, 71456, 5, 1, 1, 1, 1), -- Shoulderpads of the Forgotten Gate
(71457, 71457, 5, 1, 1, 1, 1), -- Decimation Treads
(71457, 71458, 5, 1, 1, 1, 1), -- Flickering Handguards
(71457, 71459, 5, 1, 1, 1, 1), -- Helm of Blazing Glory
(71457, 71460, 5, 1, 1, 1, 1), -- Shard of Torment
(71457, 71461, 5, 1, 1, 1, 1), -- Mantle of Closed Doors
(71457, 71462, 5, 1, 1, 1, 1), -- Molten Scream
(71457, 71463, 5, 1, 1, 1, 1), -- Glowing Wing Bracers
(71457, 71464, 5, 1, 1, 1, 1), -- Gatekeeper's Embrace
(71457, 71465, 5, 1, 1, 1, 1), -- Casque of Flame
(71457, 71774, 5, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71457, 71777, 5, 1, 1, 1, 1), -- Eye of Purification
(71457, 71778, 5, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71457, 71781, 5, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71457, 71783, 5, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71457, 71784, 5, 1, 1, 1, 1), -- Firethorn Mindslicer
(71457, 71786, 5, 1, 1, 1, 1), -- Entrail Disgorger
(71472, 69111, 5.26, 1, 1, 1, 1), -- Jaws of Defeat
(71472, 69112, 5.26, 1, 1, 1, 1), -- The Hungerer
(71472, 71466, 5.26, 1, 1, 1, 1), -- Fandral's Flamescythe
(71472, 71467, 5.26, 1, 1, 1, 1), -- Sandals of Leaping Coals
(71472, 71468, 5.26, 1, 1, 1, 1), -- Grips of Unerring Precision
(71472, 71469, 5.26, 1, 1, 1, 1), -- Breastplate of Shifting Visions
(71472, 71470, 5.26, 1, 1, 1, 1), -- Bracers of the Fiery Path
(71472, 71471, 5.26, 1, 1, 1, 1), -- Wristwraps of Arrogant Doom
(71472, 71472, 5.32, 1, 1, 1, 1), -- Flowform Choker
(71472, 71473, 5.26, 1, 1, 1, 1), -- Stinger of the Flaming Scorpion
(71472, 71474, 5.26, 1, 1, 1, 1), -- Firecat Leggings
(71472, 71475, 5.26, 1, 1, 1, 1), -- Treads of the Penitent Man
(71472, 71774, 5.26, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71472, 71777, 5.26, 1, 1, 1, 1), -- Eye of Purification
(71472, 71778, 5.26, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71472, 71781, 5.26, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71472, 71783, 5.26, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71472, 71784, 5.26, 1, 1, 1, 1), -- Firethorn Mindslicer
(71472, 71786, 5.26, 1, 1, 1, 1), -- Entrail Disgorger
(71611, 69110, 5.26, 1, 1, 1, 1), -- Variable Pulse Lightning Capacitor
(71611, 69150, 5.26, 1, 1, 1, 1), -- Matrix Restabilizer
(71611, 69167, 5.26, 1, 1, 1, 1), -- Vessel of Acceleration
(71611, 70723, 5.26, 1, 1, 1, 1), -- Sulfuras, the Extinguished Hand
(71611, 71610, 5.26, 1, 1, 1, 1), -- Choker of the Vanquished Lord
(71611, 71611, 5.32, 1, 1, 1, 1), -- Arathar, the Eye of Flame
(71611, 71612, 5.26, 1, 1, 1, 1), -- Pauldrons of Roaring Flame
(71611, 71613, 5.26, 1, 1, 1, 1), -- Majordomo's Chain of Office
(71611, 71614, 5.26, 1, 1, 1, 1), -- Fingers of Incineration
(71611, 71615, 5.26, 1, 1, 1, 1), -- Ko'gun, Hammer of the Firelord
(71611, 71616, 5.26, 1, 1, 1, 1), -- Crown of Flame
(71611, 71774, 5.26, 1, 1, 1, 1), -- Smoldering Censer of Purity
(71611, 71777, 5.26, 1, 1, 1, 1), -- Eye of Purification
(71611, 71778, 5.26, 1, 1, 1, 1), -- Avool's Incendiary Shanker
(71611, 71781, 5.26, 1, 1, 1, 1), -- Zoid's Firelit Greatsword
(71611, 71783, 5.26, 1, 1, 1, 1), -- Shatterskull Bonecrusher
(71611, 71784, 5.26, 1, 1, 1, 1), -- Firethorn Mindslicer
(71611, 71786, 5.26, 1, 1, 1, 1), -- Entrail Disgorger
(71611, 71797, 5.26, 1, 1, 1, 1), -- Sho'ravon, Greatstaff of Annihilation
(71673, 71673, 34, 1, 1, 1, 1), -- Shoulders of the Fiery Vanquisher
(71673, 71680, 33, 1, 1, 1, 1), -- Shoulders of the Fiery Conqueror
(71673, 71687, 33, 1, 1, 1, 1), -- Shoulders of the Fiery Protector
(71674, 71674, 34, 1, 1, 1, 1), -- Mantle of the Fiery Vanquisher
(71674, 71681, 33, 1, 1, 1, 1), -- Mantle of the Fiery Conqueror
(71674, 71688, 33, 1, 1, 1, 1), -- Mantle of the Fiery Protector
(71676, 71669, 33, 1, 1, 1, 1), -- Gauntlets of the Fiery Vanquisher
(71676, 71676, 34, 1, 1, 1, 1), -- Gauntlets of the Fiery Conqueror
(71676, 71683, 33, 1, 1, 1, 1), -- Gauntlets of the Fiery Protector
(71684, 71670, 33, 1, 1, 1, 1), -- Crown of the Fiery Vanquisher
(71684, 71677, 34, 1, 1, 1, 1), -- Crown of the Fiery Conqueror
(71684, 71684, 33, 1, 1, 1, 1); -- Crown of the Fiery Protector
