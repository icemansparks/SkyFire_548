-- Argaloth and Occu'thar in Baradin Hold: 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- The 10-man lists of Argaloth, Occu'thar match the source already.
-- Argaloth had a template for 25-man that nothing pointed to: level 1, friendly and without flags. Linked here.
-- The harder modes take level, faction, flags, speeds, attack times and skinning loot from the normal template; movement
-- type, immunities and damage are the source's for the mode. Their health was right already.

UPDATE `creature_template` SET `difficulty_entry_1` = 51350 WHERE `entry` = 47120; -- Argaloth

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = 3, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_class` = n.`unit_class`,
    d.`unit_flags` = n.`unit_flags`, d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`,
    d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`, d.`HoverHeight` = n.`HoverHeight`, d.`skinloot` = n.`skinloot`
WHERE n.`entry` IN (47120);

UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 125 WHERE `entry` IN (51350);

-- Occu'thar could only be skinned in 10-man.
UPDATE `creature_template` SET `skinloot` = 52363 WHERE `entry` = 54229;

UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (51350, 54229);
UPDATE `creature_template` SET `mingold` = 2961856, `maxgold` = 2961856 WHERE `entry` IN (51350);
UPDATE `creature_template` SET `mingold` = 3716570, `maxgold` = 3716570 WHERE `entry` IN (54229);

DELETE FROM `creature_loot_template` WHERE `entry` IN (51350, 54229);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(51350, 60245, 100, 1, 0, -60245, 6), -- 6 rolls on list 60245
(51350, 71716, 5, 1, 0, 1, 1), -- Soothsayer's Runes
(54229, 70247, 100, 1, 0, -70247, 6); -- 6 rolls on list 70247

DELETE FROM `reference_loot_template` WHERE `entry` IN (60245, 70247);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(60245, 60245, 0, 1, 1, 1, 1), -- Firelord's Leggings
(60245, 60247, 0, 1, 1, 1, 1), -- Firelord's Gloves
(60245, 60248, 0, 1, 1, 1, 1), -- Shadowflame Handwraps
(60245, 60250, 0, 1, 1, 1, 1), -- Shadowflame Leggings
(60245, 60255, 0, 1, 1, 1, 1), -- Mercurial Leggings
(60245, 60257, 0, 1, 1, 1, 1), -- Mercurial Gloves
(60245, 60261, 0, 1, 1, 1, 1), -- Mercurial Legwraps
(60245, 60275, 0, 1, 1, 1, 1), -- Mercurial Handwraps
(60245, 60278, 0, 1, 1, 1, 1), -- Stormrider's Legwraps
(60245, 60280, 0, 1, 1, 1, 1), -- Stormrider's Handwraps
(60245, 60283, 0, 1, 1, 1, 1), -- Stormrider's Leggings
(60245, 60285, 0, 1, 1, 1, 1), -- Stormrider's Gloves
(60245, 60288, 0, 1, 1, 1, 1), -- Stormrider's Legguards
(60245, 60290, 0, 1, 1, 1, 1), -- Stormrider's Grips
(60245, 60298, 0, 1, 1, 1, 1), -- Wind Dancer's Gloves
(60245, 60300, 0, 1, 1, 1, 1), -- Wind Dancer's Legguards
(60245, 60305, 0, 1, 1, 1, 1), -- Lightning-Charged Legguards
(60245, 60307, 0, 1, 1, 1, 1), -- Lightning-Charged Gloves
(60245, 60310, 0, 1, 1, 1, 1), -- Legwraps of the Raging Elements
(60245, 60312, 0, 1, 1, 1, 1), -- Handwraps of the Raging Elements
(60245, 60314, 0, 1, 1, 1, 1), -- Gloves of the Raging Elements
(60245, 60316, 0, 1, 1, 1, 1), -- Kilt of the Raging Elements
(60245, 60319, 0, 1, 1, 1, 1), -- Grips of the Raging Elements
(60245, 60321, 0, 1, 1, 1, 1), -- Legguards of the Raging Elements
(60245, 60324, 0, 1, 1, 1, 1), -- Earthen Legplates
(60245, 60326, 0, 1, 1, 1, 1), -- Earthen Gauntlets
(60245, 60330, 0, 1, 1, 1, 1), -- Earthen Legguards
(60245, 60332, 0, 1, 1, 1, 1), -- Earthen Handguards
(60245, 60340, 0, 1, 1, 1, 1), -- Magma Plated Gauntlets
(60245, 60342, 0, 1, 1, 1, 1), -- Magma Plated Legplates
(60245, 60345, 0, 1, 1, 1, 1), -- Reinforced Sapphirium Gauntlets
(60245, 60347, 0, 1, 1, 1, 1), -- Reinforced Sapphirium Legplates
(60245, 60350, 0, 1, 1, 1, 1), -- Magma Plated Handguards
(60245, 60352, 0, 1, 1, 1, 1), -- Magma Plated Legguards
(60245, 60355, 0, 1, 1, 1, 1), -- Reinforced Sapphirium Handguards
(60245, 60357, 0, 1, 1, 1, 1), -- Reinforced Sapphirium Legguards
(60245, 60361, 0, 1, 1, 1, 1), -- Reinforced Sapphirium Greaves
(60245, 60363, 0, 1, 1, 1, 1), -- Reinforced Sapphirium Gloves
(60245, 60409, 0, 1, 1, 1, 1), -- Vicious Gladiator's Dreadplate Gauntlets
(60245, 60411, 0, 1, 1, 1, 1), -- Vicious Gladiator's Dreadplate Legguards
(60245, 60414, 0, 1, 1, 1, 1), -- Vicious Gladiator's Scaled Gauntlets
(60245, 60416, 0, 1, 1, 1, 1), -- Vicious Gladiator's Scaled Legguards
(60245, 60419, 0, 1, 1, 1, 1), -- Vicious Gladiator's Plate Gauntlets
(60245, 60421, 0, 1, 1, 1, 1), -- Vicious Gladiator's Plate Legguards
(60245, 60424, 0, 1, 1, 1, 1), -- Vicious Gladiator's Chain Gauntlets
(60245, 60426, 0, 1, 1, 1, 1), -- Vicious Gladiator's Chain Leggings
(60245, 60429, 0, 1, 1, 1, 1), -- Vicious Gladiator's Ringmail Gauntlets
(60245, 60431, 0, 1, 1, 1, 1), -- Vicious Gladiator's Ringmail Leggings
(60245, 60434, 0, 1, 1, 1, 1), -- Vicious Gladiator's Linked Gauntlets
(60245, 60436, 0, 1, 1, 1, 1), -- Vicious Gladiator's Linked Leggings
(60245, 60439, 0, 1, 1, 1, 1), -- Vicious Gladiator's Mail Gauntlets
(60245, 60441, 0, 1, 1, 1, 1), -- Vicious Gladiator's Mail Leggings
(60245, 60443, 0, 1, 1, 1, 1), -- Vicious Gladiator's Dragonhide Gloves
(60245, 60445, 0, 1, 1, 1, 1), -- Vicious Gladiator's Dragonhide Legguards
(60245, 60448, 0, 1, 1, 1, 1), -- Vicious Gladiator's Kodohide Gloves
(60245, 60450, 0, 1, 1, 1, 1), -- Vicious Gladiator's Kodohide Legguards
(60245, 60453, 0, 1, 1, 1, 1), -- Vicious Gladiator's Wyrmhide Gloves
(60245, 60455, 0, 1, 1, 1, 1), -- Vicious Gladiator's Wyrmhide Legguards
(60245, 60459, 0, 1, 1, 1, 1), -- Vicious Gladiator's Leather Gloves
(60245, 60461, 0, 1, 1, 1, 1), -- Vicious Gladiator's Leather Legguards
(60245, 60463, 0, 1, 1, 1, 1), -- Vicious Gladiator's Silk Handguards
(60245, 60465, 0, 1, 1, 1, 1), -- Vicious Gladiator's Silk Trousers
(60245, 60468, 0, 1, 1, 1, 1), -- Vicious Gladiator's Mooncloth Gloves
(60245, 60470, 0, 1, 1, 1, 1), -- Vicious Gladiator's Mooncloth Leggings
(60245, 60473, 0, 1, 1, 1, 1), -- Vicious Gladiator's Satin Gloves
(60245, 60475, 0, 1, 1, 1, 1), -- Vicious Gladiator's Satin Leggings
(60245, 60478, 0, 1, 1, 1, 1), -- Vicious Gladiator's Felweave Handguards
(60245, 60480, 0, 1, 1, 1, 1), -- Vicious Gladiator's Felweave Trousers
(60245, 60505, 0, 1, 1, 1, 1), -- Vicious Gladiator's Clasp of Cruelty
(60245, 60508, 0, 1, 1, 1, 1), -- Vicious Gladiator's Girdle of Cruelty
(60245, 60509, 0, 1, 1, 1, 1), -- Vicious Gladiator's Warboots of Cruelty
(60245, 60513, 0, 1, 1, 1, 1), -- Vicious Gladiator's Warboots of Alacrity
(60245, 60516, 0, 1, 1, 1, 1), -- Vicious Gladiator's Greaves of Alacrity
(60245, 60521, 0, 1, 1, 1, 1), -- Vicious Gladiator's Girdle of Prowess
(60245, 60533, 0, 1, 1, 1, 1), -- Vicious Gladiator's Waistguard of Meditation
(60245, 60534, 0, 1, 1, 1, 1), -- Vicious Gladiator's Sabatons of Meditation
(60245, 60536, 0, 1, 1, 1, 1), -- Vicious Gladiator's Waistguard of Cruelty
(60245, 60539, 0, 1, 1, 1, 1), -- Vicious Gladiator's Clasp of Meditation
(60245, 60540, 0, 1, 1, 1, 1), -- Vicious Gladiator's Greaves of Meditation
(60245, 60554, 0, 1, 1, 1, 1), -- Vicious Gladiator's Sabatons of Cruelty
(60245, 60555, 0, 1, 1, 1, 1), -- Vicious Gladiator's Links of Cruelty
(60245, 60557, 0, 1, 1, 1, 1), -- Vicious Gladiator's Sabatons of Alacrity
(60245, 60564, 0, 1, 1, 1, 1), -- Vicious Gladiator's Links of Accuracy
(60245, 60567, 0, 1, 1, 1, 1), -- Vicious Gladiator's Sabatons of Alacrity
(60245, 60580, 0, 1, 1, 1, 1), -- Vicious Gladiator's Belt of Meditation
(60245, 60581, 0, 1, 1, 1, 1), -- Vicious Gladiator's Footguards of Meditation
(60245, 60583, 0, 1, 1, 1, 1), -- Vicious Gladiator's Belt of Cruelty
(60245, 60586, 0, 1, 1, 1, 1), -- Vicious Gladiator's Waistband of Cruelty
(60245, 60587, 0, 1, 1, 1, 1), -- Vicious Gladiator's Boots of Cruelty
(60245, 60589, 0, 1, 1, 1, 1), -- Vicious Gladiator's Waistband of Accuracy
(60245, 60593, 0, 1, 1, 1, 1), -- Vicious Gladiator's Boots of Alacrity
(60245, 60602, 0, 1, 1, 1, 1), -- Vicious Gladiator's Ornamented Gloves
(60245, 60604, 0, 1, 1, 1, 1), -- Vicious Gladiator's Ornamented Legplates
(60245, 60607, 0, 1, 1, 1, 1), -- Vicious Gladiator's Footguards of Alacrity
(60245, 60612, 0, 1, 1, 1, 1), -- Vicious Gladiator's Cord of Cruelty
(60245, 60613, 0, 1, 1, 1, 1), -- Vicious Gladiator's Treads of Cruelty
(60245, 60626, 0, 1, 1, 1, 1), -- Vicious Gladiator's Cord of Accuracy
(60245, 60628, 0, 1, 1, 1, 1), -- Vicious Gladiator's Cuffs of Accuracy
(60245, 60630, 0, 1, 1, 1, 1), -- Vicious Gladiator's Treads of Alacrity
(60245, 60634, 0, 1, 1, 1, 1), -- Vicious Gladiator's Cuffs of Prowess
(60245, 60636, 0, 1, 1, 1, 1), -- Vicious Gladiator's Treads of Meditation
(60245, 60637, 0, 1, 1, 1, 1), -- Vicious Gladiator's Cord of Meditation
(60245, 60645, 0, 1, 1, 1, 1), -- Vicious Gladiator's Band of Cruelty
(60245, 60647, 0, 1, 1, 1, 1), -- Vicious Gladiator's Band of Accuracy
(60245, 60649, 0, 1, 1, 1, 1), -- Vicious Gladiator's Band of Meditation
(60245, 60650, 0, 1, 1, 1, 1), -- Vicious Gladiator's Signet of Cruelty
(60245, 60651, 0, 1, 1, 1, 1), -- Vicious Gladiator's Signet of Accuracy
(60245, 60658, 0, 1, 1, 1, 1), -- Vicious Gladiator's Ring of Accuracy
(60245, 60659, 0, 1, 1, 1, 1), -- Vicious Gladiator's Ring of Cruelty
(60245, 60661, 0, 1, 1, 1, 1), -- Vicious Gladiator's Pendant of Diffusion
(60245, 60662, 0, 1, 1, 1, 1), -- Vicious Gladiator's Pendant of Alacrity
(60245, 60664, 0, 1, 1, 1, 1), -- Vicious Gladiator's Pendant of Meditation
(60245, 60668, 0, 1, 1, 1, 1), -- Vicious Gladiator's Necklace of Prowess
(60245, 60669, 0, 1, 1, 1, 1), -- Vicious Gladiator's Necklace of Proficiency
(60245, 60670, 0, 1, 1, 1, 1), -- Vicious Gladiator's Choker of Proficiency
(60245, 60673, 0, 1, 1, 1, 1), -- Vicious Gladiator's Choker of Accuracy
(60245, 60776, 0, 1, 1, 1, 1), -- Vicious Gladiator's Cloak of Alacrity
(60245, 60778, 0, 1, 1, 1, 1), -- Vicious Gladiator's Cloak of Prowess
(60245, 60779, 0, 1, 1, 1, 1), -- Vicious Gladiator's Cape of Prowess
(60245, 60783, 0, 1, 1, 1, 1), -- Vicious Gladiator's Cape of Cruelty
(60245, 60786, 0, 1, 1, 1, 1), -- Vicious Gladiator's Drape of Diffusion
(60245, 60787, 0, 1, 1, 1, 1), -- Vicious Gladiator's Drape of Prowess
(60245, 60788, 0, 1, 1, 1, 1), -- Vicious Gladiator's Drape of Meditation
(60245, 60794, 0, 1, 1, 1, 1), -- Vicious Gladiator's Medallion of Cruelty
(60245, 60799, 0, 1, 1, 1, 1), -- Vicious Gladiator's Medallion of Meditation
(60245, 60800, 0, 1, 1, 1, 1), -- Vicious Gladiator's Medallion of Tenacity
(60245, 60801, 0, 1, 1, 1, 1), -- Vicious Gladiator's Medallion of Cruelty
(60245, 60806, 0, 1, 1, 1, 1), -- Vicious Gladiator's Medallion of Meditation
(60245, 60807, 0, 1, 1, 1, 1), -- Vicious Gladiator's Medallion of Tenacity
(60245, 61026, 0, 1, 1, 1, 1), -- Vicious Gladiator's Emblem of Cruelty
(60245, 61031, 0, 1, 1, 1, 1), -- Vicious Gladiator's Emblem of Meditation
(60245, 61032, 0, 1, 1, 1, 1), -- Vicious Gladiator's Emblem of Tenacity
(60245, 61033, 0, 1, 1, 1, 1), -- Vicious Gladiator's Badge of Conquest
(60245, 61045, 0, 1, 1, 1, 1), -- Vicious Gladiator's Insignia of Dominance
(60245, 61047, 0, 1, 1, 1, 1), -- Vicious Gladiator's Insignia of Conquest
(70247, 70245, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Dreadplate Gauntlets
(70247, 70247, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Dreadplate Legguards
(70247, 70250, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Scaled Gauntlets
(70247, 70252, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Scaled Legguards
(70247, 70255, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Plate Gauntlets
(70247, 70257, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Plate Legguards
(70247, 70260, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Chain Gauntlets
(70247, 70262, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Chain Leggings
(70247, 70265, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Ringmail Gauntlets
(70247, 70267, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Ringmail Leggings
(70247, 70270, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Linked Gauntlets
(70247, 70272, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Linked Leggings
(70247, 70275, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Mail Gauntlets
(70247, 70277, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Mail Leggings
(70247, 70279, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Dragonhide Gloves
(70247, 70281, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Dragonhide Legguards
(70247, 70284, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Kodohide Gloves
(70247, 70286, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Kodohide Legguards
(70247, 70289, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Wyrmhide Gloves
(70247, 70291, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Wyrmhide Legguards
(70247, 70295, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Leather Gloves
(70247, 70297, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Leather Legguards
(70247, 70299, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Silk Handguards
(70247, 70301, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Silk Trousers
(70247, 70304, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Mooncloth Gloves
(70247, 70306, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Mooncloth Leggings
(70247, 70309, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Satin Gloves
(70247, 70311, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Satin Leggings
(70247, 70314, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Felweave Handguards
(70247, 70316, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Felweave Trousers
(70247, 70319, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Clasp of Cruelty
(70247, 70320, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Girdle of Cruelty
(70247, 70321, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Warboots of Cruelty
(70247, 70322, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Armplates of Alacrity
(70247, 70323, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Warboots of Alacrity
(70247, 70324, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Greaves of Alacrity
(70247, 70325, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Bracers of Prowess
(70247, 70326, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Girdle of Prowess
(70247, 70327, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Armplates of Proficiency
(70247, 70328, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Waistguard of Meditation
(70247, 70329, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Sabatons of Meditation
(70247, 70330, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Armbands of Meditation
(70247, 70331, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Waistguard of Cruelty
(70247, 70332, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Clasp of Meditation
(70247, 70333, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Greaves of Meditation
(70247, 70334, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Bracers of Meditation
(70247, 70335, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Sabatons of Cruelty
(70247, 70336, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Links of Cruelty
(70247, 70337, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Sabatons of Alacrity
(70247, 70338, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Wristguards of Alacrity
(70247, 70339, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Links of Accuracy
(70247, 70340, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Wristguards of Accuracy
(70247, 70341, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Sabatons of Alacrity
(70247, 70342, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Armbands of Prowess
(70247, 70343, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Belt of Meditation
(70247, 70344, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Footguards of Meditation
(70247, 70345, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Bindings of Meditation
(70247, 70346, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Belt of Cruelty
(70247, 70347, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Waistband of Cruelty
(70247, 70348, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Boots of Cruelty
(70247, 70349, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Waistband of Accuracy
(70247, 70350, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Armwraps of Accuracy
(70247, 70351, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Boots of Alacrity
(70247, 70352, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Armwraps of Alacrity
(70247, 70354, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Ornamented Gloves
(70247, 70356, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Ornamented Legplates
(70247, 70358, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Footguards of Alacrity
(70247, 70359, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Bindings of Prowess
(70247, 70360, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cord of Cruelty
(70247, 70361, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Treads of Cruelty
(70247, 70362, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cord of Accuracy
(70247, 70363, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cuffs of Accuracy
(70247, 70364, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Treads of Alacrity
(70247, 70365, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cuffs of Prowess
(70247, 70366, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cuffs of Meditation
(70247, 70367, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Treads of Meditation
(70247, 70368, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cord of Meditation
(70247, 70369, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Band of Cruelty
(70247, 70370, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Band of Accuracy
(70247, 70371, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Band of Meditation
(70247, 70372, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Signet of Cruelty
(70247, 70373, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Signet of Accuracy
(70247, 70374, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Ring of Accuracy
(70247, 70375, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Ring of Cruelty
(70247, 70376, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Pendant of Diffusion
(70247, 70377, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Pendant of Alacrity
(70247, 70378, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Pendant of Meditation
(70247, 70379, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Necklace of Prowess
(70247, 70380, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Necklace of Proficiency
(70247, 70381, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Choker of Proficiency
(70247, 70382, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Choker of Accuracy
(70247, 70383, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cloak of Alacrity
(70247, 70384, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cloak of Prowess
(70247, 70385, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cape of Prowess
(70247, 70386, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Cape of Cruelty
(70247, 70387, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Drape of Diffusion
(70247, 70388, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Drape of Prowess
(70247, 70389, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Drape of Meditation
(70247, 70390, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Medallion of Cruelty
(70247, 70391, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Medallion of Meditation
(70247, 70392, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Medallion of Tenacity
(70247, 70393, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Medallion of Cruelty
(70247, 70394, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Medallion of Meditation
(70247, 70395, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Medallion of Tenacity
(70247, 70396, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Emblem of Cruelty
(70247, 70397, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Emblem of Meditation
(70247, 70398, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Emblem of Tenacity
(70247, 70399, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Badge of Conquest
(70247, 70400, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Badge of Victory
(70247, 70401, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Badge of Dominance
(70247, 70402, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Insignia of Dominance
(70247, 70403, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Insignia of Victory
(70247, 70404, 0, 1, 1, 1, 1), -- Ruthless Gladiator's Insignia of Conquest
(70247, 70942, 0, 1, 1, 1, 1), -- Legguards of the Molten Giant
(70247, 70943, 0, 1, 1, 1, 1), -- Handguards of the Molten Giant
(70247, 70947, 0, 1, 1, 1, 1), -- Immolation Legguards
(70247, 70949, 0, 1, 1, 1, 1), -- Immolation Handguards
(70247, 70952, 0, 1, 1, 1, 1), -- Elementium Deathplate Legguards
(70247, 70953, 0, 1, 1, 1, 1), -- Elementium Deathplate Handguards
(70247, 71046, 0, 1, 1, 1, 1), -- Dark Phoenix Gloves
(70247, 71048, 0, 1, 1, 1, 1), -- Dark Phoenix Legguards
(70247, 71050, 0, 1, 1, 1, 1), -- Flamewaker's Gloves
(70247, 71052, 0, 1, 1, 1, 1), -- Flamewaker's Legguards
(70247, 71059, 0, 1, 1, 1, 1), -- Elementium Deathplate Gauntlets
(70247, 71061, 0, 1, 1, 1, 1), -- Elementium Deathplate Greaves
(70247, 71064, 0, 1, 1, 1, 1), -- Immolation Gauntlets
(70247, 71066, 0, 1, 1, 1, 1), -- Immolation Legplates
(70247, 71069, 0, 1, 1, 1, 1), -- Gauntlets of the Molten Giant
(70247, 71071, 0, 1, 1, 1, 1), -- Legplates of the Molten Giant
(70247, 71092, 0, 1, 1, 1, 1), -- Immolation Gloves
(70247, 71094, 0, 1, 1, 1, 1), -- Immolation Greaves
(70247, 71097, 0, 1, 1, 1, 1), -- Obsidian Arborweave Grips
(70247, 71099, 0, 1, 1, 1, 1), -- Obsidian Arborweave Legguards
(70247, 71102, 0, 1, 1, 1, 1), -- Obsidian Arborweave Handwraps
(70247, 71104, 0, 1, 1, 1, 1), -- Obsidian Arborweave Legwraps
(70247, 71107, 0, 1, 1, 1, 1), -- Obsidian Arborweave Gloves
(70247, 71109, 0, 1, 1, 1, 1), -- Obsidian Arborweave Leggings
(70247, 71271, 0, 1, 1, 1, 1), -- Handwraps of the Cleansing Flame
(70247, 71273, 0, 1, 1, 1, 1), -- Legwraps of the Cleansing Flame
(70247, 71276, 0, 1, 1, 1, 1), -- Gloves of the Cleansing Flame
(70247, 71278, 0, 1, 1, 1, 1), -- Leggings of the Cleansing Flame
(70247, 71281, 0, 1, 1, 1, 1), -- Balespider's Handwraps
(70247, 71283, 0, 1, 1, 1, 1), -- Balespider's Leggings
(70247, 71286, 0, 1, 1, 1, 1), -- Firehawk Gloves
(70247, 71288, 0, 1, 1, 1, 1), -- Firehawk Leggings
(70247, 71292, 0, 1, 1, 1, 1), -- Erupting Volcanic Gloves
(70247, 71294, 0, 1, 1, 1, 1), -- Erupting Volcanic Kilt
(70247, 71297, 0, 1, 1, 1, 1), -- Erupting Volcanic Handwraps
(70247, 71299, 0, 1, 1, 1, 1), -- Erupting Volcanic Legwraps
(70247, 71302, 0, 1, 1, 1, 1), -- Erupting Volcanic Grips
(70247, 71304, 0, 1, 1, 1, 1); -- Erupting Volcanic Legguards
