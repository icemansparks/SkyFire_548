-- The Protectors of the Endless and the Sha of Fear in the Terrace of Endless Spring: 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- These bosses had one template for every mode, with 25 to 75 single items on it. It gets the 10-man normal list, and the harder modes
-- get a copy of it under entry * 10 + slot; only the loot differs. Health and damage stay those of the 10-man template.
-- Protector Kaolan holds the Elite lists, the reward for killing him last.

DELETE FROM `creature_template` WHERE `entry` IN (
    605831, 605832, 605833, 605851, 605852, 605853, 605861, 605862, 605863, 609991, 609992, 609993);
INSERT INTO `creature_template` (
    `entry`, `difficulty_entry_1`, `difficulty_entry_2`, `difficulty_entry_3`, `KillCredit1`, `KillCredit2`, `modelid1`, `modelid2`,
    `modelid3`, `modelid4`, `name`, `subname`, `IconName`, `gossip_menu_id`, `minlevel`, `maxlevel`,
    `exp`, `exp_unk`, `faction_A`, `faction_H`, `npcflag`, `speed_walk`, `speed_run`, `scale`,
    `npc_rank`, `mindmg`, `maxdmg`, `dmgschool`, `attackpower`, `dmg_multiplier`, `baseattacktime`, `rangeattacktime`,
    `unit_class`, `unit_flags`, `unit_flags2`, `dynamicflags`, `family`, `trainer_type`, `trainer_class`, `trainer_race`,
    `minrangedmg`, `maxrangedmg`, `rangedattackpower`, `type`, `type_flags`, `type_flags2`, `lootid`, `pickpocketloot`,
    `skinloot`, `resistance1`, `resistance2`, `resistance3`, `resistance4`, `resistance5`, `resistance6`, `spell1`,
    `spell2`, `spell3`, `spell4`, `spell5`, `spell6`, `spell7`, `spell8`, `PetSpellDataId`,
    `VehicleId`, `mingold`, `maxgold`, `AIName`, `MovementType`, `InhabitType`, `HoverHeight`, `Health_mod`,
    `Mana_mod`, `Mana_mod_extra`, `Armor_mod`, `RacialLeader`, `questItem1`, `questItem2`, `questItem3`, `questItem4`,
    `questItem5`, `questItem6`, `movementId`, `RegenHealth`, `mechanic_immune_mask`, `flags_extra`, `ScriptName`, `ModLevel`,
    `detection_range`, `WDBVerified`)
SELECT
    n.`entry` * 10 + s.`slot`, 0, 0, 0, n.`KillCredit1`, n.`KillCredit2`, n.`modelid1`, n.`modelid2`,
    n.`modelid3`, n.`modelid4`, n.`name`, n.`subname`, n.`IconName`, n.`gossip_menu_id`, n.`minlevel`, n.`maxlevel`,
    n.`exp`, n.`exp_unk`, n.`faction_A`, n.`faction_H`, n.`npcflag`, n.`speed_walk`, n.`speed_run`, n.`scale`,
    n.`npc_rank`, n.`mindmg`, n.`maxdmg`, n.`dmgschool`, n.`attackpower`, n.`dmg_multiplier`, n.`baseattacktime`, n.`rangeattacktime`,
    n.`unit_class`, n.`unit_flags`, n.`unit_flags2`, n.`dynamicflags`, n.`family`, n.`trainer_type`, n.`trainer_class`, n.`trainer_race`,
    n.`minrangedmg`, n.`maxrangedmg`, n.`rangedattackpower`, n.`type`, n.`type_flags`, n.`type_flags2`, n.`entry` * 10 + s.`slot`, n.`pickpocketloot`,
    n.`skinloot`, n.`resistance1`, n.`resistance2`, n.`resistance3`, n.`resistance4`, n.`resistance5`, n.`resistance6`, n.`spell1`,
    n.`spell2`, n.`spell3`, n.`spell4`, n.`spell5`, n.`spell6`, n.`spell7`, n.`spell8`, n.`PetSpellDataId`,
    n.`VehicleId`, n.`mingold`, n.`maxgold`, '', n.`MovementType`, n.`InhabitType`, n.`HoverHeight`, n.`Health_mod`,
    n.`Mana_mod`, n.`Mana_mod_extra`, n.`Armor_mod`, n.`RacialLeader`, n.`questItem1`, n.`questItem2`, n.`questItem3`, n.`questItem4`,
    n.`questItem5`, n.`questItem6`, n.`movementId`, n.`RegenHealth`, n.`mechanic_immune_mask`, n.`flags_extra`, '', n.`ModLevel`,
    n.`detection_range`, n.`WDBVerified`
FROM `creature_template` n
CROSS JOIN (SELECT 1 AS `slot` UNION ALL SELECT 2 UNION ALL SELECT 3) s
WHERE n.`entry` IN (60583, 60585, 60586, 60999);

UPDATE `creature_template` SET `difficulty_entry_1` = `entry` * 10 + 1, `difficulty_entry_2` = `entry` * 10 + 2, `difficulty_entry_3` = `entry` * 10 + 3
WHERE `entry` IN (60583, 60585, 60586, 60999);

DELETE FROM `creature_loot_template` WHERE `entry` IN (
    60583, 60585, 60586, 60999,
    605831, 605832, 605833, 605851, 605852, 605853, 605861, 605862, 605863, 609991, 609992, 609993);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(60583, 90517, 100, 1, 0, -90517, 2), -- Protector Kaolan, 10-man: 2 rolls on list 90517
(60585, 86231, 100, 1, 0, -86231, 2), -- Elder Regail, 10-man: 2 rolls on list 86231
(60586, 86231, 100, 1, 0, -86231, 2), -- Elder Asani, 10-man: 2 rolls on list 86231
(60999, 89234, 100, 1, 1, -89234, 1), -- Sha of Fear, 10-man: 1 roll on list 89234
(60999, 89887, 100, 1, 0, -89887, 1), -- Sha of Fear, 10-man: 1 roll on list 89887
(605831, 90517, 100, 1, 0, -90517, 6), -- Protector Kaolan, 25-man: 6 rolls on list 90517
(605832, 90503, 100, 1, 0, -90503, 2), -- Protector Kaolan, 10-man heroic: 2 rolls on list 90503
(605833, 90503, 100, 1, 0, -90503, 6), -- Protector Kaolan, 25-man heroic: 6 rolls on list 90503
(605851, 86231, 100, 1, 0, -86231, 6), -- Elder Regail, 25-man: 6 rolls on list 86231
(605852, 87144, 100, 1, 0, -87144, 2), -- Elder Regail, 10-man heroic: 2 rolls on list 87144
(605853, 87144, 100, 1, 0, -87144, 6), -- Elder Regail, 25-man heroic: 6 rolls on list 87144
(605861, 86231, 100, 1, 0, -86231, 6), -- Elder Asani, 25-man: 6 rolls on list 86231
(605862, 87144, 100, 1, 0, -87144, 2), -- Elder Asani, 10-man heroic: 2 rolls on list 87144
(605863, 87144, 100, 1, 0, -87144, 6), -- Elder Asani, 25-man heroic: 6 rolls on list 87144
(609991, 89234, 100, 1, 1, -89234, 3), -- Sha of Fear, 25-man: 3 rolls on list 89234
(609991, 89887, 100, 1, 0, -89887, 3), -- Sha of Fear, 25-man: 3 rolls on list 89887
(609992, 89260, 100, 1, 1, -89260, 1), -- Sha of Fear, 10-man heroic: 1 roll on list 89260
(609992, 89949, 100, 1, 0, -89949, 1), -- Sha of Fear, 10-man heroic: 1 roll on list 89949
(609993, 89260, 100, 1, 1, -89260, 3), -- Sha of Fear, 25-man heroic: 3 rolls on list 89260
(609993, 89949, 100, 1, 0, -89949, 3); -- Sha of Fear, 25-man heroic: 3 rolls on list 89949

DELETE FROM `reference_loot_template` WHERE `entry` IN (86231, 87144, 89234, 89260, 89887, 89949, 90503, 90517);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(86231, 86230, 7, 1, 1, 1, 1), -- Bracers of Defiled Earth
(86231, 86231, 9, 1, 1, 1, 1), -- Regail's Band of the Endless
(86231, 86232, 7, 1, 1, 1, 1), -- Deepwater Greatboots
(86231, 86233, 7, 1, 1, 1, 1), -- Shackle of Eversparks
(86231, 86234, 7, 1, 1, 1, 1), -- Kaolan's Withering Necklace
(86231, 86315, 7, 1, 1, 1, 1), -- Watersoul Signet
(86231, 86316, 7, 1, 1, 1, 1), -- Cloak of Overwhelming Corruption
(86231, 86317, 7, 1, 1, 1, 1), -- Cuffs of the Corrupted Waters
(86231, 86318, 7, 1, 1, 1, 1), -- Casque of Expelled Corruption
(86231, 86319, 7, 1, 1, 1, 1), -- Lightning Prisoner's Boots
(86231, 86320, 7, 1, 1, 1, 1), -- Asani's Uncleansed Sandals
(86231, 86390, 7, 1, 1, 1, 1), -- Regail's Crackling Dagger
(86231, 89841, 7, 1, 1, 1, 1), -- Legguards of Failing Purification
(86231, 89885, 7, 1, 1, 1, 1), -- Waterborne Shoulderguards
(87144, 87144, 9, 1, 1, 1, 1), -- Regail's Band of the Endless
(87144, 87145, 7, 1, 1, 1, 1), -- Bracers of Defiled Earth
(87144, 87146, 7, 1, 1, 1, 1), -- Deepwater Greatboots
(87144, 87147, 7, 1, 1, 1, 1), -- Shackle of Eversparks
(87144, 87148, 7, 1, 1, 1, 1), -- Kaolan's Withering Necklace
(87144, 87149, 7, 1, 1, 1, 1), -- Cuffs of the Corrupted Waters
(87144, 87150, 7, 1, 1, 1, 1), -- Cloak of Overwhelming Corruption
(87144, 87151, 7, 1, 1, 1, 1), -- Watersoul Signet
(87144, 87152, 7, 1, 1, 1, 1), -- Regail's Crackling Dagger
(87144, 87153, 7, 1, 1, 1, 1), -- Asani's Uncleansed Sandals
(87144, 87154, 7, 1, 1, 1, 1), -- Lightning Prisoner's Boots
(87144, 87155, 7, 1, 1, 1, 1), -- Casque of Expelled Corruption
(87144, 89943, 7, 1, 1, 1, 1), -- Legguards of Failing Purification
(87144, 89944, 7, 1, 1, 1, 1), -- Waterborne Shoulderguards
(89234, 89234, 34, 1, 1, 1, 1), -- Helm of the Shadowy Vanquisher
(89234, 89235, 33, 1, 1, 1, 1), -- Helm of the Shadowy Conqueror
(89234, 89236, 33, 1, 1, 1, 1), -- Helm of the Shadowy Protector
(89260, 89258, 33, 1, 1, 1, 1), -- Helm of the Shadowy Vanquisher
(89260, 89259, 33, 1, 1, 1, 1), -- Helm of the Shadowy Conqueror
(89260, 89260, 34, 1, 1, 1, 1), -- Helm of the Shadowy Protector
(89887, 86386, 14.2, 1, 1, 1, 1), -- Shin'ka, Execution of Dominion
(89887, 86387, 14.2, 1, 1, 1, 1), -- Kilrak, Jaws of Terror
(89887, 86388, 14.2, 1, 1, 1, 1), -- Essence of Terror
(89887, 86389, 14.2, 1, 1, 1, 1), -- Dreadwoven Leggings of Failure
(89887, 89839, 14.2, 1, 1, 1, 1), -- Shadowgrip Girdle
(89887, 89886, 14.2, 1, 1, 1, 1), -- Wrap of Instant Petrification
(89887, 89887, 14.8, 1, 1, 1, 1), -- Robes of Pinioned Eyes
(89949, 87173, 14.2, 1, 1, 1, 1), -- Kilrak, Jaws of Terror
(89949, 87174, 14.2, 1, 1, 1, 1), -- Dreadwoven Leggings of Failure
(89949, 87175, 14.2, 1, 1, 1, 1), -- Essence of Terror
(89949, 87176, 14.2, 1, 1, 1, 1), -- Shin'ka, Execution of Dominion
(89949, 89949, 14.8, 1, 1, 1, 1), -- Robes of Pinioned Eyes
(89949, 89950, 14.2, 1, 1, 1, 1), -- Wrap of Instant Petrification
(89949, 89951, 14.2, 1, 1, 1, 1), -- Shadowgrip Girdle
(90503, 90503, 9, 1, 1, 1, 1), -- Regail's Band of the Endless
(90503, 90504, 7, 1, 1, 1, 1), -- Legguards of Failing Purification
(90503, 90505, 7, 1, 1, 1, 1), -- Waterborne Shoulderguards
(90503, 90506, 7, 1, 1, 1, 1), -- Bracers of Defiled Earth
(90503, 90507, 7, 1, 1, 1, 1), -- Deepwater Greatboots
(90503, 90508, 7, 1, 1, 1, 1), -- Shackle of Eversparks
(90503, 90509, 7, 1, 1, 1, 1), -- Kaolan's Withering Necklace
(90503, 90510, 7, 1, 1, 1, 1), -- Cuffs of the Corrupted Waters
(90503, 90511, 7, 1, 1, 1, 1), -- Watersoul Signet
(90503, 90512, 7, 1, 1, 1, 1), -- Cloak of Overwhelming Corruption
(90503, 90513, 7, 1, 1, 1, 1), -- Regail's Crackling Dagger
(90503, 90514, 7, 1, 1, 1, 1), -- Asani's Uncleansed Sandals
(90503, 90515, 7, 1, 1, 1, 1), -- Lightning Prisoner's Boots
(90503, 90516, 7, 1, 1, 1, 1), -- Casque of Expelled Corruption
(90517, 90517, 9, 1, 1, 1, 1), -- Regail's Band of the Endless
(90517, 90518, 7, 1, 1, 1, 1), -- Legguards of Failing Purification
(90517, 90519, 7, 1, 1, 1, 1), -- Waterborne Shoulderguards
(90517, 90520, 7, 1, 1, 1, 1), -- Bracers of Defiled Earth
(90517, 90521, 7, 1, 1, 1, 1), -- Deepwater Greatboots
(90517, 90522, 7, 1, 1, 1, 1), -- Shackle of Eversparks
(90517, 90523, 7, 1, 1, 1, 1), -- Kaolan's Withering Necklace
(90517, 90524, 7, 1, 1, 1, 1), -- Cuffs of the Corrupted Waters
(90517, 90525, 7, 1, 1, 1, 1), -- Watersoul Signet
(90517, 90526, 7, 1, 1, 1, 1), -- Cloak of Overwhelming Corruption
(90517, 90527, 7, 1, 1, 1, 1), -- Regail's Crackling Dagger
(90517, 90528, 7, 1, 1, 1, 1), -- Asani's Uncleansed Sandals
(90517, 90529, 7, 1, 1, 1, 1), -- Lightning Prisoner's Boots
(90517, 90530, 7, 1, 1, 1, 1); -- Casque of Expelled Corruption
