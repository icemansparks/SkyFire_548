-- General Nazgrim, Malkorok, Siegecrafter Blackfuse, Thok and Garrosh in the Siege of Orgrimmar: 5.4.8 loot, one list for each raid size and mode.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The core gives a boss one loot list per creature template and loads `difficulty_entry_1` in 25-man, `_2` in 10-man heroic and
-- `_3` in 25-man heroic. The source keeps one list and marks each row with its raid modes, so each template gets the rows of its mode.
-- These bosses had one template for every mode and so gave the 10-man normal list everywhere. The harder modes get a copy of it
-- under entry * 10 + slot; only the loot differs. Health and damage stay those of the 10-man template.
-- Malkorok's and General Nazgrim's 10-man lists gave five to six items a kill on average. They get the source's lists, two items a kill.
-- Nazgrim keeps the four items of the legendary quests he dropped before, in every mode. They have no other source here. A condition limits
-- them to players on the quest. A negative chance would hide them from a raid group, because the quests are no raid quests.

DELETE FROM `creature_template` WHERE `entry` IN (
    715151, 715152, 715153, 714541, 714542, 714543, 715041, 715042, 715043, 715291, 715292, 715293,
    718651, 718652, 718653);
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
WHERE n.`entry` IN (71515, 71454, 71504, 71529, 71865);

UPDATE `creature_template` SET `difficulty_entry_1` = `entry` * 10 + 1, `difficulty_entry_2` = `entry` * 10 + 2, `difficulty_entry_3` = `entry` * 10 + 3
WHERE `entry` IN (71515, 71454, 71504, 71529, 71865);

DELETE FROM `creature_loot_template` WHERE `entry` IN (
    715151, 715152, 715153, 714541, 714542, 714543, 715041, 715042, 715043, 715291, 715292, 715293,
    718651, 718652, 718653, 71515, 71454);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(71454, 103952, 100, 1, 0, -103952, 2), -- Malkorok, 10-man: 2 rolls on list 103952
(71515, 99682, 100, 1, 0, -99682, 1), -- General Nazgrim, 10-man: 1 roll on list 99682
(71515, 103945, 100, 1, 0, -103945, 1), -- General Nazgrim, 10-man: 1 roll on list 103945
(71515, 87208, 4.5, 1, 0, 1, 1), -- General Nazgrim, 10-man: Sigil of Power
(71515, 87209, 4.5, 1, 0, 1, 1), -- General Nazgrim, 10-man: Sigil of Wisdom
(71515, 94593, 4.5, 1, 0, 1, 1), -- General Nazgrim, 10-man: Secrets of the Empire
(71515, 94594, 4.5, 1, 0, 1, 1), -- General Nazgrim, 10-man: Titan Runestone
(714541, 103952, 100, 1, 0, -103952, 6), -- Malkorok, 25-man: 6 rolls on list 103952
(714542, 104564, 100, 1, 0, -104564, 2), -- Malkorok, 10-man heroic: 2 rolls on list 104564
(714542, 105856, 8, 1, 0, 1, 1), -- Malkorok, 10-man heroic: Echoes of War
(714543, 104564, 100, 1, 0, -104564, 6), -- Malkorok, 25-man heroic: 6 rolls on list 104564
(714543, 105856, 8, 1, 0, 1, 1), -- Malkorok, 25-man heroic: Echoes of War
(715041, 99685, 100, 1, 0, -99685, 3), -- Siegecrafter Blackfuse, 25-man: 3 rolls on list 99685
(715041, 103874, 100, 1, 0, -103874, 3), -- Siegecrafter Blackfuse, 25-man: 3 rolls on list 103874
(715041, 104158, 5, 1, 0, 1, 1), -- Siegecrafter Blackfuse, 25-man: Blackfuse Bombling
(715042, 99718, 100, 1, 0, -99718, 1), -- Siegecrafter Blackfuse, 10-man heroic: 1 roll on list 99718
(715042, 104158, 10, 1, 0, 1, 1), -- Siegecrafter Blackfuse, 10-man heroic: Blackfuse Bombling
(715042, 104618, 100, 1, 0, -104618, 1), -- Siegecrafter Blackfuse, 10-man heroic: 1 roll on list 104618
(715042, 105856, 8, 1, 0, 1, 1), -- Siegecrafter Blackfuse, 10-man heroic: Echoes of War
(715043, 99718, 100, 1, 0, -99718, 3), -- Siegecrafter Blackfuse, 25-man heroic: 3 rolls on list 99718
(715043, 104158, 10, 1, 0, 1, 1), -- Siegecrafter Blackfuse, 25-man heroic: Blackfuse Bombling
(715043, 104618, 100, 1, 0, -104618, 3), -- Siegecrafter Blackfuse, 25-man heroic: 3 rolls on list 104618
(715043, 105856, 8, 1, 0, 1, 1), -- Siegecrafter Blackfuse, 25-man heroic: Echoes of War
(715151, 99682, 100, 1, 0, -99682, 3), -- General Nazgrim, 25-man: 3 rolls on list 99682
(715151, 103945, 100, 1, 0, -103945, 3), -- General Nazgrim, 25-man: 3 rolls on list 103945
(715151, 87208, 4.5, 1, 0, 1, 1), -- General Nazgrim, 25-man: Sigil of Power
(715151, 87209, 4.5, 1, 0, 1, 1), -- General Nazgrim, 25-man: Sigil of Wisdom
(715151, 94593, 4.5, 1, 0, 1, 1), -- General Nazgrim, 25-man: Secrets of the Empire
(715151, 94594, 4.5, 1, 0, 1, 1), -- General Nazgrim, 25-man: Titan Runestone
(715152, 99722, 100, 1, 0, -99722, 1), -- General Nazgrim, 10-man heroic: 1 roll on list 99722
(715152, 104559, 100, 1, 0, -104559, 1), -- General Nazgrim, 10-man heroic: 1 roll on list 104559
(715152, 105856, 8, 1, 0, 1, 1), -- General Nazgrim, 10-man heroic: Echoes of War
(715152, 87208, 4.5, 1, 0, 1, 1), -- General Nazgrim, 10-man heroic: Sigil of Power
(715152, 87209, 4.5, 1, 0, 1, 1), -- General Nazgrim, 10-man heroic: Sigil of Wisdom
(715152, 94593, 4.5, 1, 0, 1, 1), -- General Nazgrim, 10-man heroic: Secrets of the Empire
(715152, 94594, 4.5, 1, 0, 1, 1), -- General Nazgrim, 10-man heroic: Titan Runestone
(715153, 99722, 100, 1, 0, -99722, 3), -- General Nazgrim, 25-man heroic: 3 rolls on list 99722
(715153, 104559, 100, 1, 0, -104559, 3), -- General Nazgrim, 25-man heroic: 3 rolls on list 104559
(715153, 105856, 8, 1, 0, 1, 1), -- General Nazgrim, 25-man heroic: Echoes of War
(715153, 87208, 4.5, 1, 0, 1, 1), -- General Nazgrim, 25-man heroic: Sigil of Power
(715153, 87209, 4.5, 1, 0, 1, 1), -- General Nazgrim, 25-man heroic: Sigil of Wisdom
(715153, 94593, 4.5, 1, 0, 1, 1), -- General Nazgrim, 25-man heroic: Secrets of the Empire
(715153, 94594, 4.5, 1, 0, 1, 1), -- General Nazgrim, 25-man heroic: Titan Runestone
(715291, 99689, 100, 1, 0, -99689, 3), -- Thok, 25-man: 3 rolls on list 99689
(715291, 103968, 100, 1, 0, -103968, 3), -- Thok, 25-man: 3 rolls on list 103968
(715292, 99725, 100, 1, 0, -99725, 1), -- Thok, 10-man heroic: 1 roll on list 99725
(715292, 104614, 100, 1, 0, -104614, 1), -- Thok, 10-man heroic: 1 roll on list 104614
(715292, 105856, 8, 1, 0, 1, 1), -- Thok, 10-man heroic: Echoes of War
(715293, 99725, 100, 1, 0, -99725, 3), -- Thok, 25-man heroic: 3 rolls on list 99725
(715293, 104614, 100, 1, 0, -104614, 3), -- Thok, 25-man heroic: 3 rolls on list 104614
(715293, 105856, 8, 1, 0, 1, 1), -- Thok, 25-man heroic: Echoes of War
(718651, 103901, 100, 1, 0, -103901, 6), -- Garrosh, 25-man: 6 rolls on list 103901
(718651, 105857, 100, 1, 0, -105857, 2), -- Garrosh, 25-man: 2 rolls on list 105857
(718652, 104253, 100, 1, 0, 1, 1), -- Garrosh, 10-man heroic: Kor'kron Juggernaut
(718652, 104651, 100, 1, 0, -104651, 2), -- Garrosh, 10-man heroic: 2 rolls on list 104651
(718652, 105868, 100, 1, 0, -105868, 1), -- Garrosh, 10-man heroic: 1 roll on list 105868
(718653, 104253, 100, 1, 0, 2, 2), -- Garrosh, 25-man heroic: Kor'kron Juggernaut
(718653, 104651, 100, 1, 0, -104651, 6), -- Garrosh, 25-man heroic: 6 rolls on list 104651
(718653, 105868, 100, 1, 0, -105868, 2); -- Garrosh, 25-man heroic: 2 rolls on list 105868

DELETE FROM `reference_loot_template` WHERE `entry` IN (99682, 99685, 99689, 99718, 99722, 99725, 103874, 103901, 103945, 103952, 103968, 104559, 104564, 104614, 104618, 104651, 105857, 105868);
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(99682, 99682, 34, 1, 1, 1, 1), -- Gauntlets of the Cursed Vanquisher
(99682, 99687, 33, 1, 1, 1, 1), -- Gauntlets of the Cursed Conqueror
(99682, 99692, 33, 1, 1, 1, 1), -- Gauntlets of the Cursed Protector
(99685, 99685, 34, 1, 1, 1, 1), -- Shoulders of the Cursed Vanquisher
(99685, 99690, 33, 1, 1, 1, 1), -- Shoulders of the Cursed Conqueror
(99685, 99695, 33, 1, 1, 1, 1), -- Shoulders of the Cursed Protector
(99689, 99683, 33, 1, 1, 1, 1), -- Helm of the Cursed Vanquisher
(99689, 99689, 34, 1, 1, 1, 1), -- Helm of the Cursed Conqueror
(99689, 99694, 33, 1, 1, 1, 1), -- Helm of the Cursed Protector
(99718, 99717, 33, 1, 1, 1, 1), -- Shoulders of the Cursed Vanquisher
(99718, 99718, 34, 1, 1, 1, 1), -- Shoulders of the Cursed Conqueror
(99718, 99719, 33, 1, 1, 1, 1), -- Shoulders of the Cursed Protector
(99722, 99720, 33, 1, 1, 1, 1), -- Gauntlets of the Cursed Vanquisher
(99722, 99721, 33, 1, 1, 1, 1), -- Gauntlets of the Cursed Conqueror
(99722, 99722, 34, 1, 1, 1, 1), -- Gauntlets of the Cursed Protector
(99725, 99723, 33, 1, 1, 1, 1), -- Helm of the Cursed Vanquisher
(99725, 99724, 33, 1, 1, 1, 1), -- Helm of the Cursed Conqueror
(99725, 99725, 34, 1, 1, 1, 1), -- Helm of the Cursed Protector
(103874, 102309, 6.81, 1, 1, 1, 1), -- Dysmorphic Samophlange of Discontinuity
(103874, 102311, 6.81, 1, 1, 1, 1), -- Ticking Ebon Detonator
(103874, 103792, 6.81, 1, 1, 1, 1), -- Calixian Bladebreakers
(103874, 103794, 6.81, 1, 1, 1, 1), -- Asgorathian Blood Seal
(103874, 103814, 6.81, 1, 1, 1, 1), -- Powder-Stained Totemic Treads
(103874, 103874, 6.81, 1, 1, 1, 1), -- Lever of the Megantholithic Apparatus
(103874, 103884, 6.81, 1, 1, 1, 1), -- Blackfuse's Blasting Cord
(103874, 103891, 6.81, 1, 1, 1, 1), -- Bracers of Infinite Pipes
(103874, 103910, 6.93, 1, 1, 1, 1), -- Bomber's Blackened Wristwatch
(103874, 103969, 6.81, 1, 1, 1, 1), -- Siegecrafter's Forge Hammer
(103874, 103970, 6.81, 1, 1, 1, 1), -- Fusespark Gloves
(103874, 105363, 2.27, 1, 1, 1, 1), -- Ticking Ebon Detonator
(103874, 105364, 2.27, 1, 1, 1, 1), -- Fusespark Gloves
(103874, 105365, 2.27, 1, 1, 1, 1), -- Lever of the Megantholithic Apparatus
(103874, 105366, 2.27, 1, 1, 1, 1), -- Dysmorphic Samophlange of Discontinuity
(103874, 105367, 2.27, 1, 1, 1, 1), -- Bomber's Blackened Wristwatch
(103874, 105368, 2.27, 1, 1, 1, 1), -- Bracers of Infinite Pipes
(103874, 105369, 2.27, 1, 1, 1, 1), -- Powder-Stained Totemic Treads
(103874, 105370, 2.27, 1, 1, 1, 1), -- Calixian Bladebreakers
(103874, 105371, 2.27, 1, 1, 1, 1), -- Asgorathian Blood Seal
(103874, 105372, 2.27, 1, 1, 1, 1), -- Siegecrafter's Forge Hammer
(103874, 105373, 2.27, 1, 1, 1, 1), -- Blackfuse's Blasting Cord
(103901, 102307, 3.405, 1, 1, 1, 1), -- Curse of Hubris
(103901, 102310, 3.405, 1, 1, 1, 1), -- Black Blood of Y'Shaarj
(103901, 103649, 3.405, 1, 1, 1, 1), -- Xal'atoh, Desecrated Image of Gorehowl
(103901, 103729, 3.405, 1, 1, 1, 1), -- Kor'kron Elite Skullmask
(103901, 103784, 3.405, 1, 1, 1, 1), -- Spaulders of the Fallen Warchief
(103901, 103785, 3.405, 1, 1, 1, 1), -- Tusks of Mannoroth
(103901, 103837, 3.405, 1, 1, 1, 1), -- Shoulderguards of Intended Power
(103901, 103840, 3.405, 1, 1, 1, 1), -- Greathelm of the Warchief
(103901, 103856, 3.405, 1, 1, 1, 1), -- Belt of the Broken Pact
(103901, 103901, 3.405, 1, 1, 1, 1), -- Ebon Ritual Hood
(103901, 103906, 3.405, 1, 1, 1, 1), -- Seal of Karmic Return
(103901, 103920, 3.405, 1, 1, 1, 1), -- Revelations of Y'Shaarj
(103901, 103925, 3.405, 1, 1, 1, 1), -- Hopeglow Spaulders
(103901, 103928, 3.405, 1, 1, 1, 1), -- Cord of Black Dreams
(103901, 103931, 3.405, 1, 1, 1, 1), -- Penetrating Gaze of Y'Shaarj
(103901, 103937, 3.405, 1, 1, 1, 1), -- Horned Mace of the Old Ones
(103901, 103944, 3.405, 1, 1, 1, 1), -- Mantle of Looming Darkness
(103901, 103950, 3.405, 1, 1, 1, 1), -- Cowl of Smoking Dreams
(103901, 103958, 3.525, 1, 1, 1, 1), -- Chestplate of Fallen Passion
(103901, 103963, 3.405, 1, 1, 1, 1), -- Chestguard of Relentless Tyranny
(103901, 103974, 3.405, 1, 1, 1, 1), -- Kor'kron Spire of Supremacy
(103901, 104311, 3.405, 1, 1, 1, 1), -- Legplates of Unthinking Strife
(103901, 105385, 1.135, 1, 1, 1, 1), -- Kor'kron Spire of Supremacy
(103901, 105386, 1.135, 1, 1, 1, 1), -- Cord of Black Dreams
(103901, 105387, 1.135, 1, 1, 1, 1), -- Kor'kron Elite Skullmask
(103901, 105388, 1.135, 1, 1, 1, 1), -- Chestguard of Relentless Tyranny
(103901, 105389, 1.135, 1, 1, 1, 1), -- Penetrating Gaze of Y'Shaarj
(103901, 105390, 1.135, 1, 1, 1, 1), -- Shoulderguards of Intended Power
(103901, 105391, 1.135, 1, 1, 1, 1), -- Legplates of Unthinking Strife
(103901, 105392, 1.135, 1, 1, 1, 1), -- Spaulders of the Fallen Warchief
(103901, 105393, 1.135, 1, 1, 1, 1), -- Tusks of Mannoroth
(103901, 105394, 1.135, 1, 1, 1, 1), -- Greathelm of the Warchief
(103901, 105395, 1.135, 1, 1, 1, 1), -- Xal'atoh, Desecrated Image of Gorehowl
(103901, 105396, 1.135, 1, 1, 1, 1), -- Curse of Hubris
(103901, 105397, 1.135, 1, 1, 1, 1), -- Belt of the Broken Pact
(103901, 105398, 1.135, 1, 1, 1, 1), -- Ebon Ritual Hood
(103901, 105399, 1.135, 1, 1, 1, 1), -- Black Blood of Y'Shaarj
(103901, 105400, 1.135, 1, 1, 1, 1), -- Horned Mace of the Old Ones
(103901, 105401, 1.135, 1, 1, 1, 1), -- Revelations of Y'Shaarj
(103901, 105402, 1.135, 1, 1, 1, 1), -- Seal of Karmic Return
(103901, 105403, 1.135, 1, 1, 1, 1), -- Hopeglow Spaulders
(103901, 105404, 1.135, 1, 1, 1, 1), -- Cowl of Smoking Dreams
(103901, 105405, 1.135, 1, 1, 1, 1), -- Chestplate of Fallen Passion
(103901, 105406, 1.135, 1, 1, 1, 1), -- Mantle of Looming Darkness
(103945, 102294, 6.81, 1, 1, 1, 1), -- Nazgrim's Burnished Insignia
(103945, 103732, 6.93, 1, 1, 1, 1), -- Ravager's Pathwalkers
(103945, 103808, 6.81, 1, 1, 1, 1), -- Spaulders of Kor'kron Fealty
(103945, 103829, 6.81, 1, 1, 1, 1), -- Nazgrim's Gutripper
(103945, 103872, 6.81, 1, 1, 1, 1), -- Bulwark of the Fallen General
(103945, 103904, 6.81, 1, 1, 1, 1), -- Sandals of Two Little Bees
(103945, 103913, 6.81, 1, 1, 1, 1), -- Shoulderguards of the Righteous Stand
(103945, 103945, 6.81, 1, 1, 1, 1), -- Gar'tok, Strength of the Faithful
(103945, 103946, 6.81, 1, 1, 1, 1), -- Arcweaver Spell Sword
(103945, 103947, 6.81, 1, 1, 1, 1), -- Robes of the Warrior's Fall
(103945, 103949, 6.81, 1, 1, 1, 1), -- Crown of Tragic Truth
(103945, 105298, 2.27, 1, 1, 1, 1), -- Nazgrim's Gutripper
(103945, 105299, 2.27, 1, 1, 1, 1), -- Sandals of Two Little Bees
(103945, 105300, 2.27, 1, 1, 1, 1), -- Nazgrim's Burnished Insignia
(103945, 105301, 2.27, 1, 1, 1, 1), -- Arcweaver Spell Sword
(103945, 105302, 2.27, 1, 1, 1, 1), -- Shoulderguards of the Righteous Stand
(103945, 105303, 2.27, 1, 1, 1, 1), -- Robes of the Warrior's Fall
(103945, 105304, 2.27, 1, 1, 1, 1), -- Ravager's Pathwalkers
(103945, 105305, 2.27, 1, 1, 1, 1), -- Crown of Tragic Truth
(103945, 105306, 2.27, 1, 1, 1, 1), -- Gar'tok, Strength of the Faithful
(103945, 105307, 2.27, 1, 1, 1, 1), -- Bulwark of the Fallen General
(103945, 105308, 2.27, 1, 1, 1, 1), -- Spaulders of Kor'kron Fealty
(103952, 102303, 3.4125, 1, 1, 1, 1), -- Frenzied Crystal of Rage
(103952, 102306, 3.4125, 1, 1, 1, 1), -- Vial of Living Corruption
(103952, 103742, 3.4125, 1, 1, 1, 1), -- Blood Rage Bracers
(103952, 103758, 3.4125, 1, 1, 1, 1), -- Bracers of Averted Fatality
(103952, 103761, 3.4125, 1, 1, 1, 1), -- Boots of Perilous Infusion
(103952, 103772, 3.4125, 1, 1, 1, 1), -- Seal of Sullen Fury
(103952, 103835, 3.4125, 1, 1, 1, 1), -- Lazahk's Lost Shadowrap
(103952, 103843, 3.4125, 1, 1, 1, 1), -- Ring of Restless Energy
(103952, 103848, 3.4125, 1, 1, 1, 1), -- Visage of the Monstrous
(103952, 103879, 3.4125, 1, 1, 1, 1), -- Malkorok's Giant Stompers
(103952, 103890, 3.4125, 1, 1, 1, 1), -- Wristguards of Ruination
(103952, 103899, 3.3625, 1, 1, 1, 1), -- Miasmic Skullbelt
(103952, 103917, 3.4125, 1, 1, 1, 1), -- Malkorok's Tainted Dog Tags
(103952, 103923, 3.4125, 1, 1, 1, 1), -- Robes of Riven Dreams
(103952, 103939, 3.4125, 1, 1, 1, 1), -- Hood of Perpetual Implosion
(103952, 103951, 3.4125, 1, 1, 1, 1), -- Malkorok's Skullcleaver
(103952, 103952, 3.4125, 1, 1, 1, 1), -- Halberd of Inner Shadows
(103952, 103953, 3.4125, 1, 1, 1, 1), -- Kor'kron Hand Cannon
(103952, 103954, 3.4125, 1, 1, 1, 1), -- Legplates of Willful Doom
(103952, 103955, 3.4125, 1, 1, 1, 1), -- Ebon Blood Chestguard
(103952, 103957, 3.4125, 1, 1, 1, 1), -- Terrorguard Chestplate
(103952, 103959, 3.4125, 1, 1, 1, 1), -- Black-Blooded Drape
(103952, 105309, 1.1375, 1, 1, 1, 1), -- Ring of Restless Energy
(103952, 105310, 1.1375, 1, 1, 1, 1), -- Kor'kron Hand Cannon
(103952, 105311, 1.1375, 1, 1, 1, 1), -- Halberd of Inner Shadows
(103952, 105312, 1.1375, 1, 1, 1, 1), -- Lazahk's Lost Shadowrap
(103952, 105313, 1.1375, 1, 1, 1, 1), -- Wristguards of Ruination
(103952, 105314, 1.1375, 1, 1, 1, 1), -- Malkorok's Giant Stompers
(103952, 105315, 1.0875, 1, 1, 1, 1), -- Blood Rage Bracers
(103952, 105316, 1.1375, 1, 1, 1, 1), -- Legplates of Willful Doom
(103952, 105317, 1.1375, 1, 1, 1, 1), -- Malkorok's Tainted Dog Tags
(103952, 105318, 1.1375, 1, 1, 1, 1), -- Malkorok's Skullcleaver
(103952, 105319, 1.1375, 1, 1, 1, 1), -- Vial of Living Corruption
(103952, 105320, 1.1375, 1, 1, 1, 1), -- Miasmic Skullbelt
(103952, 105321, 1.1375, 1, 1, 1, 1), -- Hood of Perpetual Implosion
(103952, 105322, 1.1375, 1, 1, 1, 1), -- Robes of Riven Dreams
(103952, 105323, 1.1375, 1, 1, 1, 1), -- Frenzied Crystal of Rage
(103952, 105324, 1.1375, 1, 1, 1, 1), -- Black-Blooded Drape
(103952, 105325, 1.1375, 1, 1, 1, 1), -- Seal of Sullen Fury
(103952, 105326, 1.1375, 1, 1, 1, 1), -- Visage of the Monstrous
(103952, 105327, 1.1375, 1, 1, 1, 1), -- Boots of Perilous Infusion
(103952, 105328, 1.1375, 1, 1, 1, 1), -- Bracers of Averted Fatality
(103952, 105329, 1.1375, 1, 1, 1, 1), -- Ebon Blood Chestguard
(103952, 105330, 1.1375, 1, 1, 1, 1), -- Terrorguard Chestplate
(103968, 102304, 6.81, 1, 1, 1, 1), -- Thok's Acid-Grooved Tooth
(103968, 102305, 6.81, 1, 1, 1, 1), -- Thok's Tail Tip
(103968, 103750, 6.81, 1, 1, 1, 1), -- Gleaming Eye of the Devilsaur
(103968, 103774, 6.81, 1, 1, 1, 1), -- Signet of the Dinomancers
(103968, 103828, 6.81, 1, 1, 1, 1), -- Hvitserk's Formidable Shanker
(103968, 103853, 6.81, 1, 1, 1, 1), -- Montak's Grips of Scorching Breath
(103968, 103896, 6.81, 1, 1, 1, 1), -- Devilfang Band
(103968, 103915, 6.81, 1, 1, 1, 1), -- Icy Blood Chestplate
(103968, 103919, 6.81, 1, 1, 1, 1), -- Festering Primordial Globule
(103968, 103968, 6.81, 1, 1, 1, 1), -- Britomart's Jagged Pike
(103968, 104308, 6.93, 1, 1, 1, 1), -- Akolik's Acid-Soaked Robes
(103968, 105352, 2.27, 1, 1, 1, 1), -- Hvitserk's Formidable Shanker
(103968, 105353, 2.27, 1, 1, 1, 1), -- Gleaming Eye of the Devilsaur
(103968, 105354, 2.27, 1, 1, 1, 1), -- Montak's Grips of Scorching Breath
(103968, 105355, 2.27, 1, 1, 1, 1), -- Akolik's Acid-Soaked Robes
(103968, 105356, 2.27, 1, 1, 1, 1), -- Festering Primordial Globule
(103968, 105357, 2.27, 1, 1, 1, 1), -- Signet of the Dinomancers
(103968, 105358, 2.27, 1, 1, 1, 1), -- Thok's Acid-Grooved Tooth
(103968, 105359, 2.27, 1, 1, 1, 1), -- Icy Blood Chestplate
(103968, 105360, 2.27, 1, 1, 1, 1), -- Thok's Tail Tip
(103968, 105361, 2.27, 1, 1, 1, 1), -- Britomart's Jagged Pike
(103968, 105362, 2.27, 1, 1, 1, 1), -- Devilfang Band
(104559, 104551, 6.81, 1, 1, 1, 1), -- Nazgrim's Gutripper
(104559, 104552, 6.81, 1, 1, 1, 1), -- Sandals of Two Little Bees
(104559, 104553, 6.81, 1, 1, 1, 1), -- Nazgrim's Burnished Insignia
(104559, 104554, 6.81, 1, 1, 1, 1), -- Arcweaver Spell Sword
(104559, 104555, 6.81, 1, 1, 1, 1), -- Shoulderguards of the Righteous Stand
(104559, 104556, 6.81, 1, 1, 1, 1), -- Robes of the Warrior's Fall
(104559, 104557, 6.93, 1, 1, 1, 1), -- Ravager's Pathwalkers
(104559, 104558, 6.81, 1, 1, 1, 1), -- Crown of Tragic Truth
(104559, 104559, 6.81, 1, 1, 1, 1), -- Gar'tok, Strength of the Faithful
(104559, 104560, 6.81, 1, 1, 1, 1), -- Bulwark of the Fallen General
(104559, 104561, 6.81, 1, 1, 1, 1), -- Spaulders of Kor'kron Fealty
(104559, 105547, 2.27, 1, 1, 1, 1), -- Nazgrim's Gutripper
(104559, 105548, 2.27, 1, 1, 1, 1), -- Sandals of Two Little Bees
(104559, 105549, 2.27, 1, 1, 1, 1), -- Nazgrim's Burnished Insignia
(104559, 105550, 2.27, 1, 1, 1, 1), -- Arcweaver Spell Sword
(104559, 105551, 2.27, 1, 1, 1, 1), -- Shoulderguards of the Righteous Stand
(104559, 105552, 2.27, 1, 1, 1, 1), -- Robes of the Warrior's Fall
(104559, 105553, 2.27, 1, 1, 1, 1), -- Ravager's Pathwalkers
(104559, 105554, 2.27, 1, 1, 1, 1), -- Crown of Tragic Truth
(104559, 105555, 2.27, 1, 1, 1, 1), -- Gar'tok, Strength of the Faithful
(104559, 105556, 2.27, 1, 1, 1, 1), -- Bulwark of the Fallen General
(104559, 105557, 2.27, 1, 1, 1, 1), -- Spaulders of Kor'kron Fealty
(104564, 104562, 3.4125, 1, 1, 1, 1), -- Ring of Restless Energy
(104564, 104563, 3.4125, 1, 1, 1, 1), -- Kor'kron Hand Cannon
(104564, 104564, 3.4125, 1, 1, 1, 1), -- Halberd of Inner Shadows
(104564, 104565, 3.4125, 1, 1, 1, 1), -- Lazahk's Lost Shadowrap
(104564, 104566, 3.4125, 1, 1, 1, 1), -- Wristguards of Ruination
(104564, 104567, 3.4125, 1, 1, 1, 1), -- Malkorok's Giant Stompers
(104564, 104568, 3.4125, 1, 1, 1, 1), -- Blood Rage Bracers
(104564, 104569, 3.4125, 1, 1, 1, 1), -- Legplates of Willful Doom
(104564, 104570, 3.4125, 1, 1, 1, 1), -- Malkorok's Tainted Dog Tags
(104564, 104571, 3.4125, 1, 1, 1, 1), -- Malkorok's Skullcleaver
(104564, 104572, 3.4125, 1, 1, 1, 1), -- Vial of Living Corruption
(104564, 104573, 3.3625, 1, 1, 1, 1), -- Miasmic Skullbelt
(104564, 104574, 3.4125, 1, 1, 1, 1), -- Hood of Perpetual Implosion
(104564, 104575, 3.4125, 1, 1, 1, 1), -- Robes of Riven Dreams
(104564, 104576, 3.4125, 1, 1, 1, 1), -- Frenzied Crystal of Rage
(104564, 104577, 3.4125, 1, 1, 1, 1), -- Black-Blooded Drape
(104564, 104578, 3.4125, 1, 1, 1, 1), -- Seal of Sullen Fury
(104564, 104579, 3.4125, 1, 1, 1, 1), -- Visage of the Monstrous
(104564, 104580, 3.4125, 1, 1, 1, 1), -- Boots of Perilous Infusion
(104564, 104581, 3.4125, 1, 1, 1, 1), -- Bracers of Averted Fatality
(104564, 104582, 3.4125, 1, 1, 1, 1), -- Ebon Blood Chestguard
(104564, 104583, 3.4125, 1, 1, 1, 1), -- Terrorguard Chestplate
(104564, 105558, 1.1375, 1, 1, 1, 1), -- Ring of Restless Energy
(104564, 105559, 1.1375, 1, 1, 1, 1), -- Kor'kron Hand Cannon
(104564, 105560, 1.1375, 1, 1, 1, 1), -- Halberd of Inner Shadows
(104564, 105561, 1.1375, 1, 1, 1, 1), -- Lazahk's Lost Shadowrap
(104564, 105562, 1.1375, 1, 1, 1, 1), -- Wristguards of Ruination
(104564, 105563, 1.1375, 1, 1, 1, 1), -- Malkorok's Giant Stompers
(104564, 105564, 1.0875, 1, 1, 1, 1), -- Blood Rage Bracers
(104564, 105565, 1.1375, 1, 1, 1, 1), -- Legplates of Willful Doom
(104564, 105566, 1.1375, 1, 1, 1, 1), -- Malkorok's Tainted Dog Tags
(104564, 105567, 1.1375, 1, 1, 1, 1), -- Malkorok's Skullcleaver
(104564, 105568, 1.1375, 1, 1, 1, 1), -- Vial of Living Corruption
(104564, 105569, 1.1375, 1, 1, 1, 1), -- Miasmic Skullbelt
(104564, 105570, 1.1375, 1, 1, 1, 1), -- Hood of Perpetual Implosion
(104564, 105571, 1.1375, 1, 1, 1, 1), -- Robes of Riven Dreams
(104564, 105572, 1.1375, 1, 1, 1, 1), -- Frenzied Crystal of Rage
(104564, 105573, 1.1375, 1, 1, 1, 1), -- Black-Blooded Drape
(104564, 105574, 1.1375, 1, 1, 1, 1), -- Seal of Sullen Fury
(104564, 105575, 1.1375, 1, 1, 1, 1), -- Visage of the Monstrous
(104564, 105576, 1.1375, 1, 1, 1, 1), -- Boots of Perilous Infusion
(104564, 105577, 1.1375, 1, 1, 1, 1), -- Bracers of Averted Fatality
(104564, 105578, 1.1375, 1, 1, 1, 1), -- Ebon Blood Chestguard
(104564, 105579, 1.1375, 1, 1, 1, 1), -- Terrorguard Chestplate
(104614, 104605, 6.81, 1, 1, 1, 1), -- Hvitserk's Formidable Shanker
(104614, 104606, 6.81, 1, 1, 1, 1), -- Gleaming Eye of the Devilsaur
(104614, 104607, 6.81, 1, 1, 1, 1), -- Montak's Grips of Scorching Breath
(104614, 104608, 6.93, 1, 1, 1, 1), -- Akolik's Acid-Soaked Robes
(104614, 104609, 6.81, 1, 1, 1, 1), -- Festering Primordial Globule
(104614, 104610, 6.81, 1, 1, 1, 1), -- Signet of the Dinomancers
(104614, 104611, 6.81, 1, 1, 1, 1), -- Thok's Acid-Grooved Tooth
(104614, 104612, 6.81, 1, 1, 1, 1), -- Icy Blood Chestplate
(104614, 104613, 6.81, 1, 1, 1, 1), -- Thok's Tail Tip
(104614, 104614, 6.81, 1, 1, 1, 1), -- Britomart's Jagged Pike
(104614, 104615, 6.81, 1, 1, 1, 1), -- Devilfang Band
(104614, 105601, 2.27, 1, 1, 1, 1), -- Hvitserk's Formidable Shanker
(104614, 105602, 2.27, 1, 1, 1, 1), -- Gleaming Eye of the Devilsaur
(104614, 105603, 2.27, 1, 1, 1, 1), -- Montak's Grips of Scorching Breath
(104614, 105604, 2.27, 1, 1, 1, 1), -- Akolik's Acid-Soaked Robes
(104614, 105605, 2.27, 1, 1, 1, 1), -- Festering Primordial Globule
(104614, 105606, 2.27, 1, 1, 1, 1), -- Signet of the Dinomancers
(104614, 105607, 2.27, 1, 1, 1, 1), -- Thok's Acid-Grooved Tooth
(104614, 105608, 2.27, 1, 1, 1, 1), -- Icy Blood Chestplate
(104614, 105609, 2.27, 1, 1, 1, 1), -- Thok's Tail Tip
(104614, 105610, 2.27, 1, 1, 1, 1), -- Britomart's Jagged Pike
(104614, 105611, 2.27, 1, 1, 1, 1), -- Devilfang Band
(104618, 104616, 6.81, 1, 1, 1, 1), -- Ticking Ebon Detonator
(104618, 104617, 6.81, 1, 1, 1, 1), -- Fusespark Gloves
(104618, 104618, 6.81, 1, 1, 1, 1), -- Lever of the Megantholithic Apparatus
(104618, 104619, 6.81, 1, 1, 1, 1), -- Dysmorphic Samophlange of Discontinuity
(104618, 104620, 6.93, 1, 1, 1, 1), -- Bomber's Blackened Wristwatch
(104618, 104621, 6.81, 1, 1, 1, 1), -- Bracers of Infinite Pipes
(104618, 104622, 6.81, 1, 1, 1, 1), -- Powder-Stained Totemic Treads
(104618, 104623, 6.81, 1, 1, 1, 1), -- Calixian Bladebreakers
(104618, 104624, 6.81, 1, 1, 1, 1), -- Asgorathian Blood Seal
(104618, 104625, 6.81, 1, 1, 1, 1), -- Siegecrafter's Forge Hammer
(104618, 104626, 6.81, 1, 1, 1, 1), -- Blackfuse's Blasting Cord
(104618, 105612, 2.27, 1, 1, 1, 1), -- Ticking Ebon Detonator
(104618, 105613, 2.27, 1, 1, 1, 1), -- Fusespark Gloves
(104618, 105614, 2.27, 1, 1, 1, 1), -- Lever of the Megantholithic Apparatus
(104618, 105615, 2.27, 1, 1, 1, 1), -- Dysmorphic Samophlange of Discontinuity
(104618, 105616, 2.27, 1, 1, 1, 1), -- Bomber's Blackened Wristwatch
(104618, 105617, 2.27, 1, 1, 1, 1), -- Bracers of Infinite Pipes
(104618, 105618, 2.27, 1, 1, 1, 1), -- Powder-Stained Totemic Treads
(104618, 105619, 2.27, 1, 1, 1, 1), -- Calixian Bladebreakers
(104618, 105620, 2.27, 1, 1, 1, 1), -- Asgorathian Blood Seal
(104618, 105621, 2.27, 1, 1, 1, 1), -- Siegecrafter's Forge Hammer
(104618, 105622, 2.27, 1, 1, 1, 1), -- Blackfuse's Blasting Cord
(104651, 104638, 3.405, 1, 1, 1, 1), -- Kor'kron Spire of Supremacy
(104651, 104639, 3.405, 1, 1, 1, 1), -- Cord of Black Dreams
(104651, 104640, 3.405, 1, 1, 1, 1), -- Kor'kron Elite Skullmask
(104651, 104641, 3.405, 1, 1, 1, 1), -- Chestguard of Relentless Tyranny
(104651, 104642, 3.405, 1, 1, 1, 1), -- Penetrating Gaze of Y'Shaarj
(104651, 104643, 3.405, 1, 1, 1, 1), -- Shoulderguards of Intended Power
(104651, 104644, 3.405, 1, 1, 1, 1), -- Legplates of Unthinking Strife
(104651, 104645, 3.405, 1, 1, 1, 1), -- Spaulders of the Fallen Warchief
(104651, 104646, 3.405, 1, 1, 1, 1), -- Tusks of Mannoroth
(104651, 104647, 3.405, 1, 1, 1, 1), -- Greathelm of the Warchief
(104651, 104648, 3.405, 1, 1, 1, 1), -- Xal'atoh, Desecrated Image of Gorehowl
(104651, 104649, 3.405, 1, 1, 1, 1), -- Curse of Hubris
(104651, 104650, 3.405, 1, 1, 1, 1), -- Belt of the Broken Pact
(104651, 104651, 3.405, 1, 1, 1, 1), -- Ebon Ritual Hood
(104651, 104652, 3.405, 1, 1, 1, 1), -- Black Blood of Y'Shaarj
(104651, 104653, 3.405, 1, 1, 1, 1), -- Horned Mace of the Old Ones
(104651, 104654, 3.405, 1, 1, 1, 1), -- Revelations of Y'Shaarj
(104651, 104655, 3.405, 1, 1, 1, 1), -- Seal of Karmic Return
(104651, 104656, 3.405, 1, 1, 1, 1), -- Hopeglow Spaulders
(104651, 104657, 3.405, 1, 1, 1, 1), -- Cowl of Smoking Dreams
(104651, 104658, 3.525, 1, 1, 1, 1), -- Chestplate of Fallen Passion
(104651, 104659, 3.405, 1, 1, 1, 1), -- Mantle of Looming Darkness
(104651, 105634, 1.135, 1, 1, 1, 1), -- Kor'kron Spire of Supremacy
(104651, 105635, 1.135, 1, 1, 1, 1), -- Cord of Black Dreams
(104651, 105636, 1.135, 1, 1, 1, 1), -- Kor'kron Elite Skullmask
(104651, 105637, 1.135, 1, 1, 1, 1), -- Chestguard of Relentless Tyranny
(104651, 105638, 1.135, 1, 1, 1, 1), -- Penetrating Gaze of Y'Shaarj
(104651, 105639, 1.135, 1, 1, 1, 1), -- Shoulderguards of Intended Power
(104651, 105640, 1.135, 1, 1, 1, 1), -- Legplates of Unthinking Strife
(104651, 105641, 1.135, 1, 1, 1, 1), -- Spaulders of the Fallen Warchief
(104651, 105642, 1.135, 1, 1, 1, 1), -- Tusks of Mannoroth
(104651, 105643, 1.135, 1, 1, 1, 1), -- Greathelm of the Warchief
(104651, 105644, 1.135, 1, 1, 1, 1), -- Xal'atoh, Desecrated Image of Gorehowl
(104651, 105645, 1.135, 1, 1, 1, 1), -- Curse of Hubris
(104651, 105646, 1.135, 1, 1, 1, 1), -- Belt of the Broken Pact
(104651, 105647, 1.135, 1, 1, 1, 1), -- Ebon Ritual Hood
(104651, 105648, 1.135, 1, 1, 1, 1), -- Black Blood of Y'Shaarj
(104651, 105649, 1.135, 1, 1, 1, 1), -- Horned Mace of the Old Ones
(104651, 105650, 1.135, 1, 1, 1, 1), -- Revelations of Y'Shaarj
(104651, 105651, 1.135, 1, 1, 1, 1), -- Seal of Karmic Return
(104651, 105652, 1.135, 1, 1, 1, 1), -- Hopeglow Spaulders
(104651, 105653, 1.135, 1, 1, 1, 1), -- Cowl of Smoking Dreams
(104651, 105654, 1.135, 1, 1, 1, 1), -- Chestplate of Fallen Passion
(104651, 105655, 1.135, 1, 1, 1, 1), -- Mantle of Looming Darkness
(105857, 105857, 34, 1, 1, 1, 1), -- Essence of the Cursed Protector
(105857, 105858, 33, 1, 1, 1, 1), -- Essence of the Cursed Conqueror
(105857, 105859, 33, 1, 1, 1, 1), -- Essence of the Cursed Vanquisher
(105868, 105866, 33, 1, 1, 1, 1), -- Essence of the Cursed Protector
(105868, 105867, 33, 1, 1, 1, 1), -- Essence of the Cursed Conqueror
(105868, 105868, 34, 1, 1, 1, 1); -- Essence of the Cursed Vanquisher

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 1 AND `SourceGroup` IN (71515, 715151, 715152, 715153) AND `SourceEntry` IN (87208, 87209, 94593, 94594);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `ConditionTypeOrReference`, `ConditionValue1`, `Comment`) VALUES
(1, 71515, 87208, 9, 31473, 'General Nazgrim - Sigil of Power requires active quest 31473'),
(1, 71515, 87209, 9, 31473, 'General Nazgrim - Sigil of Wisdom requires active quest 31473'),
(1, 71515, 94593, 9, 32591, 'General Nazgrim - Secrets of the Empire requires active quest 32591'),
(1, 71515, 94594, 9, 32596, 'General Nazgrim - Titan Runestone requires active quest 32596'),
(1, 715151, 87208, 9, 31473, 'General Nazgrim - Sigil of Power requires active quest 31473'),
(1, 715151, 87209, 9, 31473, 'General Nazgrim - Sigil of Wisdom requires active quest 31473'),
(1, 715151, 94593, 9, 32591, 'General Nazgrim - Secrets of the Empire requires active quest 32591'),
(1, 715151, 94594, 9, 32596, 'General Nazgrim - Titan Runestone requires active quest 32596'),
(1, 715152, 87208, 9, 31473, 'General Nazgrim - Sigil of Power requires active quest 31473'),
(1, 715152, 87209, 9, 31473, 'General Nazgrim - Sigil of Wisdom requires active quest 31473'),
(1, 715152, 94593, 9, 32591, 'General Nazgrim - Secrets of the Empire requires active quest 32591'),
(1, 715152, 94594, 9, 32596, 'General Nazgrim - Titan Runestone requires active quest 32596'),
(1, 715153, 87208, 9, 31473, 'General Nazgrim - Sigil of Power requires active quest 31473'),
(1, 715153, 87209, 9, 31473, 'General Nazgrim - Sigil of Wisdom requires active quest 31473'),
(1, 715153, 94593, 9, 32591, 'General Nazgrim - Secrets of the Empire requires active quest 32591'),
(1, 715153, 94594, 9, 32596, 'General Nazgrim - Titan Runestone requires active quest 32596');
