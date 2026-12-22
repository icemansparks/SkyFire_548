-- The bosses of Dragon Soul up to Yor'sahj drop their 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- Warlord Zon'ozz, Yor'sahj the Unsleeping
-- had templates for the harder modes that nothing pointed to: level 1, friendly and without flags. They are linked here.
-- These templates take level, faction, flags, speeds and attack times from the normal template; movement type, immunities and
-- damage are the source's for the mode. Their health was right already.

UPDATE `creature_template` SET `difficulty_entry_1` = 55309, `difficulty_entry_2` = 55310, `difficulty_entry_3` = 55311 WHERE `entry` = 55308; -- Warlord Zon'ozz
UPDATE `creature_template` SET `difficulty_entry_1` = 55313, `difficulty_entry_2` = 55314, `difficulty_entry_3` = 55315 WHERE `entry` = 55312; -- Yor'sahj the Unsleeping

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = 3, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_class` = n.`unit_class`,
    d.`unit_flags` = n.`unit_flags`, d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`,
    d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`
WHERE n.`entry` IN (55308, 55312);

UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617298815, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 135 WHERE `entry` IN (55309, 55313);
UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617298815, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 155 WHERE `entry` IN (55310, 55311, 55314, 55315);

UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (55265, 57409, 57771, 57772, 55308, 55309, 55310, 55311, 55312, 55313, 55314, 55315);
UPDATE `creature_template` SET `mingold` = 7732081, `maxgold` = 7732081 WHERE `entry` IN (55265, 57409, 57771, 57772);
UPDATE `creature_template` SET `mingold` = 7334384, `maxgold` = 7334384 WHERE `entry` IN (55308, 55309, 55310, 55311);
UPDATE `creature_template` SET `mingold` = 7498388, `maxgold` = 7498388 WHERE `entry` IN (55312, 55313, 55314, 55315);

DELETE FROM `creature_loot_template` WHERE `entry` IN (55265, 57409, 57771, 57772, 55308, 55309, 55310, 55311, 55312, 55313, 55314, 55315);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(55265, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(57409, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(57771, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(57772, 77952, -100, 1, 0, 2, 4), -- Elementium Gem Cluster
(55308, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(55309, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(55310, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(55311, 77952, -100, 1, 0, 2, 4), -- Elementium Gem Cluster
(55312, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(55313, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(55314, 77952, -100, 1, 0, 1, 3), -- Elementium Gem Cluster
(55315, 77952, -100, 1, 0, 2, 4), -- Elementium Gem Cluster
(57409, 77212, 100, 1, 0, -77212, 6), -- 6 rolls on list 77212
(57771, 78371, 100, 1, 0, -78371, 2), -- 2 rolls on list 78371
(57772, 78371, 100, 1, 0, -78371, 6), -- 6 rolls on list 78371
(55309, 77204, 100, 1, 0, -77204, 4), -- 4 rolls on list 77204
(55309, 78173, 100, 1, 0, -78173, 2), -- 2 rolls on list 78173
(55310, 77989, 100, 1, 0, -77989, 1), -- one roll on list 77989
(55310, 78855, 100, 1, 0, -78855, 1), -- one roll on list 78855
(55311, 77989, 100, 1, 0, -77989, 4), -- 4 rolls on list 77989
(55311, 78855, 100, 1, 0, -78855, 2), -- 2 rolls on list 78855
(55313, 77203, 100, 1, 0, -77203, 4), -- 4 rolls on list 77203
(55313, 78171, 100, 1, 0, -78171, 2), -- 2 rolls on list 78171
(55314, 77991, 100, 1, 0, -77991, 1), -- one roll on list 77991
(55314, 78858, 100, 1, 0, -78858, 1), -- one roll on list 78858
(55315, 77991, 100, 1, 0, -77991, 4), -- 4 rolls on list 77991
(55315, 78858, 100, 1, 0, -78858, 2), -- 2 rolls on list 78858
(55265, 71716, 25, 1, 0, 1, 1), -- Soothsayer's Runes
(55265, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(55265, 77207, 0, 1, 1, 1, 1), -- Vial of Shadows
(55265, 77208, 0, 1, 2, 1, 1), -- Cunning of the Cruel
(55265, 77209, 0, 1, 1, 1, 1), -- Windward Heart
(55265, 77210, 0, 1, 2, 1, 1), -- Bone-Link Fetish
(55265, 77211, 0, 1, 1, 1, 1), -- Indomitable Pride
(55265, 77212, 0, 1, 2, 1, 1), -- Hand of Morchok
(55265, 77213, 0, 1, 1, 1, 1), -- Razor Saronite Chip
(55265, 77214, 0, 1, 2, 1, 1), -- Vagaries of Time
(55265, 77228, 0, 1, 1, 1, 1), -- Infinite Loop
(55265, 77229, 0, 1, 2, 1, 1), -- Signet of Suturing
(55265, 77230, 0, 1, 1, 1, 1), -- Breathstealer Band
(55265, 77231, 0, 1, 2, 1, 1), -- Seal of Primordial Shadow
(55265, 77232, 0, 1, 1, 1, 1), -- Hardheart Ring
(55265, 77261, 0, 1, 2, 1, 1), -- Mycosynth Wristguards
(55265, 77262, 0, 1, 1, 1, 1), -- Petrified Fungal Heart
(55265, 77263, 0, 1, 2, 1, 1), -- Robe of Glowing Stone
(55265, 77265, 0, 1, 1, 1, 1), -- Pillarfoot Greaves
(55265, 77266, 0, 1, 2, 1, 1), -- Girdle of Shattered Stone
(55265, 77267, 0, 1, 1, 1, 1), -- Mosswrought Shoulderguards
(55265, 77268, 0, 1, 2, 1, 1), -- Brackenshell Shoulderplates
(55265, 77269, 0, 1, 1, 1, 1), -- Sporebeard Gauntlets
(55265, 77270, 0, 1, 2, 1, 1), -- Rockhide Bracers
(55265, 77271, 0, 1, 1, 1, 1), -- Underdweller's Spaulders
(57409, 71716, 40, 1, 0, 1, 1), -- Soothsayer's Runes
(57409, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(57771, 71716, 40, 1, 0, 1, 1), -- Soothsayer's Runes
(57771, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(57772, 71716, 40, 1, 0, 1, 1), -- Soothsayer's Runes
(57772, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(55308, 71998, 30, 1, 0, 1, 3), -- Essence of Destruction
(55308, 77204, 0, 1, 1, 1, 1), -- Seal of the Seven Signs
(55308, 77207, 0, 1, 2, 1, 1), -- Vial of Shadows
(55308, 77208, 0, 1, 1, 1, 1), -- Cunning of the Cruel
(55308, 77209, 0, 1, 2, 1, 1), -- Windward Heart
(55308, 77210, 0, 1, 1, 1, 1), -- Bone-Link Fetish
(55308, 77211, 0, 1, 2, 1, 1), -- Indomitable Pride
(55308, 77215, 0, 1, 1, 1, 1), -- Horrifying Horn Arbalest
(55308, 77216, 0, 1, 2, 1, 1), -- Finger of Zon'ozz
(55308, 77228, 0, 1, 1, 1, 1), -- Infinite Loop
(55308, 77229, 0, 1, 2, 1, 1), -- Signet of Suturing
(55308, 77230, 0, 1, 1, 1, 1), -- Breathstealer Band
(55308, 77231, 0, 1, 2, 1, 1), -- Seal of Primordial Shadow
(55308, 77232, 0, 1, 1, 1, 1), -- Hardheart Ring
(55308, 77255, 0, 1, 2, 1, 1), -- Cord of the Slain Champion
(55308, 77257, 0, 1, 1, 1, 1), -- Grotesquely Writhing Bracers
(55308, 77258, 0, 1, 2, 1, 1), -- Graveheart Bracers
(55308, 77259, 0, 1, 1, 1, 1), -- Treads of Crushed Flesh
(55308, 77260, 0, 1, 2, 1, 1), -- Belt of Flayed Skin
(55308, 78173, 0, 1, 5, 1, 1), -- Gauntlets of the Corrupted Vanquisher
(55308, 78178, 0, 1, 5, 1, 1), -- Gauntlets of the Corrupted Protector
(55308, 78183, 0, 1, 5, 1, 1), -- Gauntlets of the Corrupted Conqueror
(55309, 71998, 55, 1, 0, 1, 3), -- Essence of Destruction
(55310, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(55311, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(55312, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(55312, 77203, 0, 1, 1, 1, 1), -- Insignia of the Corrupted Mind
(55312, 77206, 0, 1, 2, 1, 1), -- Soulshifter Vortex
(55312, 77207, 0, 1, 1, 1, 1), -- Vial of Shadows
(55312, 77208, 0, 1, 2, 1, 1), -- Cunning of the Cruel
(55312, 77209, 0, 1, 1, 1, 1), -- Windward Heart
(55312, 77210, 0, 1, 2, 1, 1), -- Bone-Link Fetish
(55312, 77211, 0, 1, 1, 1, 1), -- Indomitable Pride
(55312, 77217, 0, 1, 2, 1, 1), -- Experimental Specimen Slicer
(55312, 77218, 0, 1, 1, 1, 1), -- Spire of Coagulated Globules
(55312, 77219, 0, 1, 2, 1, 1), -- Scalpel of Unrelenting Agony
(55312, 77228, 0, 1, 1, 1, 1), -- Infinite Loop
(55312, 77229, 0, 1, 2, 1, 1), -- Signet of Suturing
(55312, 77230, 0, 1, 1, 1, 1), -- Breathstealer Band
(55312, 77231, 0, 1, 2, 1, 1), -- Seal of Primordial Shadow
(55312, 77232, 0, 1, 1, 1, 1), -- Hardheart Ring
(55312, 77252, 0, 1, 2, 1, 1), -- Mindstrainer Treads
(55312, 77253, 0, 1, 1, 1, 1), -- Heartblood Wristplates
(55312, 77254, 0, 1, 2, 1, 1), -- Interrogator's Bloody Footpads
(55312, 78171, 0, 1, 5, 1, 1), -- Leggings of the Corrupted Vanquisher
(55312, 78176, 0, 1, 5, 1, 1), -- Leggings of the Corrupted Protector
(55312, 78181, 0, 1, 5, 1, 1), -- Leggings of the Corrupted Conqueror
(55313, 71998, 55, 1, 0, 1, 3), -- Essence of Destruction
(55314, 71998, 35, 1, 0, 1, 3), -- Essence of Destruction
(55315, 71998, 35, 1, 0, 1, 3); -- Essence of Destruction

DELETE FROM `reference_loot_template` WHERE `entry` IN (77203, 77204, 77212, 77989, 77991, 78171, 78173, 78371, 78855, 78858);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(77203, 77203, 11, 1, 1, 1, 1), -- Insignia of the Corrupted Mind
(77203, 77206, 11, 1, 1, 1, 1), -- Soulshifter Vortex
(77203, 77207, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(77203, 77208, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(77203, 77209, 0.7, 1, 1, 1, 1), -- Windward Heart
(77203, 77210, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(77203, 77211, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(77203, 77217, 12, 1, 1, 1, 1), -- Experimental Specimen Slicer
(77203, 77218, 12, 1, 1, 1, 1), -- Spire of Coagulated Globules
(77203, 77219, 12, 1, 1, 1, 1), -- Scalpel of Unrelenting Agony
(77203, 77228, 0.7, 1, 1, 1, 1), -- Infinite Loop
(77203, 77229, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(77203, 77230, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(77203, 77231, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(77203, 77232, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(77203, 77252, 12, 1, 1, 1, 1), -- Mindstrainer Treads
(77203, 77253, 12, 1, 1, 1, 1), -- Heartblood Wristplates
(77203, 77254, 11, 1, 1, 1, 1), -- Interrogator's Bloody Footpads
(77204, 77204, 12, 1, 1, 1, 1), -- Seal of the Seven Signs
(77204, 77207, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(77204, 77208, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(77204, 77209, 0.7, 1, 1, 1, 1), -- Windward Heart
(77204, 77210, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(77204, 77211, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(77204, 77215, 11, 1, 1, 1, 1), -- Horrifying Horn Arbalest
(77204, 77216, 12, 1, 1, 1, 1), -- Finger of Zon'ozz
(77204, 77228, 0.7, 1, 1, 1, 1), -- Infinite Loop
(77204, 77229, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(77204, 77230, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(77204, 77231, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(77204, 77232, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(77204, 77255, 12, 1, 1, 1, 1), -- Cord of the Slain Champion
(77204, 77257, 11, 1, 1, 1, 1), -- Grotesquely Writhing Bracers
(77204, 77258, 12, 1, 1, 1, 1), -- Graveheart Bracers
(77204, 77259, 11, 1, 1, 1, 1), -- Treads of Crushed Flesh
(77204, 77260, 12, 1, 1, 1, 1), -- Belt of Flayed Skin
(77212, 77207, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(77212, 77208, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(77212, 77209, 0.7, 1, 1, 1, 1), -- Windward Heart
(77212, 77210, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(77212, 77211, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(77212, 77212, 7, 1, 1, 1, 1), -- Hand of Morchok
(77212, 77213, 7, 1, 1, 1, 1), -- Razor Saronite Chip
(77212, 77214, 7, 1, 1, 1, 1), -- Vagaries of Time
(77212, 77228, 0.7, 1, 1, 1, 1), -- Infinite Loop
(77212, 77229, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(77212, 77230, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(77212, 77231, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(77212, 77232, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(77212, 77261, 7, 1, 1, 1, 1), -- Mycosynth Wristguards
(77212, 77262, 7, 1, 1, 1, 1), -- Petrified Fungal Heart
(77212, 77263, 7, 1, 1, 1, 1), -- Robe of Glowing Stone
(77212, 77265, 7, 1, 1, 1, 1), -- Pillarfoot Greaves
(77212, 77266, 7, 1, 1, 1, 1), -- Girdle of Shattered Stone
(77212, 77267, 7, 1, 1, 1, 1), -- Mosswrought Shoulderguards
(77212, 77268, 7, 1, 1, 1, 1), -- Brackenshell Shoulderplates
(77212, 77269, 7, 1, 1, 1, 1), -- Sporebeard Gauntlets
(77212, 77270, 8, 1, 1, 1, 1), -- Rockhide Bracers
(77212, 77271, 8, 1, 1, 1, 1), -- Underdweller's Spaulders
(77989, 77989, 12, 1, 1, 1, 1), -- Seal of the Seven Signs
(77989, 77999, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(77989, 78000, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(77989, 78001, 0.7, 1, 1, 1, 1), -- Windward Heart
(77989, 78002, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(77989, 78003, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(77989, 78387, 11, 1, 1, 1, 1), -- Horrifying Horn Arbalest
(77989, 78388, 12, 1, 1, 1, 1), -- Belt of Flayed Skin
(77989, 78389, 11, 1, 1, 1, 1), -- Treads of Crushed Flesh
(77989, 78390, 12, 1, 1, 1, 1), -- Graveheart Bracers
(77989, 78391, 12, 1, 1, 1, 1), -- Cord of the Slain Champion
(77989, 78392, 12, 1, 1, 1, 1), -- Finger of Zon'ozz
(77989, 78393, 11, 1, 1, 1, 1), -- Grotesquely Writhing Bracers
(77989, 78489, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(77989, 78490, 0.7, 1, 1, 1, 1), -- Infinite Loop
(77989, 78491, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(77989, 78492, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(77989, 78493, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(77991, 77990, 12, 1, 1, 1, 1), -- Soulshifter Vortex
(77991, 77991, 12, 1, 1, 1, 1), -- Insignia of the Corrupted Mind
(77991, 77999, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(77991, 78000, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(77991, 78001, 0.7, 1, 1, 1, 1), -- Windward Heart
(77991, 78002, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(77991, 78003, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(77991, 78401, 12, 1, 1, 1, 1), -- Spire of Coagulated Globules
(77991, 78402, 11, 1, 1, 1, 1), -- Interrogator's Bloody Footpads
(77991, 78403, 12, 1, 1, 1, 1), -- Experimental Specimen Slicer
(77991, 78404, 12, 1, 1, 1, 1), -- Scalpel of Unrelenting Agony
(77991, 78405, 11, 1, 1, 1, 1), -- Mindstrainer Treads
(77991, 78406, 11, 1, 1, 1, 1), -- Heartblood Wristplates
(77991, 78489, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(77991, 78490, 0.7, 1, 1, 1, 1), -- Infinite Loop
(77991, 78491, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(77991, 78492, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(77991, 78493, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(78171, 78171, 40, 1, 1, 1, 1), -- Leggings of the Corrupted Vanquisher
(78171, 78176, 30, 1, 1, 1, 1), -- Leggings of the Corrupted Protector
(78171, 78181, 30, 1, 1, 1, 1), -- Leggings of the Corrupted Conqueror
(78173, 78173, 40, 1, 1, 1, 1), -- Gauntlets of the Corrupted Vanquisher
(78173, 78178, 30, 1, 1, 1, 1), -- Gauntlets of the Corrupted Protector
(78173, 78183, 30, 1, 1, 1, 1), -- Gauntlets of the Corrupted Conqueror
(78371, 77999, 0.7, 1, 1, 1, 1), -- Vial of Shadows
(78371, 78000, 0.7, 1, 1, 1, 1), -- Cunning of the Cruel
(78371, 78001, 0.7, 1, 1, 1, 1), -- Windward Heart
(78371, 78002, 0.7, 1, 1, 1, 1), -- Bone-Link Fetish
(78371, 78003, 0.7, 1, 1, 1, 1), -- Indomitable Pride
(78371, 78361, 7, 1, 1, 1, 1), -- Pillarfoot Greaves
(78371, 78362, 7, 1, 1, 1, 1), -- Sporebeard Gauntlets
(78371, 78363, 7, 1, 1, 1, 1), -- Vagaries of Time
(78371, 78364, 7, 1, 1, 1, 1), -- Petrified Fungal Heart
(78371, 78365, 7, 1, 1, 1, 1), -- Robe of Glowing Stone
(78371, 78366, 7, 1, 1, 1, 1), -- Mosswrought Shoulderguards
(78371, 78367, 7, 1, 1, 1, 1), -- Brackenshell Shoulderplates
(78371, 78368, 8, 1, 1, 1, 1), -- Underdweller's Spaulders
(78371, 78369, 7, 1, 1, 1, 1), -- Razor Saronite Chip
(78371, 78370, 7, 1, 1, 1, 1), -- Girdle of Shattered Stone
(78371, 78371, 7, 1, 1, 1, 1), -- Hand of Morchok
(78371, 78372, 7, 1, 1, 1, 1), -- Mycosynth Wristguards
(78371, 78373, 8, 1, 1, 1, 1), -- Rockhide Bracers
(78371, 78489, 0.7, 1, 1, 1, 1), -- Seal of Primordial Shadow
(78371, 78490, 0.7, 1, 1, 1, 1), -- Infinite Loop
(78371, 78491, 0.7, 1, 1, 1, 1), -- Signet of Suturing
(78371, 78492, 0.7, 1, 1, 1, 1), -- Breathstealer Band
(78371, 78493, 0.7, 1, 1, 1, 1), -- Hardheart Ring
(78855, 78853, 30, 1, 1, 1, 1), -- Gauntlets of the Corrupted Conqueror
(78855, 78854, 30, 1, 1, 1, 1), -- Gauntlets of the Corrupted Protector
(78855, 78855, 40, 1, 1, 1, 1), -- Gauntlets of the Corrupted Vanquisher
(78858, 78856, 30, 1, 1, 1, 1), -- Leggings of the Corrupted Conqueror
(78858, 78857, 30, 1, 1, 1, 1), -- Leggings of the Corrupted Protector
(78858, 78858, 40, 1, 1, 1, 1); -- Leggings of the Corrupted Vanquisher
