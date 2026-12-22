-- Alizabal in Baradin Hold and the bosses of the Throne of the Four Winds: 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- The 10-man lists of Alizabal, Nezir, Al'Akir match the source already.
-- Al'Akir's harder modes: the source fills only the chests of these modes (Heart of Wind 207892 to 207894), which his boss script
-- shows. Without that script no chest appears, so his corpse carries their lists, as it does in 10-man.
-- Nezir carries the loot of the whole Conclave of Wind, as in the source.
-- Anshal, Nezir, Rohash, Al'Akir had templates for the harder modes that nothing pointed to: level 1, friendly and without flags. Linked here.
-- The harder modes take level, faction, flags, speeds, attack times and skinning loot from the normal template; movement
-- type, immunities and damage are the source's for the mode. Their health was right already.

UPDATE `creature_template` SET `difficulty_entry_1` = 50103, `difficulty_entry_2` = 50113, `difficulty_entry_3` = 50123 WHERE `entry` = 45870; -- Anshal
UPDATE `creature_template` SET `difficulty_entry_1` = 50098, `difficulty_entry_2` = 50108, `difficulty_entry_3` = 50118 WHERE `entry` = 45871; -- Nezir
UPDATE `creature_template` SET `difficulty_entry_1` = 50095, `difficulty_entry_2` = 50105, `difficulty_entry_3` = 50115 WHERE `entry` = 45872; -- Rohash
UPDATE `creature_template` SET `difficulty_entry_1` = 50203, `difficulty_entry_2` = 50217, `difficulty_entry_3` = 50231 WHERE `entry` = 46753; -- Al'Akir

UPDATE `creature_template` d
JOIN `creature_template` n ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
SET d.`minlevel` = n.`minlevel`, d.`maxlevel` = n.`maxlevel`, d.`exp` = 3, d.`faction_A` = n.`faction_A`,
    d.`faction_H` = n.`faction_H`, d.`npcflag` = n.`npcflag`, d.`gossip_menu_id` = n.`gossip_menu_id`, d.`speed_walk` = n.`speed_walk`,
    d.`speed_run` = n.`speed_run`, d.`baseattacktime` = n.`baseattacktime`, d.`rangeattacktime` = n.`rangeattacktime`, d.`unit_class` = n.`unit_class`,
    d.`unit_flags` = n.`unit_flags`, d.`unit_flags2` = n.`unit_flags2`, d.`dynamicflags` = n.`dynamicflags`, d.`VehicleId` = n.`VehicleId`,
    d.`flags_extra` = n.`flags_extra`, d.`detection_range` = n.`detection_range`, d.`HoverHeight` = n.`HoverHeight`, d.`skinloot` = n.`skinloot`
WHERE n.`entry` IN (45870, 45871, 45872, 46753);

-- The core reads auras and stand state from the addon row of the mode's own template, so each one gets the normal template's row.
DELETE FROM `creature_template_addon` WHERE `entry` IN (50103, 50113, 50123, 50098, 50108, 50118, 50095, 50105, 50115, 50203, 50217, 50231);
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT d.`entry`, a.`path_id`, a.`mount`, a.`bytes1`, a.`bytes2`, a.`emote`, a.`auras` FROM `creature_template_addon` a
JOIN `creature_template` n ON n.`entry` = a.`entry`
JOIN `creature_template` d ON d.`entry` IN (n.`difficulty_entry_1`, n.`difficulty_entry_2`, n.`difficulty_entry_3`)
WHERE n.`entry` IN (45870, 45871, 45872, 46753);

UPDATE `creature_template` SET `InhabitType` = 3, `mechanic_immune_mask` = 617299967, `mindmg` = 510, `maxdmg` = 764, `attackpower` = 191, `dmg_multiplier` = 125 WHERE `entry` IN (50103, 50113, 50123, 50098, 50108, 50118, 50095, 50105, 50115);
UPDATE `creature_template` SET `InhabitType` = 7, `mechanic_immune_mask` = 617299967, `mindmg` = 548, `maxdmg` = 822, `attackpower` = 205, `dmg_multiplier` = 125 WHERE `entry` IN (50203, 50217, 50231);

UPDATE `creature_template` SET `lootid` = `entry` WHERE `entry` IN (57270, 50098, 50108, 50118, 50203, 50217, 50231);
UPDATE `creature_template` SET `mingold` = 3836045, `maxgold` = 3836045 WHERE `entry` IN (57270);
UPDATE `creature_template` SET `mingold` = 2793694, `maxgold` = 2793694 WHERE `entry` IN (50098, 50108, 50118);

DELETE FROM `creature_loot_template` WHERE `entry` IN (57270, 50098, 50108, 50118, 50203, 50217, 50231);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(57270, 73479, 100, 1, 0, -73479, 6), -- 6 rolls on list 73479
(50098, 63494, 100, 1, 0, -63494, 5), -- 5 rolls on list 63494
(50098, 71716, 5, 1, 0, 1, 1), -- Soothsayer's Runes
(50108, 65367, 100, 1, 0, -65367, 2), -- 2 rolls on list 65367
(50108, 71716, 10, 1, 0, 1, 1), -- Soothsayer's Runes
(50118, 65367, 100, 1, 0, -65367, 6), -- 6 rolls on list 65367
(50118, 71716, 10, 1, 0, 1, 1), -- Soothsayer's Runes
(50203, 63041, 1, 1, 0, 1, 1), -- Reins of the Drake of the South Wind
(50203, 63499, 0, 1, 1, 1, 1), -- Cloudburst Ring
(50203, 63501, 0, 1, 1, 1, 1), -- Thunder Wall Greaves
(50203, 63503, 0, 1, 1, 1, 1), -- Wind Stalker Leggings
(50203, 63505, 0, 1, 1, 1, 1), -- Lightning Well Legguards
(50203, 63507, 0, 1, 1, 1, 1), -- Soul Breath Leggings
(50203, 68128, 0, 1, 1, 1, 1), -- Stormwake, the Tempest's Reach
(50203, 69827, 0, 1, 1, 1, 1), -- Mistral Pendant
(50203, 69829, 0, 1, 1, 1, 1), -- Cloudburst Necklace
(50203, 69831, 0, 1, 1, 1, 1), -- Mistral Drape
(50203, 69834, 0, 1, 1, 1, 1), -- Cloudburst Cloak
(50203, 63682, 0, 1, 2, 1, 1), -- Helm of the Forlorn Vanquisher
(50203, 63684, 0, 1, 2, 1, 1), -- Helm of the Forlorn Protector
(50203, 64315, 0, 1, 2, 1, 1), -- Mantle of the Forlorn Conqueror
(50203, 63683, 0, 1, 3, 1, 1), -- Helm of the Forlorn Conqueror
(50203, 64314, 0, 1, 3, 1, 1), -- Mantle of the Forlorn Vanquisher
(50203, 64316, 0, 1, 3, 1, 1), -- Mantle of the Forlorn Protector
(50203, 63500, 0, 1, 4, 1, 1), -- Sky Strider Greaves
(50203, 63502, 0, 1, 4, 1, 1), -- Star Chaser Legguards
(50203, 63504, 0, 1, 4, 1, 1), -- Tempest Keeper Leggings
(50203, 63506, 0, 1, 4, 1, 1), -- Gale Rouser Leggings
(50203, 68127, 0, 1, 4, 1, 1), -- Stormwake, the Tempest's Reach
(50203, 68129, 0, 1, 4, 1, 1), -- Stormwake, the Tempest's Reach
(50203, 69828, 0, 1, 4, 1, 1), -- Permafrost Choker
(50203, 69830, 0, 1, 4, 1, 1), -- Planetary Amulet
(50203, 69833, 0, 1, 4, 1, 1), -- Permafrost Cape
(50203, 69835, 0, 1, 4, 1, 1), -- Planetary Drape
(50217, 63041, 1, 1, 0, 1, 1), -- Reins of the Drake of the South Wind
(50217, 66998, 100, 1, 0, 1, 1), -- Essence of the Forlorn
(50217, 65378, 0, 1, 1, 1, 1), -- Star Chaser Legguards
(50217, 65379, 0, 1, 1, 1, 1), -- Sky Strider Greaves
(50217, 65380, 0, 1, 1, 1, 1), -- Thunder Wall Greaves
(50217, 65381, 0, 1, 1, 1, 1), -- Wind Stalker Leggings
(50217, 65382, 0, 1, 1, 1, 1), -- Cloudburst Ring
(50217, 65383, 0, 1, 1, 1, 1), -- Soul Breath Leggings
(50217, 65384, 0, 1, 1, 1, 1), -- Gale Rouser Leggings
(50217, 65385, 0, 1, 1, 1, 1), -- Tempest Keeper Leggings
(50217, 65386, 0, 1, 1, 1, 1), -- Lightning Well Legguards
(50217, 68130, 0, 1, 1, 1, 1), -- Stormwake, the Tempest's Reach
(50217, 68131, 0, 1, 1, 1, 1), -- Stormwake, the Tempest's Reach
(50217, 68132, 0, 1, 1, 1, 1), -- Stormwake, the Tempest's Reach
(50217, 69878, 0, 1, 1, 1, 1), -- Permafrost Cape
(50217, 69879, 0, 1, 1, 1, 1), -- Cloudburst Cloak
(50217, 69880, 0, 1, 1, 1, 1), -- Mistral Pendant
(50217, 69881, 0, 1, 1, 1, 1), -- Planetary Drape
(50217, 69882, 0, 1, 1, 1, 1), -- Planetary Amulet
(50217, 69883, 0, 1, 1, 1, 1), -- Permafrost Choker
(50217, 69884, 0, 1, 1, 1, 1), -- Mistral Drape
(50217, 69885, 0, 1, 1, 1, 1), -- Cloudburst Necklace
(50217, 65000, 0, 1, 2, 1, 1), -- Crown of the Forlorn Protector
(50217, 65001, 0, 1, 2, 1, 1), -- Crown of the Forlorn Conqueror
(50217, 65002, 0, 1, 2, 1, 1), -- Crown of the Forlorn Vanquisher
(50217, 65087, 0, 1, 2, 1, 1), -- Shoulders of the Forlorn Protector
(50217, 65088, 0, 1, 2, 1, 1), -- Shoulders of the Forlorn Conqueror
(50217, 65089, 0, 1, 2, 1, 1), -- Shoulders of the Forlorn Vanquisher
(50231, 63041, 1, 1, 0, 1, 1), -- Reins of the Drake of the South Wind
(50231, 66998, 100, 1, 0, 1, 1), -- Essence of the Forlorn
(50231, 65378, 0, 1, 1, 1, 1), -- Star Chaser Legguards
(50231, 65380, 0, 1, 1, 1, 1), -- Thunder Wall Greaves
(50231, 65382, 0, 1, 1, 1, 1), -- Cloudburst Ring
(50231, 65384, 0, 1, 1, 1, 1), -- Gale Rouser Leggings
(50231, 65386, 0, 1, 1, 1, 1), -- Lightning Well Legguards
(50231, 68131, 0, 1, 1, 1, 1), -- Stormwake, the Tempest's Reach
(50231, 69878, 0, 1, 1, 1, 1), -- Permafrost Cape
(50231, 69880, 0, 1, 1, 1, 1), -- Mistral Pendant
(50231, 69882, 0, 1, 1, 1, 1), -- Planetary Amulet
(50231, 69884, 0, 1, 1, 1, 1), -- Mistral Drape
(50231, 65000, 0, 1, 2, 1, 1), -- Crown of the Forlorn Protector
(50231, 65002, 0, 1, 2, 1, 1), -- Crown of the Forlorn Vanquisher
(50231, 65088, 0, 1, 2, 1, 1), -- Shoulders of the Forlorn Conqueror
(50231, 65001, 0, 1, 3, 1, 1), -- Crown of the Forlorn Conqueror
(50231, 65087, 0, 1, 3, 1, 1), -- Shoulders of the Forlorn Protector
(50231, 65089, 0, 1, 3, 1, 1), -- Shoulders of the Forlorn Vanquisher
(50231, 65379, 0, 1, 4, 1, 1), -- Sky Strider Greaves
(50231, 65381, 0, 1, 4, 1, 1), -- Wind Stalker Leggings
(50231, 65383, 0, 1, 4, 1, 1), -- Soul Breath Leggings
(50231, 65385, 0, 1, 4, 1, 1), -- Tempest Keeper Leggings
(50231, 68130, 0, 1, 4, 1, 1), -- Stormwake, the Tempest's Reach
(50231, 68132, 0, 1, 4, 1, 1), -- Stormwake, the Tempest's Reach
(50231, 69879, 0, 1, 4, 1, 1), -- Cloudburst Cloak
(50231, 69881, 0, 1, 4, 1, 1), -- Planetary Drape
(50231, 69883, 0, 1, 4, 1, 1), -- Permafrost Choker
(50231, 69885, 0, 1, 4, 1, 1); -- Cloudburst Necklace

DELETE FROM `reference_loot_template` WHERE `entry` IN (63494, 65367, 73479);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(63494, 63488, 0, 1, 1, 1, 1), -- Mistral Circle
(63494, 63489, 0, 1, 1, 1, 1), -- Permafrost Signet
(63494, 63490, 0, 1, 1, 1, 1), -- Sky Strider Belt
(63494, 63491, 0, 1, 1, 1, 1), -- Thunder Wall Belt
(63494, 63492, 0, 1, 1, 1, 1), -- Star Chaser Belt
(63494, 63493, 0, 1, 1, 1, 1), -- Wind Stalker Belt
(63494, 63494, 0, 1, 1, 1, 1), -- Planetary Band
(63494, 63495, 0, 1, 1, 1, 1), -- Tempest Keeper Belt
(63494, 63496, 0, 1, 1, 1, 1), -- Lightning Well Belt
(63494, 63497, 0, 1, 1, 1, 1), -- Gale Rouser Belt
(63494, 63498, 0, 1, 1, 1, 1), -- Soul Breath Belt
(65367, 65367, 0, 1, 1, 1, 1), -- Mistral Circle
(65367, 65368, 0, 1, 1, 1, 1), -- Star Chaser Belt
(65367, 65369, 0, 1, 1, 1, 1), -- Sky Strider Belt
(65367, 65370, 0, 1, 1, 1, 1), -- Thunder Wall Belt
(65367, 65371, 0, 1, 1, 1, 1), -- Wind Stalker Belt
(65367, 65372, 0, 1, 1, 1, 1), -- Permafrost Signet
(65367, 65373, 0, 1, 1, 1, 1), -- Planetary Band
(65367, 65374, 0, 1, 1, 1, 1), -- Gale Rouser Belt
(65367, 65375, 0, 1, 1, 1, 1), -- Tempest Keeper Belt
(65367, 65376, 0, 1, 1, 1, 1), -- Soul Breath Belt
(65367, 65377, 0, 1, 1, 1, 1), -- Lightning Well Belt
(73479, 73479, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Plate Legguards
(73479, 73481, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Plate Gauntlets
(73479, 73485, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Felweave Trousers
(73479, 73487, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Felweave Handguards
(73479, 73488, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Signet of Accuracy
(73479, 73489, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Signet of Cruelty
(73479, 73491, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Insignia of Victory
(73479, 73492, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Choker of Prowess
(73479, 73493, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Choker of Proficiency
(73479, 73494, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cloak of Prowess
(73479, 73495, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cloak of Alacrity
(73479, 73496, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Badge of Victory
(73479, 73497, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Insignia of Dominance
(73479, 73498, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Badge of Dominance
(73479, 73503, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Mail Leggings
(73479, 73505, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Mail Gauntlets
(73479, 73507, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Waistguard of Cruelty
(73479, 73509, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Linked Leggings
(73479, 73511, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Linked Gauntlets
(73479, 73514, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Ringmail Leggings
(73479, 73516, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Ringmail Gauntlets
(73479, 73518, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Armbands of Meditation
(73479, 73519, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Armbands of Prowess
(73479, 73520, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Sabatons of Meditation
(73479, 73521, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Sabatons of Alacrity
(73479, 73522, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Waistguard of Meditation
(73479, 73524, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Leather Legguards
(73479, 73526, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Leather Gloves
(73479, 73528, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Armwraps of Accuracy
(73479, 73529, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Armwraps of Alacrity
(73479, 73530, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Boots of Alacrity
(73479, 73531, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Boots of Cruelty
(73479, 73532, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Waistband of Accuracy
(73479, 73533, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Waistband of Cruelty
(73479, 73534, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Medallion of Meditation
(73479, 73535, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Medallion of Meditation
(73479, 73536, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Medallion of Tenacity
(73479, 73537, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Medallion of Tenacity
(73479, 73538, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Medallion of Cruelty
(73479, 73539, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Medallion of Cruelty
(73479, 73542, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Satin Leggings
(73479, 73544, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Satin Gloves
(73479, 73547, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Mooncloth Leggings
(73479, 73549, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Mooncloth Gloves
(73479, 73550, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Armplates of Alacrity
(73479, 73551, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Armplates of Proficiency
(73479, 73552, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Warboots of Alacrity
(73479, 73553, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Warboots of Cruelty
(73479, 73554, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Girdle of Prowess
(73479, 73555, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Girdle of Cruelty
(73479, 73557, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Ornamented Legplates
(73479, 73559, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Ornamented Gloves
(73479, 73561, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Bracers of Meditation
(73479, 73562, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Bracers of Prowess
(73479, 73563, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Greaves of Meditation
(73479, 73564, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Greaves of Alacrity
(73479, 73565, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Clasp of Meditation
(73479, 73566, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Clasp of Cruelty
(73479, 73568, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Scaled Legguards
(73479, 73570, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Scaled Gauntlets
(73479, 73574, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Silk Trousers
(73479, 73576, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Silk Handguards
(73479, 73581, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Chain Leggings
(73479, 73583, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Chain Gauntlets
(73479, 73585, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Wristguards of Accuracy
(73479, 73586, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Wristguards of Alacrity
(73479, 73587, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Sabatons of Alacrity
(73479, 73588, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Sabatons of Cruelty
(73479, 73589, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Links of Accuracy
(73479, 73590, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Links of Cruelty
(73479, 73591, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Emblem of Meditation
(73479, 73592, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Emblem of Tenacity
(73479, 73593, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Emblem of Cruelty
(73479, 73597, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Wyrmhide Legguards
(73479, 73599, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Wyrmhide Gloves
(73479, 73600, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Bindings of Prowess
(73479, 73601, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Footguards of Alacrity
(73479, 73602, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Belt of Cruelty
(73479, 73605, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Kodohide Legguards
(73479, 73607, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Kodohide Gloves
(73479, 73608, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Bindings of Meditation
(73479, 73609, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Footguards of Meditation
(73479, 73610, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Belt of Meditation
(73479, 73613, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Dragonhide Legguards
(73479, 73615, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Dragonhide Gloves
(73479, 73617, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Dreadplate Legguards
(73479, 73619, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Dreadplate Gauntlets
(73479, 73621, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Band of Meditation
(73479, 73622, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Band of Accuracy
(73479, 73623, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Band of Cruelty
(73479, 73625, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Pendant of Meditation
(73479, 73626, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Pendant of Diffusion
(73479, 73627, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Pendant of Alacrity
(73479, 73628, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Drape of Meditation
(73479, 73629, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Drape of Diffusion
(73479, 73630, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Drape of Prowess
(73479, 73631, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cuffs of Meditation
(73479, 73632, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cuffs of Prowess
(73479, 73633, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cuffs of Accuracy
(73479, 73634, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Treads of Meditation
(73479, 73635, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Treads of Alacrity
(73479, 73636, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Treads of Cruelty
(73479, 73637, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cord of Meditation
(73479, 73638, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cord of Accuracy
(73479, 73639, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cord of Cruelty
(73479, 73640, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Ring of Accuracy
(73479, 73641, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Ring of Cruelty
(73479, 73643, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Insignia of Conquest
(73479, 73644, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Necklace of Prowess
(73479, 73645, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Necklace of Proficiency
(73479, 73646, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cape of Prowess
(73479, 73647, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Cape of Cruelty
(73479, 73648, 0, 1, 1, 1, 1), -- Cataclysmic Gladiator's Badge of Conquest
(73479, 76212, 0, 1, 1, 1, 1), -- Time Lord's Gloves
(73479, 76214, 0, 1, 1, 1, 1), -- Time Lord's Leggings
(73479, 76341, 0, 1, 1, 1, 1), -- Leggings of the Faceless Shroud
(73479, 76343, 0, 1, 1, 1, 1), -- Gloves of the Faceless Shroud
(73479, 76346, 0, 1, 1, 1, 1), -- Leggings of Dying Light
(73479, 76348, 0, 1, 1, 1, 1), -- Gloves of Dying Light
(73479, 76357, 0, 1, 1, 1, 1), -- Handwraps of Dying Light
(73479, 76359, 0, 1, 1, 1, 1), -- Legwraps of Dying Light
(73479, 76749, 0, 1, 1, 1, 1), -- Deep Earth Handwraps
(73479, 76751, 0, 1, 1, 1, 1), -- Deep Earth Legwraps
(73479, 76757, 0, 1, 1, 1, 1), -- Spiritwalker's Handwraps
(73479, 76759, 0, 1, 1, 1, 1), -- Spiritwalker's Legwraps
(73479, 76766, 0, 1, 1, 1, 1), -- Gloves of Radiant Glory
(73479, 76768, 0, 1, 1, 1, 1), -- Greaves of Radiant Glory
(73479, 76875, 0, 1, 1, 1, 1), -- Gauntlets of Radiant Glory
(73479, 76877, 0, 1, 1, 1, 1), -- Legplates of Radiant Glory
(73479, 76975, 0, 1, 1, 1, 1), -- Necrotic Boneplate Gauntlets
(73479, 76977, 0, 1, 1, 1, 1), -- Necrotic Boneplate Greaves
(73479, 76985, 0, 1, 1, 1, 1), -- Colossal Dragonplate Gauntlets
(73479, 76986, 0, 1, 1, 1, 1), -- Colossal Dragonplate Legplates
(73479, 76989, 0, 1, 1, 1, 1), -- Colossal Dragonplate Handguards
(73479, 76991, 0, 1, 1, 1, 1), -- Colossal Dragonplate Legguards
(73479, 77004, 0, 1, 1, 1, 1), -- Handguards of Radiant Glory
(73479, 77006, 0, 1, 1, 1, 1), -- Legguards of Radiant Glory
(73479, 77009, 0, 1, 1, 1, 1), -- Necrotic Boneplate Handguards
(73479, 77011, 0, 1, 1, 1, 1), -- Necrotic Boneplate Legguards
(73479, 77014, 0, 1, 1, 1, 1), -- Deep Earth Grips
(73479, 77016, 0, 1, 1, 1, 1), -- Deep Earth Legguards
(73479, 77018, 0, 1, 1, 1, 1), -- Deep Earth Gloves
(73479, 77020, 0, 1, 1, 1, 1), -- Deep Earth Leggings
(73479, 77024, 0, 1, 1, 1, 1), -- Blackfang Battleweave Gloves
(73479, 77026, 0, 1, 1, 1, 1), -- Blackfang Battleweave Legguards
(73479, 77029, 0, 1, 1, 1, 1), -- Wyrmstalker's Gloves
(73479, 77031, 0, 1, 1, 1, 1), -- Wyrmstalker's Legguards
(73479, 77036, 0, 1, 1, 1, 1), -- Spiritwalker's Kilt
(73479, 77038, 0, 1, 1, 1, 1), -- Spiritwalker's Gloves
(73479, 77041, 0, 1, 1, 1, 1), -- Spiritwalker's Grips
(73479, 77043, 0, 1, 1, 1, 1); -- Spiritwalker's Legguards
