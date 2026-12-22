-- The bosses and caches of Dragon Soul from Hagara on drop their 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- The templates for the harder modes of Warmaster Blackhorn were linked, but level 1, friendly and without flags.
-- These templates take level, faction, flags, speeds and attack times from the normal template; movement type, immunities and
-- damage are the source's for the mode. Their health was right already.
-- Warmaster Blackhorn: no spawn, so the earlier updates for these raids left out the normal template; it gets its source values too.

UPDATE `creature_template` SET `exp` = 3, `InhabitType` = 3, `mechanic_immune_mask` = 617298815, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 154, `dmg_multiplier` = 135 WHERE `entry` = 56427; -- Warmaster Blackhorn

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = 3, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_class` = n.`unit_class`,
    d.`unit_flags` = n.`unit_flags`, d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`,
    d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`
WHERE n.`entry` IN (56427);

UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617298815, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 135 WHERE `entry` IN (57699);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617298815, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 155 WHERE `entry` IN (57847, 57848);
-- 209895, 209897, 210163, 210218 and 210220 are the caches and the Elementium Fragment of the raid modes that had no list.
-- The raid finder ones (210079, 210221, 210222) stay empty: raid finder loot is personal, and the source has no list for them.

UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (55689, 57462, 57955, 57956, 56427, 57699, 57847, 57848);
UPDATE `creature_template` SET `mingold` = 6880500, `maxgold` = 6880500 WHERE `entry` IN (55689, 57462, 57955, 57956);
UPDATE `creature_template` SET `mingold` = 7134013, `maxgold` = 7134013 WHERE `entry` IN (56427, 57699, 57847, 57848);
UPDATE `gameobject_template` SET `data1` = `entry` WHERE `entry` IN (209895, 209897, 210163, 210218, 210220);

DELETE FROM `creature_loot_template` WHERE `entry` IN (55689, 57462, 57955, 57956, 56427, 57699, 57847, 57848);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(55689, 74246, -100, 1, 0, 1, 1), -- Cryptomancer's Decoder Ring
(55689, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(57462, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(57955, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(57956, 77952, -100, 1, 0, 2, 4), -- Elementium Gem Cluster
(56427, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(57699, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(57847, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(57848, 77952, -100, 1, 0, 2, 4), -- Elementium Gem Cluster
(57462, 78012, 100, 1, 0, -78012, 4), -- 4 rolls on list 78012
(57462, 78170, 100, 1, 0, -78170, 2), -- 2 rolls on list 78170
(57955, 78419, 100, 1, 0, -78419, 1), -- one roll on list 78419
(57955, 78861, 100, 1, 0, -78861, 1), -- one roll on list 78861
(57956, 78419, 100, 1, 0, -78419, 4), -- 4 rolls on list 78419
(57956, 78861, 100, 1, 0, -78861, 2), -- 2 rolls on list 78861
(57699, 77202, 100, 1, 0, -77202, 4), -- 4 rolls on list 77202
(57699, 78172, 100, 1, 0, -78172, 2), -- 2 rolls on list 78172
(57847, 77993, 100, 1, 0, -77993, 1), -- one roll on list 77993
(57847, 78852, 100, 1, 0, -78852, 1), -- one roll on list 78852
(57848, 77993, 100, 1, 0, -77993, 4), -- 4 rolls on list 77993
(57848, 78852, 100, 1, 0, -78852, 2), -- 2 rolls on list 78852
(55689, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(55689, 77207, 0, 1, 1, 1, 1), -- Vial of Shadows
(55689, 77208, 0, 1, 2, 1, 1), -- Cunning of the Cruel
(55689, 77209, 0, 1, 1, 1, 1), -- Windward Heart
(55689, 77210, 0, 1, 2, 1, 1), -- Bone-Link Fetish
(55689, 77211, 0, 1, 1, 1, 1), -- Indomitable Pride
(55689, 77220, 0, 1, 2, 1, 1), -- Electrowing Dagger
(55689, 77221, 0, 1, 1, 1, 1), -- Lightning Rod
(55689, 77228, 0, 1, 2, 1, 1), -- Infinite Loop
(55689, 77229, 0, 1, 1, 1, 1), -- Signet of Suturing
(55689, 77230, 0, 1, 2, 1, 1), -- Breathstealer Band
(55689, 77231, 0, 1, 1, 1, 1), -- Seal of Primordial Shadow
(55689, 77232, 0, 1, 2, 1, 1), -- Hardheart Ring
(55689, 77248, 0, 1, 1, 1, 1), -- Girdle of the Grotesque
(55689, 77249, 0, 1, 2, 1, 1), -- Bracers of the Banished
(55689, 77250, 0, 1, 1, 1, 1), -- Runescriven Demon Collar
(55689, 77251, 0, 1, 2, 1, 1), -- Treads of Dormant Dreams
(55689, 78011, 0, 1, 1, 1, 1), -- Signet of Grasping Mouths
(55689, 78012, 0, 1, 2, 1, 1), -- Ring of the Riven
(55689, 78170, 0, 1, 5, 1, 1), -- Shoulders of the Corrupted Vanquisher
(55689, 78175, 0, 1, 5, 1, 1), -- Shoulders of the Corrupted Protector
(55689, 78180, 0, 1, 5, 1, 1), -- Shoulders of the Corrupted Conqueror
(57462, 71998, 55, 1, 0, 1, 3), -- Essence of Destruction
(57955, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(57956, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(56427, 71998, 30, 1, 0, 1, 3), -- Essence of Destruction
(56427, 77202, 0, 1, 1, 1, 1), -- Starcatcher Compass
(56427, 77207, 0, 1, 2, 1, 1), -- Vial of Shadows
(56427, 77208, 0, 1, 1, 1, 1), -- Cunning of the Cruel
(56427, 77209, 0, 1, 2, 1, 1), -- Windward Heart
(56427, 77210, 0, 1, 1, 1, 1), -- Bone-Link Fetish
(56427, 77211, 0, 1, 2, 1, 1), -- Indomitable Pride
(56427, 77224, 0, 1, 1, 1, 1), -- Ataraxis, Cudgel of the Warmaster
(56427, 77225, 0, 1, 2, 1, 1), -- Visage of the Destroyer
(56427, 77226, 0, 1, 1, 1, 1), -- Blackhorn's Mighty Bulwark
(56427, 77227, 0, 1, 2, 1, 1), -- Timepiece of the Bronze Flight
(56427, 77228, 0, 1, 1, 1, 1), -- Infinite Loop
(56427, 77229, 0, 1, 2, 1, 1), -- Signet of Suturing
(56427, 77230, 0, 1, 1, 1, 1), -- Breathstealer Band
(56427, 77231, 0, 1, 2, 1, 1), -- Seal of Primordial Shadow
(56427, 77232, 0, 1, 1, 1, 1), -- Hardheart Ring
(56427, 77234, 0, 1, 2, 1, 1), -- Janglespur Jackboots
(56427, 77239, 0, 1, 1, 1, 1), -- Goriona's Collar
(56427, 77240, 0, 1, 2, 1, 1), -- Shadow Wing Armbands
(56427, 77241, 0, 1, 1, 1, 1), -- Belt of the Beloved Companion
(56427, 78172, 0, 1, 5, 1, 1), -- Crown of the Corrupted Vanquisher
(56427, 78177, 0, 1, 5, 1, 1), -- Crown of the Corrupted Protector
(56427, 78182, 0, 1, 5, 1, 1), -- Crown of the Corrupted Conqueror
(57699, 71998, 55, 1, 0, 1, 3), -- Essence of Destruction
(57847, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(57848, 71998, 35, 1, 0, 1, 3); -- Essence of Destruction

DELETE FROM `gameobject_loot_template` WHERE `entry` IN (209895, 209897, 210163, 210218, 210220);
INSERT INTO `gameobject_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(209895, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(209897, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(210163, 77952, -100, 1, 0, 1, 1), -- Elementium Gem Cluster
(210218, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(210218, 78352, -5, 1, 0, 1, 1), -- Fragment of Deathwing's Jaw
(210220, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(210220, 78352, -5, 1, 0, 1, 1), -- Fragment of Deathwing's Jaw
(210163, 78433, 100, 1, 0, -78433, 4), -- 4 rolls on list 78433
(210163, 78849, 100, 1, 0, -78849, 2), -- 2 rolls on list 78849
(209895, 71998, 60, 1, 0, 1, 3), -- Essence of Destruction
(209895, 77197, 0, 1, 2, 1, 1), -- Wrath of Unchaining
(209895, 77198, 0, 1, 3, 1, 1), -- Will of Unbinding
(209895, 77199, 0, 1, 4, 1, 1), -- Heart of Unliving
(209895, 77200, 0, 1, 1, 1, 1), -- Eye of Unmaking
(209895, 77201, 0, 1, 2, 1, 1), -- Resolve of Undying
(209895, 77235, 0, 1, 3, 1, 1), -- Gauntlets of the Golden Thorn
(209895, 77236, 0, 1, 1, 1, 1), -- Backbreaker Spaulders
(209895, 77237, 0, 1, 4, 1, 1), -- Belt of Shattered Elementium
(209895, 77238, 0, 1, 1, 1, 1), -- Molten Blood Footpads
(209895, 78357, 0, 1, 2, 1, 1), -- Gloves of Liquid Smoke
(209897, 71998, 60, 1, 0, 1, 3), -- Essence of Destruction
(209897, 77994, 0, 1, 2, 1, 1), -- Wrath of Unchaining
(209897, 77995, 0, 1, 1, 1, 1), -- Will of Unbinding
(209897, 77996, 0, 1, 2, 1, 1), -- Heart of Unliving
(209897, 77997, 0, 1, 3, 1, 1), -- Eye of Unmaking
(209897, 77998, 0, 1, 4, 1, 1), -- Resolve of Undying
(209897, 78461, 0, 1, 1, 1, 1), -- Gloves of Liquid Smoke
(209897, 78462, 0, 1, 3, 1, 1), -- Molten Blood Footpads
(209897, 78463, 0, 1, 2, 1, 1), -- Belt of Shattered Elementium
(209897, 78464, 0, 1, 4, 1, 1), -- Gauntlets of the Golden Thorn
(209897, 78465, 0, 1, 1, 1, 1), -- Backbreaker Spaulders
(210163, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(210218, 71998, 50, 1, 0, 1, 3), -- Essence of Destruction
(210218, 77067, 15, 1, 0, 1, 1), -- Reins of the Blazing Drake
(210218, 77188, 0, 1, 4, 1, 1), -- No'Kaled, the Elements of Death
(210218, 77189, 0, 1, 4, 1, 1), -- Blade of the Unmaker
(210218, 77190, 0, 1, 1, 1, 1), -- Ti'tahk, the Steps of Time
(210218, 77191, 0, 1, 3, 1, 1), -- Gurthalak, Voice of the Deeps
(210218, 77193, 0, 1, 2, 1, 1), -- Souldrinker
(210218, 77194, 0, 1, 1, 1, 1), -- Kiril, Fury of Beasts
(210218, 77195, 0, 1, 2, 1, 1), -- Rathrak, the Poisonous Mind
(210218, 77196, 0, 1, 1, 1, 1), -- Maw of the Dragonlord
(210218, 78359, 0, 1, 3, 1, 1), -- Vishanka, Jaws of the Earth
(210220, 71998, 50, 1, 0, 1, 3), -- Essence of Destruction
(210220, 77067, 55, 1, 0, 1, 1), -- Reins of the Blazing Drake
(210220, 78471, 0, 1, 3, 1, 1), -- Vishanka, Jaws of the Earth
(210220, 78472, 0, 1, 2, 1, 1), -- No'Kaled, the Elements of Death
(210220, 78473, 0, 1, 3, 1, 1), -- Kiril, Fury of Beasts
(210220, 78474, 0, 1, 4, 1, 1), -- Blade of the Unmaker
(210220, 78475, 0, 1, 2, 1, 1), -- Rathrak, the Poisonous Mind
(210220, 78476, 0, 1, 4, 1, 1), -- Maw of the Dragonlord
(210220, 78477, 0, 1, 1, 1, 1), -- Ti'tahk, the Steps of Time
(210220, 78478, 0, 1, 1, 1, 1), -- Gurthalak, Voice of the Deeps
(210220, 78479, 0, 1, 1, 1, 1); -- Souldrinker

DELETE FROM `reference_loot_template` WHERE `entry` IN (77202, 77993, 78012, 78170, 78172, 78419, 78852, 78861);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(77202, 77202, 11, 1, 1, 1, 1), -- Starcatcher Compass
(77202, 77207, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(77202, 77208, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(77202, 77209, 0.7, 1, 1, 1, 1), -- Windward Heart
(77202, 77210, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(77202, 77211, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(77202, 77224, 11, 1, 1, 1, 1), -- Ataraxis, Cudgel of the Warmaster
(77202, 77225, 11, 1, 1, 1, 1), -- Visage of the Destroyer
(77202, 77226, 10, 1, 1, 1, 1), -- Blackhorn's Mighty Bulwark
(77202, 77227, 10, 1, 1, 1, 1), -- Timepiece of the Bronze Flight
(77202, 77228, 0.7, 1, 1, 1, 1), -- Infinite Loop
(77202, 77229, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(77202, 77230, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(77202, 77231, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(77202, 77232, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(77202, 77234, 10, 1, 1, 1, 1), -- Janglespur Jackboots
(77202, 77239, 10, 1, 1, 1, 1), -- Goriona's Collar
(77202, 77240, 10, 1, 1, 1, 1), -- Shadow Wing Armbands
(77202, 77241, 10, 1, 1, 1, 1), -- Belt of the Beloved Companion
(77993, 77993, 11, 1, 1, 1, 1), -- Starcatcher Compass
(77993, 77999, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(77993, 78000, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(77993, 78001, 0.7, 1, 1, 1, 1), -- Windward Heart
(77993, 78002, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(77993, 78003, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(77993, 78445, 11, 1, 1, 1, 1), -- Ataraxis, Cudgel of the Warmaster
(77993, 78446, 10, 1, 1, 1, 1), -- Shadow Wing Armbands
(77993, 78447, 11, 1, 1, 1, 1), -- Belt of the Beloved Companion
(77993, 78448, 10, 1, 1, 1, 1), -- Blackhorn's Mighty Bulwark
(77993, 78449, 10, 1, 1, 1, 1), -- Janglespur Jackboots
(77993, 78450, 10, 1, 1, 1, 1), -- Timepiece of the Bronze Flight
(77993, 78451, 10, 1, 1, 1, 1), -- Visage of the Destroyer
(77993, 78452, 10, 1, 1, 1, 1), -- Goriona's Collar
(77993, 78489, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(77993, 78490, 0.7, 1, 1, 1, 1), -- Infinite Loop
(77993, 78491, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(77993, 78492, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(77993, 78493, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(78012, 77207, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(78012, 77208, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(78012, 77209, 0.7, 1, 1, 1, 1), -- Windward Heart
(78012, 77210, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(78012, 77211, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(78012, 77220, 11, 1, 1, 1, 1), -- Electrowing Dagger
(78012, 77221, 12, 1, 1, 1, 1), -- Lightning Rod
(78012, 77228, 0.7, 1, 1, 1, 1), -- Infinite Loop
(78012, 77229, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(78012, 77230, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(78012, 77231, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(78012, 77232, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(78012, 77248, 11, 1, 1, 1, 1), -- Girdle of the Grotesque
(78012, 77249, 12, 1, 1, 1, 1), -- Bracers of the Banished
(78012, 77250, 12, 1, 1, 1, 1), -- Runescriven Demon Collar
(78012, 77251, 11, 1, 1, 1, 1), -- Treads of Dormant Dreams
(78012, 78011, 12, 1, 1, 1, 1), -- Signet of Grasping Mouths
(78012, 78012, 12, 1, 1, 1, 1), -- Ring of the Riven
(78170, 78170, 40, 1, 1, 1, 1), -- Shoulders of the Corrupted Vanquisher
(78170, 78175, 30, 1, 1, 1, 1), -- Shoulders of the Corrupted Protector
(78170, 78180, 30, 1, 1, 1, 1), -- Shoulders of the Corrupted Conqueror
(78172, 78172, 40, 1, 1, 1, 1), -- Crown of the Corrupted Vanquisher
(78172, 78177, 30, 1, 1, 1, 1), -- Crown of the Corrupted Protector
(78172, 78182, 30, 1, 1, 1, 1), -- Crown of the Corrupted Conqueror
(78419, 77999, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(78419, 78000, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(78419, 78001, 0.7, 1, 1, 1, 1), -- Windward Heart
(78419, 78002, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(78419, 78003, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(78419, 78413, 12, 1, 1, 1, 1), -- Signet of Grasping Mouths
(78419, 78414, 11, 1, 1, 1, 1), -- Electrowing Dagger
(78419, 78415, 11, 1, 1, 1, 1), -- Treads of Dormant Dreams
(78419, 78416, 12, 1, 1, 1, 1), -- Runescriven Demon Collar
(78419, 78417, 12, 1, 1, 1, 1), -- Bracers of the Banished
(78419, 78418, 12, 1, 1, 1, 1), -- Lightning Rod
(78419, 78419, 12, 1, 1, 1, 1), -- Ring of the Riven
(78419, 78420, 11, 1, 1, 1, 1), -- Girdle of the Grotesque
(78419, 78489, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(78419, 78490, 0.7, 1, 1, 1, 1), -- Infinite Loop
(78419, 78491, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(78419, 78492, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(78419, 78493, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(78852, 78850, 30, 1, 1, 1, 1), -- Crown of the Corrupted Conqueror
(78852, 78851, 30, 1, 1, 1, 1), -- Crown of the Corrupted Protector
(78852, 78852, 40, 1, 1, 1, 1), -- Crown of the Corrupted Vanquisher
(78861, 78859, 30, 1, 1, 1, 1), -- Shoulders of the Corrupted Conqueror
(78861, 78860, 30, 1, 1, 1, 1), -- Shoulders of the Corrupted Protector
(78861, 78861, 40, 1, 1, 1, 1); -- Shoulders of the Corrupted Vanquisher
