-- The bosses of Blackwing Descent drop their 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- The four golems of the Omnotron Defense System share one list in the source, and its boss script leaves one of them lootable.
-- Without that script every golem would drop the list, so only Electron, who also carries the gold, has it.
-- Nefarian comes with a boss script.
-- The templates for the harder modes of Nefarian were linked, but level 1, friendly and without flags.
-- These templates take level, faction, flags, speeds and attack times from the normal template; movement type, immunities and
-- damage are the source's for the mode. Their health was right already.
-- Nefarian: no spawn, so the earlier updates for these raids left out the normal template; it gets its source values too.

UPDATE `creature_template` SET `exp` = 3, `InhabitType` = 7, `mechanic_immune_mask` = 617299967, `mindmg` = 411, `maxdmg` = 616, `attackpower` = 154, `dmg_multiplier` = 125 WHERE `entry` = 41376; -- Nefarian

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = 3, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_class` = n.`unit_class`,
    d.`unit_flags` = n.`unit_flags`, d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`,
    d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`
WHERE n.`entry` IN (41376);

UPDATE `creature_template` SET `InhabitType` = 7, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 125 WHERE `entry` IN (51104, 51105, 51106);

UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (41376, 51104, 51105, 51106, 41378, 49974, 49980, 49986, 41442, 49583, 49584, 49585, 41570, 51101, 51102, 51103, 42179, 49047, 49048, 49049, 43296, 47774, 47775, 47776);
UPDATE `creature_template` SET `mingold` = 2503500, `maxgold` = 2503500 WHERE `entry` IN (41376, 51104, 51105, 51106);
UPDATE `creature_template` SET `mingold` = 3210201, `maxgold` = 3210201 WHERE `entry` IN (41378, 49974, 49980, 49986);
UPDATE `creature_template` SET `mingold` = 2778273, `maxgold` = 2778273 WHERE `entry` IN (41442, 49583, 49584, 49585);
UPDATE `creature_template` SET `mingold` = 2500000, `maxgold` = 2500000 WHERE `entry` IN (41570, 51101, 51102, 51103);
UPDATE `creature_template` SET `mingold` = 2832044, `maxgold` = 2832044 WHERE `entry` IN (42179, 49047, 49048, 49049);
UPDATE `creature_template` SET `mingold` = 2820216, `maxgold` = 2820216 WHERE `entry` IN (43296, 47774, 47775, 47776);

DELETE FROM `creature_loot_template` WHERE `entry` IN (41376, 51104, 51105, 51106, 41378, 49974, 49980, 49986, 41442, 49583, 49584, 49585, 41570, 51101, 51102, 51103, 42179, 49047, 49048, 49049, 43296, 47774, 47775, 47776);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(41376, 59459, 100, 1, 0, -59459, 1), -- one roll on list 59459
(41376, 63684, 100, 1, 1, -63684, 1), -- one roll on list 63684
(51104, 59459, 100, 1, 0, -59459, 2), -- 2 rolls on list 59459
(51104, 63684, 100, 1, 1, -63684, 3), -- 3 rolls on list 63684
(51105, 65000, 100, 1, 1, -65000, 1), -- one roll on list 65000
(51105, 65017, 100, 1, 0, -65017, 1), -- one roll on list 65017
(51106, 65000, 100, 1, 1, -65000, 3), -- 3 rolls on list 65000
(51106, 65017, 100, 1, 0, -65017, 2), -- 2 rolls on list 65017
(41378, 59348, 100, 1, 0, -59348, 2), -- 2 rolls on list 59348
(49974, 59348, 100, 1, 0, -59348, 5), -- 5 rolls on list 59348
(49980, 65035, 100, 1, 0, -65035, 1), -- one roll on list 65035
(49980, 67426, 100, 1, 1, -67426, 1), -- one roll on list 67426
(49986, 65035, 100, 1, 0, -65035, 2), -- 2 rolls on list 65035
(49986, 67426, 100, 1, 1, -67426, 3), -- 3 rolls on list 67426
(41442, 59326, 100, 1, 0, -59326, 2), -- 2 rolls on list 59326
(49583, 59326, 100, 1, 0, -59326, 5), -- 5 rolls on list 59326
(49584, 65053, 100, 1, 0, -65053, 1), -- one roll on list 65053
(49584, 67429, 100, 1, 1, -67429, 1), -- one roll on list 67429
(49585, 65053, 100, 1, 0, -65053, 2), -- 2 rolls on list 65053
(49585, 67429, 100, 1, 1, -67429, 3), -- 3 rolls on list 67429
(41570, 59341, 100, 1, 0, -59341, 2), -- 2 rolls on list 59341
(51101, 59341, 100, 1, 0, -59341, 5), -- 5 rolls on list 59341
(51102, 65041, 100, 1, 0, -65041, 1), -- one roll on list 65041
(51102, 67430, 100, 1, 1, -67430, 1), -- one roll on list 67430
(51103, 65041, 100, 1, 0, -65041, 2), -- 2 rolls on list 65041
(51103, 67430, 100, 1, 1, -67430, 3), -- 3 rolls on list 67430
(42179, 59121, 100, 1, 0, -59121, 2), -- 2 rolls on list 59121
(42179, 63540, 0.1, 1, 0, -63540, 1), -- one roll on list 63540
(49047, 59121, 100, 1, 0, -59121, 5), -- 5 rolls on list 59121
(49047, 63540, 0.1, 1, 0, -63540, 1), -- one roll on list 63540
(49048, 63540, 0.1, 1, 0, -63540, 1), -- one roll on list 63540
(49048, 65082, 100, 1, 0, -65082, 2), -- 2 rolls on list 65082
(49049, 63540, 0.1, 1, 0, -63540, 1), -- one roll on list 63540
(49049, 65082, 100, 1, 0, -65082, 5), -- 5 rolls on list 65082
(43296, 59224, 100, 1, 0, -59224, 2), -- 2 rolls on list 59224
(47774, 59224, 100, 1, 0, -59224, 5), -- 5 rolls on list 59224
(47775, 65072, 100, 1, 0, -65072, 2), -- 2 rolls on list 65072
(47776, 65072, 100, 1, 0, -65072, 5); -- 5 rolls on list 65072

DELETE FROM `reference_loot_template` WHERE `entry` IN (59121, 59224, 59326, 59341, 59348, 59459, 63540, 63684, 65000, 65017, 65035, 65041, 65053, 65072, 65082, 67426, 67429, 67430);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(59121, 63540, 8.35, 1, 1, 1, 1), -- Circuit Design Breastplate
(59121, 59218, 8.35, 1, 1, 1, 1), -- Passive Resistor Spaulders
(59121, 59219, 8.35, 1, 1, 1, 1), -- Power Generator Hood
(59121, 59217, 8.35, 1, 1, 1, 1), -- X-Tron Duct Tape
(59121, 59216, 8.35, 1, 1, 1, 1), -- Life Force Chargers
(59121, 59220, 8.35, 1, 1, 1, 1), -- Security Measure Alpha
(59121, 59117, 8.35, 1, 1, 1, 1), -- Jumbotron Power Belt
(59121, 59122, 8.35, 1, 1, 1, 1), -- Organic Lifeform Inverter
(59121, 59118, 8.35, 1, 1, 1, 1), -- Electron Inductor Coils
(59121, 59120, 8.35, 1, 1, 1, 1), -- Poison Protocol Pauldrons
(59121, 59119, 8.35, 1, 1, 1, 1), -- Voltage Source Chestguard
(59121, 59121, 8.15, 1, 1, 1, 1), -- Lightning Conductor Band
(59224, 59233, 8.35, 1, 1, 1, 1), -- Bile-O-Tron Nut
(59224, 59314, 8.35, 1, 1, 1, 1), -- Finkle's Mixer Upper
(59224, 59451, 8.35, 1, 1, 1, 1), -- Manacles of the Sleeping Beast
(59224, 59310, 8.35, 1, 1, 1, 1), -- Chaos Beast Bracers
(59224, 59225, 8.35, 1, 1, 1, 1), -- Plated Fists of Provocation
(59224, 59234, 8.35, 1, 1, 1, 1), -- Einhorn's Galoshes
(59224, 59311, 8.35, 1, 1, 1, 1), -- Burden of Mortality
(59224, 59221, 8.35, 1, 1, 1, 1), -- Massacre Treads
(59224, 59355, 8.35, 1, 1, 1, 1), -- Chimaeron Armguards
(59224, 59313, 8.35, 1, 1, 1, 1), -- Brackish Gloves
(59224, 59223, 8.35, 1, 1, 1, 1), -- Double Attack Handguards
(59224, 59224, 8.15, 1, 1, 1, 1), -- Heart of Rage
(59326, 59315, 8.35, 1, 1, 1, 1), -- Boots of Vertigo
(59326, 59325, 8.35, 1, 1, 1, 1), -- Mantle of Roaring Flames
(59326, 59316, 8.35, 1, 1, 1, 1), -- Battleplate of Ancient Kings
(59326, 59326, 8.15, 1, 1, 1, 1), -- Bell of Enraging Resonance
(59326, 59327, 8.35, 1, 1, 1, 1), -- Kingdom's Heart
(59326, 59324, 8.35, 1, 1, 1, 1), -- Gloves of Cacophony
(59326, 59312, 8.35, 1, 1, 1, 1), -- Helm of the Blind Seer
(59326, 59319, 8.35, 1, 1, 1, 1), -- Ironstar Amulet
(59326, 59322, 8.35, 1, 1, 1, 1), -- Bracers of the Burningeye
(59326, 59320, 8.35, 1, 1, 1, 1), -- Themios the Darkbringer
(59326, 59317, 8.35, 1, 1, 1, 1), -- Legguards of the Unseeing
(59326, 59318, 8.35, 1, 1, 1, 1), -- Sark of the Unwatched
(59341, 59328, 8.35, 1, 1, 1, 1), -- Molten Tantrum Boots
(59341, 59340, 8.35, 1, 1, 1, 1), -- Breastplate of Avenging Flame
(59341, 59333, 8.35, 1, 1, 1, 1), -- Lava Spine
(59341, 59335, 8.35, 1, 1, 1, 1), -- Scorched Wormling Vest
(59341, 59334, 8.35, 1, 1, 1, 1), -- Lifecycle Waistguard
(59341, 59452, 8.35, 1, 1, 1, 1), -- Crown of Burning Waters
(59341, 59329, 8.35, 1, 1, 1, 1), -- Parasitic Bands
(59341, 59331, 8.35, 1, 1, 1, 1), -- Leggings of Lethal Force
(59341, 59336, 8.35, 1, 1, 1, 1), -- Flame Pillar Leggings
(59341, 59332, 8.35, 1, 1, 1, 1), -- Symbiotic Worm
(59341, 59492, 8.35, 1, 1, 1, 1), -- Akirus the Worm-Breaker
(59341, 59341, 8.15, 1, 1, 1, 1), -- Incineratus
(59348, 59350, 8.35, 1, 1, 1, 1), -- Treads of Flawless Creation
(59348, 59348, 8.15, 1, 1, 1, 1), -- Cloak of Biting Chill
(59348, 59347, 8.35, 1, 1, 1, 1), -- Mace of Acrid Death
(59348, 59349, 8.35, 1, 1, 1, 1), -- Belt of Arcane Storms
(59348, 59346, 8.35, 1, 1, 1, 1), -- Tunic of Failed Experiments
(59348, 59351, 8.35, 1, 1, 1, 1), -- Legwraps of the Greatest Son
(59348, 59344, 8.35, 1, 1, 1, 1), -- Dragon Bone Warhelm
(59348, 59342, 8.35, 1, 1, 1, 1), -- Belt of Absolute Zero
(59348, 59353, 8.35, 1, 1, 1, 1), -- Leggings of Consuming Flames
(59348, 59352, 8.35, 1, 1, 1, 1), -- Flash Freeze Gauntlets
(59348, 59343, 8.35, 1, 1, 1, 1), -- Aberration's Leggings
(59348, 59354, 8.35, 1, 1, 1, 1), -- Jar of Ancient Remedies
(59459, 59459, 7.6, 1, 1, 1, 1), -- Andoros, Fist of the Dragon King
(59459, 59457, 7.7, 1, 1, 1, 1), -- Shadow of Dread
(59459, 59441, 7.7, 1, 1, 1, 1), -- Prestor's Talisman of Machination
(59459, 59454, 7.7, 1, 1, 1, 1), -- Shadowblaze Robes
(59459, 59222, 7.7, 1, 1, 1, 1), -- Spaulders of the Scarred Lady
(59459, 59442, 7.7, 1, 1, 1, 1), -- Rage of Ages
(59459, 59444, 7.7, 1, 1, 1, 1), -- Akmin-Kurai, Dominion's Shield
(59459, 59321, 7.7, 1, 1, 1, 1), -- Belt of the Nightmare
(59459, 59443, 7.7, 1, 1, 1, 1), -- Crul'korak, the Lightning's Arc
(59459, 59337, 7.7, 1, 1, 1, 1), -- Mantle of Nefarius
(59459, 59356, 7.7, 1, 1, 1, 1), -- Pauldrons of the Apocalypse
(59459, 59450, 7.7, 1, 1, 1, 1), -- Belt of the Blackhand
(59459, 63679, 7.7, 1, 1, 1, 1), -- Reclaimed Ashkandi, Greatsword of the Brotherhood
(63540, 59117, 0, 1, 1, 1, 1), -- Jumbotron Power Belt
(63540, 59118, 0, 1, 1, 1, 1), -- Electron Inductor Coils
(63540, 59119, 0, 1, 1, 1, 1), -- Voltage Source Chestguard
(63540, 59120, 0, 1, 1, 1, 1), -- Poison Protocol Pauldrons
(63540, 59121, 0, 1, 1, 1, 1), -- Lightning Conductor Band
(63540, 59122, 0, 1, 1, 1, 1), -- Organic Lifeform Inverter
(63540, 59216, 0, 1, 1, 1, 1), -- Life Force Chargers
(63540, 59217, 0, 1, 1, 1, 1), -- X-Tron Duct Tape
(63540, 59218, 0, 1, 1, 1, 1), -- Passive Resistor Spaulders
(63540, 59219, 0, 1, 1, 1, 1), -- Power Generator Hood
(63540, 59220, 0, 1, 1, 1, 1), -- Security Measure Alpha
(63540, 63540, 0, 1, 1, 1, 1), -- Circuit Design Breastplate
(63684, 63684, 34, 1, 1, 1, 1), -- Helm of the Forlorn Protector
(63684, 63682, 33, 1, 1, 1, 1), -- Helm of the Forlorn Vanquisher
(63684, 63683, 33, 1, 1, 1, 1), -- Helm of the Forlorn Conqueror
(65000, 65000, 34, 1, 1, 1, 1), -- Crown of the Forlorn Protector
(65000, 65002, 33, 1, 1, 1, 1), -- Crown of the Forlorn Vanquisher
(65000, 65001, 33, 1, 1, 1, 1), -- Crown of the Forlorn Conqueror
(65017, 65017, 7.6, 1, 1, 1, 1), -- Andoros, Fist of the Dragon King
(65017, 65018, 7.7, 1, 1, 1, 1), -- Shadow of Dread
(65017, 65026, 7.7, 1, 1, 1, 1), -- Prestor's Talisman of Machination
(65017, 65043, 7.7, 1, 1, 1, 1), -- Mantle of Nefarius
(65017, 65019, 7.7, 1, 1, 1, 1), -- Shadowblaze Robes
(65017, 65023, 7.7, 1, 1, 1, 1), -- Akmin-Kurai, Dominion's Shield
(65017, 65025, 7.7, 1, 1, 1, 1), -- Rage of Ages
(65017, 65074, 7.7, 1, 1, 1, 1), -- Spaulders of the Scarred Lady
(65017, 65024, 7.7, 1, 1, 1, 1), -- Crul'korak, the Lightning's Arc
(65017, 65022, 7.7, 1, 1, 1, 1), -- Belt of the Blackhand
(65017, 65027, 7.7, 1, 1, 1, 1), -- Pauldrons of the Apocalypse
(65017, 65057, 7.7, 1, 1, 1, 1), -- Belt of the Nightmare
(65017, 65003, 7.7, 1, 1, 1, 1), -- Reclaimed Ashkandi, Greatsword of the Brotherhood
(65035, 65039, 8.35, 1, 1, 1, 1), -- Aberration's Leggings
(65035, 65030, 8.35, 1, 1, 1, 1), -- Leggings of Consuming Flames
(65035, 65036, 8.35, 1, 1, 1, 1), -- Mace of Acrid Death
(65035, 65029, 8.35, 1, 1, 1, 1), -- Jar of Ancient Remedies
(65035, 65031, 8.35, 1, 1, 1, 1), -- Flash Freeze Gauntlets
(65035, 65037, 8.35, 1, 1, 1, 1), -- Tunic of Failed Experiments
(65035, 65035, 8.15, 1, 1, 1, 1), -- Cloak of Biting Chill
(65035, 65034, 8.35, 1, 1, 1, 1), -- Belt of Arcane Storms
(65035, 65033, 8.35, 1, 1, 1, 1), -- Treads of Flawless Creation
(65035, 65040, 8.35, 1, 1, 1, 1), -- Belt of Absolute Zero
(65035, 65032, 8.35, 1, 1, 1, 1), -- Legwraps of the Greatest Son
(65035, 65038, 8.35, 1, 1, 1, 1), -- Dragon Bone Warhelm
(65041, 65042, 8.35, 1, 1, 1, 1), -- Breastplate of Avenging Flame
(65041, 65046, 8.35, 1, 1, 1, 1), -- Lifecycle Waistguard
(65041, 65051, 8.35, 1, 1, 1, 1), -- Molten Tantrum Boots
(65041, 65047, 8.35, 1, 1, 1, 1), -- Lava Spine
(65041, 65045, 8.35, 1, 1, 1, 1), -- Scorched Wormling Vest
(65041, 65050, 8.35, 1, 1, 1, 1), -- Parasitic Bands
(65041, 65049, 8.35, 1, 1, 1, 1), -- Leggings of Lethal Force
(65041, 65044, 8.35, 1, 1, 1, 1), -- Flame Pillar Leggings
(65041, 65048, 8.35, 1, 1, 1, 1), -- Symbiotic Worm
(65041, 65020, 8.35, 1, 1, 1, 1), -- Crown of Burning Waters
(65041, 65007, 8.35, 1, 1, 1, 1), -- Akirus the Worm-Breaker
(65041, 65041, 8.15, 1, 1, 1, 1), -- Incineratus
(65053, 65062, 8.35, 1, 1, 1, 1), -- Battleplate of Ancient Kings
(65053, 65063, 8.35, 1, 1, 1, 1), -- Boots of Vertigo
(65053, 65054, 8.35, 1, 1, 1, 1), -- Mantle of Roaring Flames
(65053, 65059, 8.35, 1, 1, 1, 1), -- Ironstar Amulet
(65053, 65056, 8.35, 1, 1, 1, 1), -- Bracers of the Burningeye
(65053, 65066, 8.35, 1, 1, 1, 1), -- Helm of the Blind Seer
(65053, 65055, 8.35, 1, 1, 1, 1), -- Gloves of Cacophony
(65053, 65052, 8.35, 1, 1, 1, 1), -- Kingdom's Heart
(65053, 65061, 8.35, 1, 1, 1, 1), -- Legguards of the Unseeing
(65053, 65060, 8.35, 1, 1, 1, 1), -- Sark of the Unwatched
(65053, 65058, 8.35, 1, 1, 1, 1), -- Themios the Darkbringer
(65053, 65053, 8.15, 1, 1, 1, 1), -- Bell of Enraging Resonance
(65072, 65070, 8.35, 1, 1, 1, 1), -- Bile-O-Tron Nut
(65072, 65065, 8.35, 1, 1, 1, 1), -- Brackish Gloves
(65072, 65064, 8.35, 1, 1, 1, 1), -- Finkle's Mixer Upper
(65072, 65068, 8.35, 1, 1, 1, 1), -- Chaos Beast Bracers
(65072, 65071, 8.35, 1, 1, 1, 1), -- Plated Fists of Provocation
(65072, 65028, 8.35, 1, 1, 1, 1), -- Chimaeron Armguards
(65072, 65067, 8.35, 1, 1, 1, 1), -- Burden of Mortality
(65072, 65075, 8.35, 1, 1, 1, 1), -- Massacre Treads
(65072, 65021, 8.35, 1, 1, 1, 1), -- Manacles of the Sleeping Beast
(65072, 65073, 8.35, 1, 1, 1, 1), -- Double Attack Handguards
(65072, 65069, 8.35, 1, 1, 1, 1), -- Einhorn's Galoshes
(65072, 65072, 8.15, 1, 1, 1, 1), -- Heart of Rage
(65082, 65004, 8.35, 1, 1, 1, 1), -- Circuit Design Breastplate
(65082, 65078, 8.35, 1, 1, 1, 1), -- Passive Resistor Spaulders
(65082, 65077, 8.35, 1, 1, 1, 1), -- Power Generator Hood
(65082, 65079, 8.35, 1, 1, 1, 1), -- X-Tron Duct Tape
(65082, 65080, 8.35, 1, 1, 1, 1), -- Life Force Chargers
(65082, 65076, 8.35, 1, 1, 1, 1), -- Security Measure Alpha
(65082, 65086, 8.35, 1, 1, 1, 1), -- Jumbotron Power Belt
(65082, 65085, 8.35, 1, 1, 1, 1), -- Electron Inductor Coils
(65082, 65081, 8.35, 1, 1, 1, 1), -- Organic Lifeform Inverter
(65082, 65083, 8.35, 1, 1, 1, 1), -- Poison Protocol Pauldrons
(65082, 65084, 8.35, 1, 1, 1, 1), -- Voltage Source Chestguard
(65082, 65082, 8.15, 1, 1, 1, 1), -- Lightning Conductor Band
(67426, 67426, 34, 1, 1, 1, 1), -- Leggings of the Forlorn Vanquisher
(67426, 67427, 33, 1, 1, 1, 1), -- Leggings of the Forlorn Protector
(67426, 67428, 33, 1, 1, 1, 1), -- Leggings of the Forlorn Conqueror
(67429, 67429, 34, 1, 1, 1, 1), -- Gauntlets of the Forlorn Conqueror
(67429, 67430, 33, 1, 1, 1, 1), -- Gauntlets of the Forlorn Protector
(67429, 67431, 33, 1, 1, 1, 1), -- Gauntlets of the Forlorn Vanquisher
(67430, 67429, 33, 1, 1, 1, 1), -- Gauntlets of the Forlorn Conqueror
(67430, 67431, 33, 1, 1, 1, 1), -- Gauntlets of the Forlorn Vanquisher
(67430, 67430, 34, 1, 1, 1, 1); -- Gauntlets of the Forlorn Protector
