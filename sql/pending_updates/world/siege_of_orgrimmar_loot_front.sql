-- The Fallen Protectors, Galakras, Iron Juggernaut and the Kor'kron Dark Shaman in the Siege of Orgrimmar: 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- These bosses had one template for every mode and so gave the 10-man normal list everywhere. The harder modes get a copy of it
-- under entry * 10 + slot; only the loot differs. Health and damage stay those of the 10-man template.

DELETE FROM `creature_template` WHERE `entry` IN (
    714751, 714752, 714753, 722491, 722492, 722493, 714661, 714662, 714663, 718591, 718592, 718593);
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
WHERE n.`entry` IN (71475, 72249, 71466, 71859);

UPDATE `creature_template` SET `difficulty_entry_1` = `entry` * 10 + 1, `difficulty_entry_2` = `entry` * 10 + 2, `difficulty_entry_3` = `entry` * 10 + 3
WHERE `entry` IN (71475, 72249, 71466, 71859);

DELETE FROM `creature_loot_template` WHERE `entry` IN (
    714751, 714752, 714753, 722491, 722492, 722493, 714661, 714662, 714663, 718591, 718592, 718593);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(714661, 103908, 100, 1, 0, -103908, 6), -- Iron Juggernaut, 25-man: 6 rolls on list 103908
(714662, 104508, 100, 1, 0, -104508, 2), -- Iron Juggernaut, 10-man heroic: 2 rolls on list 104508
(714662, 105856, 8, 1, 0, 1, 1), -- Iron Juggernaut, 10-man heroic: Echoes of War
(714663, 104508, 100, 1, 0, -104508, 6), -- Iron Juggernaut, 25-man heroic: 6 rolls on list 104508
(714663, 105856, 8, 1, 0, 1, 1), -- Iron Juggernaut, 25-man heroic: Echoes of War
(714751, 103775, 100, 1, 0, -103775, 6), -- Rook Stonetoe, 25-man: 6 rolls on list 103775
(714752, 104434, 100, 1, 0, -104434, 2), -- Rook Stonetoe, 10-man heroic: 2 rolls on list 104434
(714752, 105856, 8, 1, 0, 1, 1), -- Rook Stonetoe, 10-man heroic: Echoes of War
(714753, 104434, 100, 1, 0, -104434, 6), -- Rook Stonetoe, 25-man heroic: 6 rolls on list 104434
(714753, 105856, 8, 1, 0, 1, 1), -- Rook Stonetoe, 25-man heroic: Echoes of War
(718591, 103926, 100, 1, 0, -103926, 6), -- Earthbreaker Haromm, 25-man: 6 rolls on list 103926
(718591, 105751, 4, 1, 0, 1, 1), -- Earthbreaker Haromm, 25-man: Kor'kron Shaman's Treasure
(718592, 104539, 100, 1, 0, -104539, 2), -- Earthbreaker Haromm, 10-man heroic: 2 rolls on list 104539
(718592, 105751, 7, 1, 0, 1, 1), -- Earthbreaker Haromm, 10-man heroic: Kor'kron Shaman's Treasure
(718592, 105856, 8, 1, 0, 1, 1), -- Earthbreaker Haromm, 10-man heroic: Echoes of War
(718593, 104539, 100, 1, 0, -104539, 6), -- Earthbreaker Haromm, 25-man heroic: 6 rolls on list 104539
(718593, 105751, 7, 1, 0, 1, 1), -- Earthbreaker Haromm, 25-man heroic: Kor'kron Shaman's Treasure
(718593, 105856, 8, 1, 0, 1, 1), -- Earthbreaker Haromm, 25-man heroic: Echoes of War
(722491, 103875, 100, 1, 0, -103875, 6), -- Galakras, 25-man: 6 rolls on list 103875
(722492, 104503, 100, 1, 0, -104503, 2), -- Galakras, 10-man heroic: 2 rolls on list 104503
(722492, 105856, 8, 1, 0, 1, 1), -- Galakras, 10-man heroic: Echoes of War
(722493, 104503, 100, 1, 0, -104503, 6), -- Galakras, 25-man heroic: 6 rolls on list 104503
(722493, 105856, 8, 1, 0, 1, 1); -- Galakras, 25-man heroic: Echoes of War

DELETE FROM `reference_loot_template` WHERE `entry` IN (103775, 103875, 103908, 103926, 104434, 104503, 104508, 104539);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(103775, 102296, 3.57, 1, 1, 1, 1), -- Rook's Unlucky Talisman
(103775, 103775, 3.57, 1, 1, 1, 1), -- Softfoot's Last Resort
(103775, 103776, 3.57, 1, 1, 1, 1), -- Death Lotus Crossbow
(103775, 103777, 3.57, 1, 1, 1, 1), -- Stonetoe's Tormented Treads
(103775, 103780, 3.57, 1, 1, 1, 1), -- Grips of Unending Anguish
(103775, 103783, 3.57, 1, 1, 1, 1), -- Darkfallen Shoulderplates
(103775, 103787, 3.57, 1, 1, 1, 1), -- Poisonbinder Girth
(103775, 103790, 3.57, 1, 1, 1, 1), -- Shockstriker Gauntlets
(103775, 103793, 3.57, 1, 1, 1, 1), -- Sorrowpath Signet
(103775, 103799, 3.57, 1, 1, 1, 1), -- Gloomwrap Greatcloak
(103775, 103801, 3.57, 1, 1, 1, 1), -- Purehearted Cricket Cage
(103775, 103802, 3.57, 1, 1, 1, 1), -- Robes of the Tendered Heart
(103775, 103804, 3.57, 1, 1, 1, 1), -- Sha-Seared Sandals
(103775, 103807, 3.57, 1, 1, 1, 1), -- Shoulderpads of Dou Dou Chong
(103775, 103809, 3.57, 1, 1, 1, 1), -- Lifebane Bracers
(103775, 103812, 3.61, 1, 1, 1, 1), -- Sabatons of Defilement
(103775, 103815, 3.57, 1, 1, 1, 1), -- Shoulderguards of Dark Meditations
(103775, 103817, 3.57, 1, 1, 1, 1), -- Grips of the Fallen Council
(103775, 103820, 3.57, 1, 1, 1, 1), -- Gaze of Echoing Despair
(103775, 103822, 3.57, 1, 1, 1, 1), -- Petrified Pennyroyal Ring
(103775, 103924, 3.57, 1, 1, 1, 1), -- Shoulders of the Roiling Inferno
(103775, 105180, 1.19, 1, 1, 1, 1), -- Death Lotus Crossbow
(103775, 105181, 1.19, 1, 1, 1, 1), -- Softfoot's Last Resort
(103775, 105182, 1.19, 1, 1, 1, 1), -- Stonetoe's Tormented Treads
(103775, 105183, 1.19, 1, 1, 1, 1), -- Grips of Unending Anguish
(103775, 105184, 1.19, 1, 1, 1, 1), -- Poisonbinder Girth
(103775, 105185, 1.19, 1, 1, 1, 1), -- Darkfallen Shoulderplates
(103775, 105186, 1.19, 1, 1, 1, 1), -- Shockstriker Gauntlets
(103775, 105187, 1.19, 1, 1, 1, 1), -- Sorrowpath Signet
(103775, 105188, 1.19, 1, 1, 1, 1), -- Gloomwrap Greatcloak
(103775, 105189, 1.19, 1, 1, 1, 1), -- Rook's Unlucky Talisman
(103775, 105190, 1.19, 1, 1, 1, 1), -- Sha-Seared Sandals
(103775, 105191, 1.19, 1, 1, 1, 1), -- Robes of the Tendered Heart
(103775, 105192, 1.19, 1, 1, 1, 1), -- Shoulderpads of Dou Dou Chong
(103775, 105193, 1.19, 1, 1, 1, 1), -- Lifebane Bracers
(103775, 105194, 1.19, 1, 1, 1, 1), -- Petrified Pennyroyal Ring
(103775, 105195, 1.19, 1, 1, 1, 1), -- Purehearted Cricket Cage
(103775, 105196, 1.19, 1, 1, 1, 1), -- Shoulders of the Roiling Inferno
(103775, 105197, 1.19, 1, 1, 1, 1), -- Sabatons of Defilement
(103775, 105198, 1.19, 1, 1, 1, 1), -- Shoulderguards of Dark Meditations
(103775, 105199, 1.19, 1, 1, 1, 1), -- Grips of the Fallen Council
(103775, 105200, 1.19, 1, 1, 1, 1), -- Gaze of Echoing Despair
(103875, 102298, 3.4125, 1, 1, 1, 1), -- Evil Eye of Galakras
(103875, 103743, 3.4125, 1, 1, 1, 1), -- Arcsmasher Bracers
(103875, 103748, 3.4125, 1, 1, 1, 1), -- Krugruk's Rigid Shoulderplates
(103875, 103756, 3.4125, 1, 1, 1, 1), -- Shoulderpads of Pulsing Protection
(103875, 103765, 3.4125, 1, 1, 1, 1), -- Grips of Tidal Force
(103875, 103778, 3.4125, 1, 1, 1, 1), -- Unrepentant Heels
(103875, 103805, 3.4125, 1, 1, 1, 1), -- Bone-Inlaid Sandals
(103875, 103823, 3.4125, 1, 1, 1, 1), -- Extinguished Ember of Galakras
(103875, 103831, 3.4125, 1, 1, 1, 1), -- Korgra's Venom-Soaked Gauntlets
(103875, 103842, 3.4125, 1, 1, 1, 1), -- Swift Serpent Signet
(103875, 103850, 3.4125, 1, 1, 1, 1), -- Scalebane Bracers
(103875, 103865, 3.4125, 1, 1, 1, 1), -- Smoldering Drakescale Bracers
(103875, 103875, 3.4125, 1, 1, 1, 1), -- Drakebinder Greatstaff
(103875, 103885, 3.4125, 1, 1, 1, 1), -- Dagryn's Discarded Longbow
(103875, 103887, 3.4125, 1, 1, 1, 1), -- Cannoneer's Multipocket Gunbelt
(103875, 103889, 3.4125, 1, 1, 1, 1), -- Dagryn's Fuselight Bracers
(103875, 103892, 3.4125, 1, 1, 1, 1), -- Thranok's Shattering Helm
(103875, 103894, 3.4125, 1, 1, 1, 1), -- Galakrond Control Band
(103875, 103900, 3.4125, 1, 1, 1, 1), -- Flameslinger's Fiery Cowl
(103875, 103902, 3.4125, 1, 1, 1, 1), -- Skydancer Boots
(103875, 103905, 3.4125, 1, 1, 1, 1), -- Dragonmaw Emergency Strap
(103875, 103907, 3.3625, 1, 1, 1, 1), -- Windfire Legplates
(103875, 105233, 1.1375, 1, 1, 1, 1), -- Dagryn's Discarded Longbow
(103875, 105234, 1.1375, 1, 1, 1, 1), -- Swift Serpent Signet
(103875, 105235, 1.1375, 1, 1, 1, 1), -- Unrepentant Heels
(103875, 105236, 1.0875, 1, 1, 1, 1), -- Korgra's Venom-Soaked Gauntlets
(103875, 105237, 1.1375, 1, 1, 1, 1), -- Cannoneer's Multipocket Gunbelt
(103875, 105238, 1.1375, 1, 1, 1, 1), -- Dagryn's Fuselight Bracers
(103875, 105239, 1.1375, 1, 1, 1, 1), -- Thranok's Shattering Helm
(103875, 105240, 1.1375, 1, 1, 1, 1), -- Arcsmasher Bracers
(103875, 105241, 1.1375, 1, 1, 1, 1), -- Krugruk's Rigid Shoulderplates
(103875, 105242, 1.1375, 1, 1, 1, 1), -- Evil Eye of Galakras
(103875, 105243, 1.1375, 1, 1, 1, 1), -- Galakrond Control Band
(103875, 105244, 1.1375, 1, 1, 1, 1), -- Bone-Inlaid Sandals
(103875, 105245, 1.1375, 1, 1, 1, 1), -- Scalebane Bracers
(103875, 105246, 1.1375, 1, 1, 1, 1), -- Flameslinger's Fiery Cowl
(103875, 105247, 1.1375, 1, 1, 1, 1), -- Skydancer Boots
(103875, 105248, 1.1375, 1, 1, 1, 1), -- Shoulderpads of Pulsing Protection
(103875, 105249, 1.1375, 1, 1, 1, 1), -- Extinguished Ember of Galakras
(103875, 105250, 1.1375, 1, 1, 1, 1), -- Drakebinder Greatstaff
(103875, 105251, 1.1375, 1, 1, 1, 1), -- Dragonmaw Emergency Strap
(103875, 105252, 1.1375, 1, 1, 1, 1), -- Grips of Tidal Force
(103875, 105253, 1.1375, 1, 1, 1, 1), -- Smoldering Drakescale Bracers
(103875, 105254, 1.1375, 1, 1, 1, 1), -- Windfire Legplates
(103908, 102297, 3.4125, 1, 1, 1, 1), -- Juggernaut's Focusing Crystal
(103908, 103731, 3.4125, 1, 1, 1, 1), -- Minelayer's Padded Boots
(103908, 103735, 3.4125, 1, 1, 1, 1), -- Tar-Coated Gauntlets
(103908, 103739, 3.4125, 1, 1, 1, 1), -- Wall-Borer Bracers
(103908, 103754, 3.4125, 1, 1, 1, 1), -- Earthripper Gloves
(103908, 103759, 3.4125, 1, 1, 1, 1), -- Castlebreaker Bracers
(103908, 103767, 3.4125, 1, 1, 1, 1), -- Borer Drill Boots
(103908, 103773, 3.4125, 1, 1, 1, 1), -- Laser-Slice Signet
(103908, 103782, 3.4125, 1, 1, 1, 1), -- Precision Cutters
(103908, 103788, 3.4125, 1, 1, 1, 1), -- Demolisher's Reinforced Belt
(103908, 103811, 3.4125, 1, 1, 1, 1), -- Bracers of the Broken Fault
(103908, 103813, 3.4125, 1, 1, 1, 1), -- Treads of Autonomic Motion
(103908, 103863, 3.4125, 1, 1, 1, 1), -- Cavemaker Wristguards
(103908, 103898, 3.3625, 1, 1, 1, 1), -- Belt of Ominous Trembles
(103908, 103908, 3.4125, 1, 1, 1, 1), -- Seismic Bore
(103908, 103909, 3.4125, 1, 1, 1, 1), -- Laser Burn Bracers
(103908, 103912, 3.4125, 1, 1, 1, 1), -- Ricocheting Shoulderguards
(103908, 103914, 3.4125, 1, 1, 1, 1), -- Earthbreaker's Steaming Chestplate
(103908, 103916, 3.4125, 1, 1, 1, 1), -- Juggernaut's Ignition Keys
(103908, 103918, 3.4125, 1, 1, 1, 1), -- Juggernaut's Power Core
(103908, 103921, 3.4125, 1, 1, 1, 1), -- Leggings of Furious Flame
(103908, 103922, 3.4125, 1, 1, 1, 1), -- Shock Pulse Robes
(103908, 105255, 1.1375, 1, 1, 1, 1), -- Seismic Bore
(103908, 105256, 1.1375, 1, 1, 1, 1), -- Laser Burn Bracers
(103908, 105257, 1.1375, 1, 1, 1, 1), -- Ricocheting Shoulderguards
(103908, 105258, 1.1375, 1, 1, 1, 1), -- Minelayer's Padded Boots
(103908, 105259, 1.1375, 1, 1, 1, 1), -- Precision Cutters
(103908, 105260, 1.1375, 1, 1, 1, 1), -- Demolisher's Reinforced Belt
(103908, 105261, 1.1375, 1, 1, 1, 1), -- Wall-Borer Bracers
(103908, 105262, 1.1375, 1, 1, 1, 1), -- Tar-Coated Gauntlets
(103908, 105263, 1.1375, 1, 1, 1, 1), -- Earthbreaker's Steaming Chestplate
(103908, 105264, 1.1375, 1, 1, 1, 1), -- Juggernaut's Ignition Keys
(103908, 105265, 1.1375, 1, 1, 1, 1), -- Juggernaut's Focusing Crystal
(103908, 105266, 1.1375, 1, 1, 1, 1), -- Belt of Ominous Trembles
(103908, 105267, 1.1375, 1, 1, 1, 1), -- Leggings of Furious Flame
(103908, 105268, 1.1375, 1, 1, 1, 1), -- Bracers of the Broken Fault
(103908, 105269, 1.0875, 1, 1, 1, 1), -- Earthripper Gloves
(103908, 105270, 1.1375, 1, 1, 1, 1), -- Shock Pulse Robes
(103908, 105271, 1.1375, 1, 1, 1, 1), -- Laser-Slice Signet
(103908, 105272, 1.1375, 1, 1, 1, 1), -- Juggernaut's Power Core
(103908, 105273, 1.1375, 1, 1, 1, 1), -- Castlebreaker Bracers
(103908, 105274, 1.1375, 1, 1, 1, 1), -- Treads of Autonomic Motion
(103908, 105275, 1.1375, 1, 1, 1, 1), -- Cavemaker Wristguards
(103908, 105276, 1.1375, 1, 1, 1, 1), -- Borer Drill Boots
(103926, 102300, 3.57, 1, 1, 1, 1), -- Kardris' Toxic Totem
(103926, 102301, 3.57, 1, 1, 1, 1), -- Haromm's Talisman
(103926, 103737, 3.57, 1, 1, 1, 1), -- Breastplate of Shamanic Mirrors
(103926, 103798, 3.57, 1, 1, 1, 1), -- Bloodclaw Band
(103926, 103806, 3.61, 1, 1, 1, 1), -- Toxic Tornado Treads
(103926, 103816, 3.57, 1, 1, 1, 1), -- Shoulderguards of Foul Streams
(103926, 103866, 3.57, 1, 1, 1, 1), -- Shackles of Stinking Slime
(103926, 103868, 3.57, 1, 1, 1, 1), -- Ashflare Pendant
(103926, 103877, 3.57, 1, 1, 1, 1), -- Darkfang Mask
(103926, 103880, 3.57, 1, 1, 1, 1), -- Wolf-Rider Spurs
(103926, 103895, 3.57, 1, 1, 1, 1), -- Ring of the Iron Tomb
(103926, 103926, 3.57, 1, 1, 1, 1), -- Haromm's Frozen Crescent
(103926, 103927, 3.57, 1, 1, 1, 1), -- Damron's Belt of Darkness
(103926, 103929, 3.57, 1, 1, 1, 1), -- Riou's Vigilant Leggings
(103926, 103930, 3.57, 1, 1, 1, 1), -- Haromm's Horrifying Helm
(103926, 103932, 3.57, 1, 1, 1, 1), -- Ashen Wall Girdle
(103926, 103934, 3.57, 1, 1, 1, 1), -- Poisonmist Nightcloak
(103926, 103936, 3.57, 1, 1, 1, 1), -- Kardris' Scepter
(103926, 103938, 3.57, 1, 1, 1, 1), -- Iron Wolf Hood
(103926, 103940, 3.57, 1, 1, 1, 1), -- Belt of the Iron Prison
(103926, 103943, 3.57, 1, 1, 1, 1), -- Shoulderplates of Gushing Geysers
(103926, 105277, 1.19, 1, 1, 1, 1), -- Poisonmist Nightcloak
(103926, 105278, 1.19, 1, 1, 1, 1), -- Haromm's Talisman
(103926, 105279, 1.19, 1, 1, 1, 1), -- Damron's Belt of Darkness
(103926, 105280, 1.19, 1, 1, 1, 1), -- Riou's Vigilant Leggings
(103926, 105281, 1.19, 1, 1, 1, 1), -- Haromm's Horrifying Helm
(103926, 105282, 1.19, 1, 1, 1, 1), -- Wolf-Rider Spurs
(103926, 105283, 1.19, 1, 1, 1, 1), -- Breastplate of Shamanic Mirrors
(103926, 105284, 1.19, 1, 1, 1, 1), -- Ashen Wall Girdle
(103926, 105285, 1.19, 1, 1, 1, 1), -- Bloodclaw Band
(103926, 105286, 1.19, 1, 1, 1, 1), -- Haromm's Frozen Crescent
(103926, 105287, 1.19, 1, 1, 1, 1), -- Ring of the Iron Tomb
(103926, 105288, 1.19, 1, 1, 1, 1), -- Toxic Tornado Treads
(103926, 105289, 1.19, 1, 1, 1, 1), -- Iron Wolf Hood
(103926, 105290, 1.19, 1, 1, 1, 1), -- Ashflare Pendant
(103926, 105291, 1.19, 1, 1, 1, 1), -- Kardris' Toxic Totem
(103926, 105292, 1.19, 1, 1, 1, 1), -- Kardris' Scepter
(103926, 105293, 1.19, 1, 1, 1, 1), -- Darkfang Mask
(103926, 105294, 1.19, 1, 1, 1, 1), -- Belt of the Iron Prison
(103926, 105295, 1.19, 1, 1, 1, 1), -- Shoulderguards of Foul Streams
(103926, 105296, 1.19, 1, 1, 1, 1), -- Shackles of Stinking Slime
(103926, 105297, 1.19, 1, 1, 1, 1), -- Shoulderplates of Gushing Geysers
(104434, 104433, 3.57, 1, 1, 1, 1), -- Death Lotus Crossbow
(104434, 104434, 3.57, 1, 1, 1, 1), -- Softfoot's Last Resort
(104434, 104435, 3.57, 1, 1, 1, 1), -- Stonetoe's Tormented Treads
(104434, 104436, 3.57, 1, 1, 1, 1), -- Grips of Unending Anguish
(104434, 104437, 3.57, 1, 1, 1, 1), -- Poisonbinder Girth
(104434, 104438, 3.57, 1, 1, 1, 1), -- Darkfallen Shoulderplates
(104434, 104439, 3.57, 1, 1, 1, 1), -- Shockstriker Gauntlets
(104434, 104440, 3.57, 1, 1, 1, 1), -- Sorrowpath Signet
(104434, 104441, 3.57, 1, 1, 1, 1), -- Gloomwrap Greatcloak
(104434, 104442, 3.57, 1, 1, 1, 1), -- Rook's Unlucky Talisman
(104434, 104443, 3.57, 1, 1, 1, 1), -- Sha-Seared Sandals
(104434, 104444, 3.57, 1, 1, 1, 1), -- Robes of the Tendered Heart
(104434, 104445, 3.57, 1, 1, 1, 1), -- Shoulderpads of Dou Dou Chong
(104434, 104446, 3.57, 1, 1, 1, 1), -- Lifebane Bracers
(104434, 104447, 3.57, 1, 1, 1, 1), -- Petrified Pennyroyal Ring
(104434, 104448, 3.57, 1, 1, 1, 1), -- Purehearted Cricket Cage
(104434, 104449, 3.57, 1, 1, 1, 1), -- Shoulders of the Roiling Inferno
(104434, 104450, 3.61, 1, 1, 1, 1), -- Sabatons of Defilement
(104434, 104451, 3.57, 1, 1, 1, 1), -- Shoulderguards of Dark Meditations
(104434, 104452, 3.57, 1, 1, 1, 1), -- Grips of the Fallen Council
(104434, 104453, 3.57, 1, 1, 1, 1), -- Gaze of Echoing Despair
(104434, 105429, 1.19, 1, 1, 1, 1), -- Death Lotus Crossbow
(104434, 105430, 1.19, 1, 1, 1, 1), -- Softfoot's Last Resort
(104434, 105431, 1.19, 1, 1, 1, 1), -- Stonetoe's Tormented Treads
(104434, 105432, 1.19, 1, 1, 1, 1), -- Grips of Unending Anguish
(104434, 105433, 1.19, 1, 1, 1, 1), -- Poisonbinder Girth
(104434, 105434, 1.19, 1, 1, 1, 1), -- Darkfallen Shoulderplates
(104434, 105435, 1.19, 1, 1, 1, 1), -- Shockstriker Gauntlets
(104434, 105436, 1.19, 1, 1, 1, 1), -- Sorrowpath Signet
(104434, 105437, 1.19, 1, 1, 1, 1), -- Gloomwrap Greatcloak
(104434, 105438, 1.19, 1, 1, 1, 1), -- Rook's Unlucky Talisman
(104434, 105439, 1.19, 1, 1, 1, 1), -- Sha-Seared Sandals
(104434, 105440, 1.19, 1, 1, 1, 1), -- Robes of the Tendered Heart
(104434, 105441, 1.19, 1, 1, 1, 1), -- Shoulderpads of Dou Dou Chong
(104434, 105442, 1.19, 1, 1, 1, 1), -- Lifebane Bracers
(104434, 105443, 1.19, 1, 1, 1, 1), -- Petrified Pennyroyal Ring
(104434, 105444, 1.19, 1, 1, 1, 1), -- Purehearted Cricket Cage
(104434, 105445, 1.19, 1, 1, 1, 1), -- Shoulders of the Roiling Inferno
(104434, 105446, 1.19, 1, 1, 1, 1), -- Sabatons of Defilement
(104434, 105447, 1.19, 1, 1, 1, 1), -- Shoulderguards of Dark Meditations
(104434, 105448, 1.19, 1, 1, 1, 1), -- Grips of the Fallen Council
(104434, 105449, 1.19, 1, 1, 1, 1), -- Gaze of Echoing Despair
(104503, 104486, 3.4125, 1, 1, 1, 1), -- Dagryn's Discarded Longbow
(104503, 104487, 3.4125, 1, 1, 1, 1), -- Swift Serpent Signet
(104503, 104488, 3.4125, 1, 1, 1, 1), -- Unrepentant Heels
(104503, 104489, 3.4125, 1, 1, 1, 1), -- Korgra's Venom-Soaked Gauntlets
(104503, 104490, 3.4125, 1, 1, 1, 1), -- Cannoneer's Multipocket Gunbelt
(104503, 104491, 3.4125, 1, 1, 1, 1), -- Dagryn's Fuselight Bracers
(104503, 104492, 3.4125, 1, 1, 1, 1), -- Thranok's Shattering Helm
(104503, 104493, 3.4125, 1, 1, 1, 1), -- Arcsmasher Bracers
(104503, 104494, 3.4125, 1, 1, 1, 1), -- Krugruk's Rigid Shoulderplates
(104503, 104495, 3.4125, 1, 1, 1, 1), -- Evil Eye of Galakras
(104503, 104496, 3.4125, 1, 1, 1, 1), -- Galakrond Control Band
(104503, 104497, 3.4125, 1, 1, 1, 1), -- Bone-Inlaid Sandals
(104503, 104498, 3.4125, 1, 1, 1, 1), -- Scalebane Bracers
(104503, 104499, 3.4125, 1, 1, 1, 1), -- Flameslinger's Fiery Cowl
(104503, 104500, 3.4125, 1, 1, 1, 1), -- Skydancer Boots
(104503, 104501, 3.4125, 1, 1, 1, 1), -- Shoulderpads of Pulsing Protection
(104503, 104502, 3.4125, 1, 1, 1, 1), -- Extinguished Ember of Galakras
(104503, 104503, 3.4125, 1, 1, 1, 1), -- Drakebinder Greatstaff
(104503, 104504, 3.4125, 1, 1, 1, 1), -- Dragonmaw Emergency Strap
(104503, 104505, 3.4125, 1, 1, 1, 1), -- Grips of Tidal Force
(104503, 104506, 3.4125, 1, 1, 1, 1), -- Smoldering Drakescale Bracers
(104503, 104507, 3.3625, 1, 1, 1, 1), -- Windfire Legplates
(104503, 105482, 1.1375, 1, 1, 1, 1), -- Dagryn's Discarded Longbow
(104503, 105483, 1.1375, 1, 1, 1, 1), -- Swift Serpent Signet
(104503, 105484, 1.1375, 1, 1, 1, 1), -- Unrepentant Heels
(104503, 105485, 1.0875, 1, 1, 1, 1), -- Korgra's Venom-Soaked Gauntlets
(104503, 105486, 1.1375, 1, 1, 1, 1), -- Cannoneer's Multipocket Gunbelt
(104503, 105487, 1.1375, 1, 1, 1, 1), -- Dagryn's Fuselight Bracers
(104503, 105488, 1.1375, 1, 1, 1, 1), -- Thranok's Shattering Helm
(104503, 105489, 1.1375, 1, 1, 1, 1), -- Arcsmasher Bracers
(104503, 105490, 1.1375, 1, 1, 1, 1), -- Krugruk's Rigid Shoulderplates
(104503, 105491, 1.1375, 1, 1, 1, 1), -- Evil Eye of Galakras
(104503, 105492, 1.1375, 1, 1, 1, 1), -- Galakrond Control Band
(104503, 105493, 1.1375, 1, 1, 1, 1), -- Bone-Inlaid Sandals
(104503, 105494, 1.1375, 1, 1, 1, 1), -- Scalebane Bracers
(104503, 105495, 1.1375, 1, 1, 1, 1), -- Flameslinger's Fiery Cowl
(104503, 105496, 1.1375, 1, 1, 1, 1), -- Skydancer Boots
(104503, 105497, 1.1375, 1, 1, 1, 1), -- Shoulderpads of Pulsing Protection
(104503, 105498, 1.1375, 1, 1, 1, 1), -- Extinguished Ember of Galakras
(104503, 105499, 1.1375, 1, 1, 1, 1), -- Drakebinder Greatstaff
(104503, 105500, 1.1375, 1, 1, 1, 1), -- Dragonmaw Emergency Strap
(104503, 105501, 1.1375, 1, 1, 1, 1), -- Grips of Tidal Force
(104503, 105502, 1.1375, 1, 1, 1, 1), -- Smoldering Drakescale Bracers
(104503, 105503, 1.1375, 1, 1, 1, 1), -- Windfire Legplates
(104508, 104508, 3.4125, 1, 1, 1, 1), -- Seismic Bore
(104508, 104509, 3.4125, 1, 1, 1, 1), -- Laser Burn Bracers
(104508, 104510, 3.4125, 1, 1, 1, 1), -- Ricocheting Shoulderguards
(104508, 104511, 3.4125, 1, 1, 1, 1), -- Minelayer's Padded Boots
(104508, 104512, 3.4125, 1, 1, 1, 1), -- Precision Cutters
(104508, 104513, 3.4125, 1, 1, 1, 1), -- Demolisher's Reinforced Belt
(104508, 104514, 3.4125, 1, 1, 1, 1), -- Wall-Borer Bracers
(104508, 104515, 3.4125, 1, 1, 1, 1), -- Tar-Coated Gauntlets
(104508, 104516, 3.4125, 1, 1, 1, 1), -- Earthbreaker's Steaming Chestplate
(104508, 104517, 3.4125, 1, 1, 1, 1), -- Juggernaut's Ignition Keys
(104508, 104518, 3.4125, 1, 1, 1, 1), -- Juggernaut's Focusing Crystal
(104508, 104519, 3.3625, 1, 1, 1, 1), -- Belt of Ominous Trembles
(104508, 104520, 3.4125, 1, 1, 1, 1), -- Leggings of Furious Flame
(104508, 104521, 3.4125, 1, 1, 1, 1), -- Bracers of the Broken Fault
(104508, 104522, 3.4125, 1, 1, 1, 1), -- Earthripper Gloves
(104508, 104523, 3.4125, 1, 1, 1, 1), -- Shock Pulse Robes
(104508, 104524, 3.4125, 1, 1, 1, 1), -- Laser-Slice Signet
(104508, 104525, 3.4125, 1, 1, 1, 1), -- Juggernaut's Power Core
(104508, 104526, 3.4125, 1, 1, 1, 1), -- Castlebreaker Bracers
(104508, 104527, 3.4125, 1, 1, 1, 1), -- Treads of Autonomic Motion
(104508, 104528, 3.4125, 1, 1, 1, 1), -- Cavemaker Wristguards
(104508, 104529, 3.4125, 1, 1, 1, 1), -- Borer Drill Boots
(104508, 105504, 1.1375, 1, 1, 1, 1), -- Seismic Bore
(104508, 105505, 1.1375, 1, 1, 1, 1), -- Laser Burn Bracers
(104508, 105506, 1.1375, 1, 1, 1, 1), -- Ricocheting Shoulderguards
(104508, 105507, 1.1375, 1, 1, 1, 1), -- Minelayer's Padded Boots
(104508, 105508, 1.1375, 1, 1, 1, 1), -- Precision Cutters
(104508, 105509, 1.1375, 1, 1, 1, 1), -- Demolisher's Reinforced Belt
(104508, 105510, 1.1375, 1, 1, 1, 1), -- Wall-Borer Bracers
(104508, 105511, 1.1375, 1, 1, 1, 1), -- Tar-Coated Gauntlets
(104508, 105512, 1.1375, 1, 1, 1, 1), -- Earthbreaker's Steaming Chestplate
(104508, 105513, 1.1375, 1, 1, 1, 1), -- Juggernaut's Ignition Keys
(104508, 105514, 1.1375, 1, 1, 1, 1), -- Juggernaut's Focusing Crystal
(104508, 105515, 1.1375, 1, 1, 1, 1), -- Belt of Ominous Trembles
(104508, 105516, 1.1375, 1, 1, 1, 1), -- Leggings of Furious Flame
(104508, 105517, 1.1375, 1, 1, 1, 1), -- Bracers of the Broken Fault
(104508, 105518, 1.0875, 1, 1, 1, 1), -- Earthripper Gloves
(104508, 105519, 1.1375, 1, 1, 1, 1), -- Shock Pulse Robes
(104508, 105520, 1.1375, 1, 1, 1, 1), -- Laser-Slice Signet
(104508, 105521, 1.1375, 1, 1, 1, 1), -- Juggernaut's Power Core
(104508, 105522, 1.1375, 1, 1, 1, 1), -- Castlebreaker Bracers
(104508, 105523, 1.1375, 1, 1, 1, 1), -- Treads of Autonomic Motion
(104508, 105524, 1.1375, 1, 1, 1, 1), -- Cavemaker Wristguards
(104508, 105525, 1.1375, 1, 1, 1, 1), -- Borer Drill Boots
(104539, 104530, 3.57, 1, 1, 1, 1), -- Poisonmist Nightcloak
(104539, 104531, 3.57, 1, 1, 1, 1), -- Haromm's Talisman
(104539, 104532, 3.57, 1, 1, 1, 1), -- Damron's Belt of Darkness
(104539, 104533, 3.57, 1, 1, 1, 1), -- Riou's Vigilant Leggings
(104539, 104534, 3.57, 1, 1, 1, 1), -- Haromm's Horrifying Helm
(104539, 104535, 3.57, 1, 1, 1, 1), -- Wolf-Rider Spurs
(104539, 104536, 3.57, 1, 1, 1, 1), -- Breastplate of Shamanic Mirrors
(104539, 104537, 3.57, 1, 1, 1, 1), -- Ashen Wall Girdle
(104539, 104538, 3.57, 1, 1, 1, 1), -- Bloodclaw Band
(104539, 104539, 3.57, 1, 1, 1, 1), -- Haromm's Frozen Crescent
(104539, 104540, 3.57, 1, 1, 1, 1), -- Ring of the Iron Tomb
(104539, 104541, 3.61, 1, 1, 1, 1), -- Toxic Tornado Treads
(104539, 104542, 3.57, 1, 1, 1, 1), -- Iron Wolf Hood
(104539, 104543, 3.57, 1, 1, 1, 1), -- Ashflare Pendant
(104539, 104544, 3.57, 1, 1, 1, 1), -- Kardris' Toxic Totem
(104539, 104545, 3.57, 1, 1, 1, 1), -- Kardris' Scepter
(104539, 104546, 3.57, 1, 1, 1, 1), -- Darkfang Mask
(104539, 104547, 3.57, 1, 1, 1, 1), -- Belt of the Iron Prison
(104539, 104548, 3.57, 1, 1, 1, 1), -- Shoulderguards of Foul Streams
(104539, 104549, 3.57, 1, 1, 1, 1), -- Shackles of Stinking Slime
(104539, 104550, 3.57, 1, 1, 1, 1), -- Shoulderplates of Gushing Geysers
(104539, 105526, 1.19, 1, 1, 1, 1), -- Poisonmist Nightcloak
(104539, 105527, 1.19, 1, 1, 1, 1), -- Haromm's Talisman
(104539, 105528, 1.19, 1, 1, 1, 1), -- Damron's Belt of Darkness
(104539, 105529, 1.19, 1, 1, 1, 1), -- Riou's Vigilant Leggings
(104539, 105530, 1.19, 1, 1, 1, 1), -- Haromm's Horrifying Helm
(104539, 105531, 1.19, 1, 1, 1, 1), -- Wolf-Rider Spurs
(104539, 105532, 1.19, 1, 1, 1, 1), -- Breastplate of Shamanic Mirrors
(104539, 105533, 1.19, 1, 1, 1, 1), -- Ashen Wall Girdle
(104539, 105534, 1.19, 1, 1, 1, 1), -- Bloodclaw Band
(104539, 105535, 1.19, 1, 1, 1, 1), -- Haromm's Frozen Crescent
(104539, 105536, 1.19, 1, 1, 1, 1), -- Ring of the Iron Tomb
(104539, 105537, 1.19, 1, 1, 1, 1), -- Toxic Tornado Treads
(104539, 105538, 1.19, 1, 1, 1, 1), -- Iron Wolf Hood
(104539, 105539, 1.19, 1, 1, 1, 1), -- Ashflare Pendant
(104539, 105540, 1.19, 1, 1, 1, 1), -- Kardris' Toxic Totem
(104539, 105541, 1.19, 1, 1, 1, 1), -- Kardris' Scepter
(104539, 105542, 1.19, 1, 1, 1, 1), -- Darkfang Mask
(104539, 105543, 1.19, 1, 1, 1, 1), -- Belt of the Iron Prison
(104539, 105544, 1.19, 1, 1, 1, 1), -- Shoulderguards of Foul Streams
(104539, 105545, 1.19, 1, 1, 1, 1), -- Shackles of Stinking Slime
(104539, 105546, 1.19, 1, 1, 1, 1); -- Shoulderplates of Gushing Geysers
