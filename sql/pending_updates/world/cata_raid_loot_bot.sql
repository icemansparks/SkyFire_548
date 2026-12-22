-- The bosses of the Bastion of Twilight drop their 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- Cho'gall, Ignacious, Feludius, Arion, Terrastra, Elementium Monstrosity, Halfus Wyrmbreaker, Sinestra, Valiona, Theralion
-- had templates for the harder modes that nothing pointed to: level 1, friendly and without flags. They are linked here.
-- These templates take level, faction, flags, speeds and attack times from the normal template; movement type, immunities and
-- damage are the source's for the mode. Their health was right already.
-- Elementium Monstrosity: no spawn, so the earlier updates for these raids left out the normal template; it gets its source values too.
-- Sinestra exists in heroic mode only: 10-man heroic loads her normal template, 25-man heroic falls back to `difficulty_entry_1`.
-- Elementium Monstrosity comes with a boss script.

UPDATE `creature_template` SET `difficulty_entry_1` = 50131, `difficulty_entry_2` = 50132, `difficulty_entry_3` = 50133 WHERE `entry` = 43324; -- Cho'gall
UPDATE `creature_template` SET `difficulty_entry_1` = 49615, `difficulty_entry_2` = 49616, `difficulty_entry_3` = 49617 WHERE `entry` = 43686; -- Ignacious
UPDATE `creature_template` SET `difficulty_entry_1` = 49612, `difficulty_entry_2` = 49613, `difficulty_entry_3` = 49614 WHERE `entry` = 43687; -- Feludius
UPDATE `creature_template` SET `difficulty_entry_1` = 49606, `difficulty_entry_2` = 49607, `difficulty_entry_3` = 49608 WHERE `entry` = 43688; -- Arion
UPDATE `creature_template` SET `difficulty_entry_1` = 49609, `difficulty_entry_2` = 49610, `difficulty_entry_3` = 49611 WHERE `entry` = 43689; -- Terrastra
UPDATE `creature_template` SET `difficulty_entry_1` = 49619, `difficulty_entry_2` = 49620, `difficulty_entry_3` = 49621 WHERE `entry` = 43735; -- Elementium Monstrosity
UPDATE `creature_template` SET `difficulty_entry_1` = 46209, `difficulty_entry_2` = 46210, `difficulty_entry_3` = 46211 WHERE `entry` = 44600; -- Halfus Wyrmbreaker
UPDATE `creature_template` SET `difficulty_entry_1` = 49744 WHERE `entry` = 45213; -- Sinestra
UPDATE `creature_template` SET `difficulty_entry_1` = 49897, `difficulty_entry_2` = 49898, `difficulty_entry_3` = 49899 WHERE `entry` = 45992; -- Valiona
UPDATE `creature_template` SET `difficulty_entry_1` = 49903, `difficulty_entry_2` = 49904, `difficulty_entry_3` = 49905 WHERE `entry` = 45993; -- Theralion

UPDATE `creature_template` SET `exp` = 3, `InhabitType` = 5, `mechanic_immune_mask` = 617299967, `mindmg` = 411, `maxdmg` = 616, `attackpower` = 154, `dmg_multiplier` = 125 WHERE `entry` = 43735; -- Elementium Monstrosity

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = 3, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_class` = n.`unit_class`,
    d.`unit_flags` = n.`unit_flags`, d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`,
    d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`
WHERE n.`entry` IN (43324, 43686, 43687, 43688, 43689, 43735, 44600, 45213, 45992, 45993);

UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 105.4 WHERE `entry` IN (50131);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 125 WHERE `entry` IN (50132, 50133, 49616, 49617, 49613, 49614, 49607, 49608, 49610, 49611);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 102.2 WHERE `entry` IN (49615, 49612, 49606, 49609);
UPDATE `creature_template` SET `InhabitType` = 5, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 95 WHERE `entry` IN (49619);
UPDATE `creature_template` SET `InhabitType` = 5, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 125 WHERE `entry` IN (49620, 49621);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 97 WHERE `entry` IN (46209);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 110 WHERE `entry` IN (46210, 46211);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 125 WHERE `entry` IN (49744, 49898, 49899);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 95 WHERE `entry` IN (49897);
UPDATE `creature_template` SET `InhabitType` = 7, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 95 WHERE `entry` IN (49903);
UPDATE `creature_template` SET `InhabitType` = 7, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 125 WHERE `entry` IN (49904, 49905);

UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (43324, 50131, 50132, 50133, 43687, 49612, 49613, 49614, 43735, 49619, 49620, 49621, 44600, 46209, 46210, 46211, 45213, 49744, 45992, 49897, 49898, 49899, 45993, 49903, 49904, 49905);
UPDATE `creature_template` SET `mingold` = 2635676, `maxgold` = 2635676 WHERE `entry` IN (43324, 50131, 50132, 50133);
UPDATE `creature_template` SET `mingold` = 2784316, `maxgold` = 2784316 WHERE `entry` IN (43735, 49619, 49620, 49621);
UPDATE `creature_template` SET `mingold` = 3778993, `maxgold` = 3778993 WHERE `entry` IN (44600, 46209, 46210, 46211);
UPDATE `creature_template` SET `mingold` = 1591793, `maxgold` = 1591793 WHERE `entry` IN (45992, 49897, 49898, 49899);
UPDATE `creature_template` SET `mingold` = 1518004, `maxgold` = 1518004 WHERE `entry` IN (45993, 49903, 49904, 49905);

DELETE FROM `creature_loot_template` WHERE `entry` IN (43324, 50131, 50132, 50133, 43687, 49612, 49613, 49614, 43735, 49619, 49620, 49621, 44600, 46209, 46210, 46211, 45213, 49744, 45992, 49897, 49898, 49899, 45993, 49903, 49904, 49905);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(50131, 59330, 100, 1, 0, -59330, 5), -- 5 rolls on list 59330
(50131, 64314, 100, 1, 0, -64314, 3), -- 3 rolls on list 64314
(50132, 65089, 100, 1, 1, -65089, 1), -- one roll on list 65089
(50132, 65145, 100, 1, 0, -65145, 1), -- one roll on list 65145
(50133, 65089, 100, 1, 1, -65089, 3), -- 3 rolls on list 65089
(50133, 65145, 100, 1, 0, -65145, 2), -- 2 rolls on list 65145
(43687, 59507, 100, 1, 0, -59507, 2), -- 2 rolls on list 59507
(49612, 59507, 100, 1, 0, -59507, 5), -- 5 rolls on list 59507
(49613, 65117, 100, 1, 0, -65117, 2), -- 2 rolls on list 65117
(49614, 65117, 100, 1, 0, -65117, 5), -- 5 rolls on list 65117
(49619, 59507, 100, 1, 0, -59507, 5), -- 5 rolls on list 59507
(49620, 65117, 100, 1, 0, -65117, 2), -- 2 rolls on list 65117
(49621, 65117, 100, 1, 0, -65117, 6), -- 6 rolls on list 65117
(46209, 59483, 100, 1, 0, -59483, 5), -- 5 rolls on list 59483
(46210, 65134, 100, 1, 0, -65134, 1), -- one roll on list 65134
(46210, 67424, 100, 1, 1, -67424, 1), -- one roll on list 67424
(46211, 65134, 100, 1, 0, -65134, 2), -- 2 rolls on list 65134
(46211, 67424, 100, 1, 1, -67424, 3), -- 3 rolls on list 67424
(45213, 60227, 100, 1, 0, -60227, 2), -- 2 rolls on list 60227
(49744, 60227, 100, 1, 0, -60227, 5), -- 5 rolls on list 60227
(49897, 59512, 100, 1, 0, -59512, 5), -- 5 rolls on list 59512
(49898, 65107, 100, 1, 0, -65107, 2), -- 2 rolls on list 65107
(49899, 65107, 100, 1, 0, -65107, 5), -- 5 rolls on list 65107
(49903, 59512, 100, 1, 0, -59512, 5), -- 5 rolls on list 59512
(49904, 65112, 100, 1, 0, -65112, 2), -- 2 rolls on list 65112
(49905, 65112, 100, 1, 0, -65112, 6), -- 6 rolls on list 65112
(43324, 59330, 0, 1, 1, 1, 1), -- Shalug'doom, the Axe of Unmaking
(43324, 59485, 0, 1, 3, 1, 1), -- Coil of Ten-Thousand Screams
(43324, 59486, 0, 1, 1, 1, 1), -- Battleplate of the Apocalypse
(43324, 59487, 0, 1, 3, 1, 1), -- Helm of Maddening Whispers
(43324, 59490, 0, 1, 1, 1, 1), -- Membrane of C'Thun
(43324, 59494, 0, 1, 3, 1, 1), -- "Uhn'agh Fash, the Darkest Betrayal"
(43324, 59495, 0, 1, 1, 1, 1), -- Treads of Hideous Transformation
(43324, 59497, 0, 1, 3, 1, 1), -- Shackles of the End of Days
(43324, 59498, 0, 1, 1, 1, 1), -- Hands of the Twilight Council
(43324, 59499, 0, 1, 3, 1, 1), -- Kilt of the Forgotten Battle
(43324, 59500, 0, 1, 1, 1, 1), -- Fall of Mortality
(43324, 59501, 0, 1, 3, 1, 1), -- Signet of the Fifth Circle
(43324, 63680, 0, 1, 1, 1, 1), -- Twilight's Hammer
(43324, 64314, 0, 1, 2, 1, 1), -- Mantle of the Forlorn Vanquisher
(43324, 64315, 0, 1, 2, 1, 1), -- Mantle of the Forlorn Conqueror
(43324, 64316, 0, 1, 2, 1, 1), -- Mantle of the Forlorn Protector
(43735, 59502, 0, 1, 1, 1, 1), -- Dispersing Belt
(43735, 59503, 0, 1, 1, 1, 1), -- Terrastra's Legguards
(43735, 59504, 0, 1, 1, 1, 1), -- Arion's Crown
(43735, 59505, 0, 1, 1, 1, 1), -- Gravitational Pull
(43735, 59506, 0, 1, 1, 1, 1), -- Crushing Weight
(43735, 59507, 0, 1, 1, 1, 1), -- Glittering Epidermis
(43735, 59508, 0, 1, 1, 1, 1), -- Treads of Liquid Ice
(43735, 59509, 0, 1, 1, 1, 1), -- Glaciated Helm
(43735, 59510, 0, 1, 1, 1, 1), -- Feludius' Mantle
(43735, 59511, 0, 1, 1, 1, 1), -- Hydrolance Gloves
(43735, 59513, 0, 1, 1, 1, 1), -- Scepter of Ice
(43735, 59514, 0, 1, 1, 1, 1), -- Heart of Ignacious
(44600, 59469, 0, 1, 1, 1, 1), -- Storm Rider's Boots
(44600, 59470, 0, 1, 2, 1, 1), -- Bracers of Impossible Strength
(44600, 59471, 0, 1, 1, 1, 1), -- Pauldrons of the Great Ettin
(44600, 59472, 0, 1, 2, 1, 1), -- Proto-Handler's Gauntlets
(44600, 59473, 0, 1, 1, 1, 1), -- Essence of the Cyclone
(44600, 59474, 0, 1, 2, 1, 1), -- Malevolence
(44600, 59475, 0, 1, 1, 1, 1), -- Bracers of the Bronze Flight
(44600, 59476, 0, 1, 2, 1, 1), -- Legguards of the Emerald Brood
(44600, 59481, 0, 1, 1, 1, 1), -- Helm of the Nether Scion
(44600, 59482, 0, 1, 2, 1, 1), -- Robes of the Burning Acolyte
(44600, 59483, 0, 1, 1, 1, 1), -- Wyrmbreaker's Amulet
(44600, 59484, 0, 1, 2, 1, 1), -- Book of Binding Will
(46209, 71716, 5, 1, 0, 1, 1), -- Soothsayer's Runes
(45992, 59515, 0, 1, 1, 1, 1), -- Vial of Stolen Memories
(45992, 59517, 0, 1, 1, 1, 1), -- Necklace of Strife
(45992, 59518, 0, 1, 1, 1, 1), -- Ring of Rivalry
(45992, 63531, 0, 1, 1, 1, 1), -- Daybreaker Helm
(45992, 63532, 0, 1, 1, 1, 1), -- Dragonheart Piercer
(45992, 63533, 0, 1, 1, 1, 1), -- Fang of Twilight
(45993, 59512, 0, 1, 1, 1, 1), -- Valiona's Medallion
(45993, 59516, 0, 1, 1, 1, 1), -- Drape of the Twins
(45993, 59519, 0, 1, 1, 1, 1), -- Theralion's Mirror
(45993, 63534, 0, 1, 1, 1, 1), -- Helm of Eldritch Authority
(45993, 63535, 0, 1, 1, 1, 1), -- Waistguard of Hatred
(45993, 63536, 0, 1, 1, 1, 1); -- Blade of the Witching Hour

DELETE FROM `reference_loot_template` WHERE `entry` IN (59330, 59483, 59507, 59512, 60227, 64314, 65089, 65107, 65112, 65117, 65134, 65145, 67424);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(59330, 59330, 7.69, 1, 1, 1, 1), -- Shalug'doom, the Axe of Unmaking
(59330, 59485, 7.69, 1, 1, 1, 1), -- Coil of Ten-Thousand Screams
(59330, 59486, 7.69, 1, 1, 1, 1), -- Battleplate of the Apocalypse
(59330, 59487, 7.69, 1, 1, 1, 1), -- Helm of Maddening Whispers
(59330, 59490, 7.69, 1, 1, 1, 1), -- Membrane of C'Thun
(59330, 59494, 7.69, 1, 1, 1, 1), -- "Uhn'agh Fash, the Darkest Betrayal"
(59330, 59495, 7.69, 1, 1, 1, 1), -- Treads of Hideous Transformation
(59330, 59497, 7.69, 1, 1, 1, 1), -- Shackles of the End of Days
(59330, 59498, 7.69, 1, 1, 1, 1), -- Hands of the Twilight Council
(59330, 59499, 7.69, 1, 1, 1, 1), -- Kilt of the Forgotten Battle
(59330, 59500, 7.69, 1, 1, 1, 1), -- Fall of Mortality
(59330, 59501, 7.69, 1, 1, 1, 1), -- Signet of the Fifth Circle
(59330, 63680, 7.72, 1, 1, 1, 1), -- Twilight's Hammer
(59483, 59469, 8.3, 1, 1, 1, 1), -- Storm Rider's Boots
(59483, 59470, 8.3, 1, 1, 1, 1), -- Bracers of Impossible Strength
(59483, 59471, 8.3, 1, 1, 1, 1), -- Pauldrons of the Great Ettin
(59483, 59472, 8.3, 1, 1, 1, 1), -- Proto-Handler's Gauntlets
(59483, 59473, 8.3, 1, 1, 1, 1), -- Essence of the Cyclone
(59483, 59474, 8.3, 1, 1, 1, 1), -- Malevolence
(59483, 59475, 8.3, 1, 1, 1, 1), -- Bracers of the Bronze Flight
(59483, 59476, 8.3, 1, 1, 1, 1), -- Legguards of the Emerald Brood
(59483, 59481, 8.3, 1, 1, 1, 1), -- Helm of the Nether Scion
(59483, 59482, 8.3, 1, 1, 1, 1), -- Robes of the Burning Acolyte
(59483, 59483, 8.3, 1, 1, 1, 1), -- Wyrmbreaker's Amulet
(59483, 59484, 8.7, 1, 1, 1, 1), -- Book of Binding Will
(59507, 59505, 8.7, 1, 1, 1, 1), -- Gravitational Pull
(59507, 59506, 8.3, 1, 1, 1, 1), -- Crushing Weight
(59507, 59513, 8.3, 1, 1, 1, 1), -- Scepter of Ice
(59507, 59514, 8.3, 1, 1, 1, 1), -- Heart of Ignacious
(59507, 59502, 8.3, 1, 1, 1, 1), -- Dispersing Belt
(59507, 59509, 8.3, 1, 1, 1, 1), -- Glaciated Helm
(59507, 59503, 8.3, 1, 1, 1, 1), -- Terrastra's Legguards
(59507, 59510, 8.3, 1, 1, 1, 1), -- Feludius' Mantle
(59507, 59504, 8.3, 1, 1, 1, 1), -- Arion's Crown
(59507, 59511, 8.3, 1, 1, 1, 1), -- Hydrolance Gloves
(59507, 59508, 8.3, 1, 1, 1, 1), -- Treads of Liquid Ice
(59507, 59507, 8.3, 1, 1, 1, 1), -- Glittering Epidermis
(59512, 59512, 8.3, 1, 1, 1, 1), -- Valiona's Medallion
(59512, 59515, 8.3, 1, 1, 1, 1), -- Vial of Stolen Memories
(59512, 59516, 8.3, 1, 1, 1, 1), -- Drape of the Twins
(59512, 59517, 8.3, 1, 1, 1, 1), -- Necklace of Strife
(59512, 59518, 8.3, 1, 1, 1, 1), -- Ring of Rivalry
(59512, 59519, 8.3, 1, 1, 1, 1), -- Theralion's Mirror
(59512, 63531, 8.3, 1, 1, 1, 1), -- Daybreaker Helm
(59512, 63532, 8.3, 1, 1, 1, 1), -- Dragonheart Piercer
(59512, 63533, 8.3, 1, 1, 1, 1), -- Fang of Twilight
(59512, 63534, 8.3, 1, 1, 1, 1), -- Helm of Eldritch Authority
(59512, 63535, 8.3, 1, 1, 1, 1), -- Waistguard of Hatred
(59512, 63536, 8.7, 1, 1, 1, 1), -- Blade of the Witching Hour
(60227, 60227, 7.6, 1, 1, 1, 1), -- Caelestrasz's Will
(60227, 60237, 7.7, 1, 1, 1, 1), -- Crown of the Twilight Queen
(60227, 60232, 7.7, 1, 1, 1, 1), -- Shroud of Endless Grief
(60227, 60228, 7.7, 1, 1, 1, 1), -- Bracers of the Mat'redor
(60227, 60238, 7.7, 1, 1, 1, 1), -- Bracers of the Dark Mother
(60227, 60234, 7.7, 1, 1, 1, 1), -- Bindings of Bleak Betrayal
(60227, 60233, 7.7, 1, 1, 1, 1), -- Shard of Woe
(60227, 60226, 7.7, 1, 1, 1, 1), -- Dargonax's Signet
(60227, 60229, 7.7, 1, 1, 1, 1), -- War-Torn Crushers
(60227, 60231, 7.7, 1, 1, 1, 1), -- Belt of the Fallen Brood
(60227, 60235, 7.7, 1, 1, 1, 1), -- Boots of Az'galada
(60227, 60236, 7.7, 1, 1, 1, 1), -- Nightmare Rider's Boots
(60227, 60230, 7.7, 1, 1, 1, 1), -- Twilight Scale Leggings
(64314, 64314, 33, 1, 1, 1, 1), -- Mantle of the Forlorn Vanquisher
(64314, 64315, 33, 1, 1, 1, 1), -- Mantle of the Forlorn Conqueror
(64314, 64316, 34, 1, 1, 1, 1), -- Mantle of the Forlorn Protector
(65089, 65089, 34, 1, 1, 1, 1), -- Shoulders of the Forlorn Vanquisher
(65089, 65087, 33, 1, 1, 1, 1), -- Shoulders of the Forlorn Protector
(65089, 65088, 33, 1, 1, 1, 1), -- Shoulders of the Forlorn Conqueror
(65107, 65093, 8.35, 1, 1, 1, 1), -- Helm of Eldritch Authority
(65107, 65108, 8.35, 1, 1, 1, 1), -- Drape of the Twins
(65107, 65112, 8.35, 1, 1, 1, 1), -- Valiona's Medallion
(65107, 65091, 8.35, 1, 1, 1, 1), -- Blade of the Witching Hour
(65107, 65105, 8.35, 1, 1, 1, 1), -- Theralion's Mirror
(65107, 65092, 8.35, 1, 1, 1, 1), -- Waistguard of Hatred
(65107, 65096, 8.35, 1, 1, 1, 1), -- Daybreaker Helm
(65107, 65094, 8.35, 1, 1, 1, 1), -- Fang of Twilight
(65107, 65109, 8.35, 1, 1, 1, 1), -- Vial of Stolen Memories
(65107, 65095, 8.35, 1, 1, 1, 1), -- Dragonheart Piercer
(65107, 65106, 8.35, 1, 1, 1, 1), -- Ring of Rivalry
(65107, 65107, 8.15, 1, 1, 1, 1), -- Necklace of Strife
(65112, 65091, 0, 1, 1, 1, 1), -- Blade of the Witching Hour
(65112, 65092, 0, 1, 1, 1, 1), -- Waistguard of Hatred
(65112, 65093, 0, 1, 1, 1, 1), -- Helm of Eldritch Authority
(65112, 65094, 0, 1, 1, 1, 1), -- Fang of Twilight
(65112, 65095, 0, 1, 1, 1, 1), -- Dragonheart Piercer
(65112, 65096, 0, 1, 1, 1, 1), -- Daybreaker Helm
(65112, 65105, 0, 1, 1, 1, 1), -- Theralion's Mirror
(65112, 65106, 0, 1, 1, 1, 1), -- Ring of Rivalry
(65112, 65107, 0, 1, 1, 1, 1), -- Necklace of Strife
(65112, 65108, 0, 1, 1, 1, 1), -- Drape of the Twins
(65112, 65109, 0, 1, 1, 1, 1), -- Vial of Stolen Memories
(65112, 65112, 0, 1, 1, 1, 1), -- Valiona's Medallion
(65117, 65119, 8.35, 1, 1, 1, 1), -- Gravitational Pull
(65117, 65118, 8.35, 1, 1, 1, 1), -- Crushing Weight
(65117, 65111, 8.35, 1, 1, 1, 1), -- Scepter of Ice
(65117, 65110, 8.35, 1, 1, 1, 1), -- Heart of Ignacious
(65117, 65122, 8.35, 1, 1, 1, 1), -- Dispersing Belt
(65117, 65115, 8.35, 1, 1, 1, 1), -- Glaciated Helm
(65117, 65121, 8.35, 1, 1, 1, 1), -- Terrastra's Legguards
(65117, 65114, 8.35, 1, 1, 1, 1), -- Feludius' Mantle
(65117, 65120, 8.35, 1, 1, 1, 1), -- Arion's Crown
(65117, 65113, 8.35, 1, 1, 1, 1), -- Hydrolance Gloves
(65117, 65116, 8.35, 1, 1, 1, 1), -- Treads of Liquid Ice
(65117, 65117, 8.15, 1, 1, 1, 1), -- Glittering Epidermis
(65134, 65143, 8.35, 1, 1, 1, 1), -- Bracers of Impossible Strength
(65134, 65136, 8.35, 1, 1, 1, 1), -- Helm of the Nether Scion
(65134, 65135, 8.35, 1, 1, 1, 1), -- Robes of the Burning Acolyte
(65134, 65137, 8.35, 1, 1, 1, 1), -- Legguards of the Emerald Brood
(65134, 65142, 8.35, 1, 1, 1, 1), -- Pauldrons of the Great Ettin
(65134, 65144, 8.35, 1, 1, 1, 1), -- Storm Rider's Boots
(65134, 65139, 8.35, 1, 1, 1, 1), -- Malevolence
(65134, 65141, 8.35, 1, 1, 1, 1), -- Proto-Handler's Gauntlets
(65134, 65138, 8.35, 1, 1, 1, 1), -- Bracers of the Bronze Flight
(65134, 65133, 8.35, 1, 1, 1, 1), -- Book of Binding Will
(65134, 65140, 8.35, 1, 1, 1, 1), -- Essence of the Cyclone
(65134, 65134, 8.15, 1, 1, 1, 1), -- Wyrmbreaker's Amulet
(65145, 65145, 7.6, 1, 1, 1, 1), -- Shalug'doom, the Axe of Unmaking
(65145, 65123, 7.7, 1, 1, 1, 1), -- Signet of the Fifth Circle
(65145, 65090, 7.7, 1, 1, 1, 1), -- Twilight's Hammer
(65145, 65132, 7.7, 1, 1, 1, 1), -- Coil of Ten-Thousand Screams
(65145, 65129, 7.7, 1, 1, 1, 1), -- Membrane of C'Thun
(65145, 65124, 7.7, 1, 1, 1, 1), -- Fall of Mortality
(65145, 65130, 7.7, 1, 1, 1, 1), -- Helm of Maddening Whispers
(65145, 65126, 7.7, 1, 1, 1, 1), -- Hands of the Twilight Council
(65145, 68600, 7.7, 1, 1, 1, 1), -- Uhn'agh Fash, the Darkest Betrayal
(65145, 65128, 7.7, 1, 1, 1, 1), -- Treads of Hideous Transformation
(65145, 65131, 7.7, 1, 1, 1, 1), -- Battleplate of the Apocalypse
(65145, 65127, 7.7, 1, 1, 1, 1), -- Shackles of the End of Days
(65145, 65125, 7.7, 1, 1, 1, 1), -- Kilt of the Forgotten Battle
(67424, 67425, 33, 1, 1, 1, 1), -- Chest of the Forlorn Vanquisher
(67424, 67423, 33, 1, 1, 1, 1), -- Chest of the Forlorn Conqueror
(67424, 67424, 34, 1, 1, 1, 1); -- Chest of the Forlorn Protector
