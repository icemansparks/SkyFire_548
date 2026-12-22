-- Trash of Blackwing Descent: 5.4.8 loot, gold, pickpocket and skinning loot.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Every item is in the 5.4.8 item_template here.
-- The world drops the source repeats in every list are in shared lists (reference_loot_template 850001 to 850003 and 870002 to 870006).
-- A creature rolls each shared list once, with the chance its own rows for those items add up to in the source.
-- Left out: Blood Red Ale, Lucky Raptor Claws and Goblin Gentleman's Magazine (Drakonid Chainwielder) and Rogue's Draught (Spirit of
-- Angerforge, 100%). They are in the pickpocket lists of the same creatures, and the 4.3.4 TDB has none of them in the kill lists.

UPDATE `creature_template` SET `lootid` = 42649, `pickpocketloot` = 42649, `mingold` = 175554, `maxgold` = 175554 WHERE `entry` = 42649; -- Drakonid Chainwielder
UPDATE `creature_template` SET `lootid` = 42764, `pickpocketloot` = 42764, `skinloot` = 42764, `mingold` = 174717, `maxgold` = 174717 WHERE `entry` = 42764; -- Pyrecraw
UPDATE `creature_template` SET `lootid` = 42767, `pickpocketloot` = 42767, `skinloot` = 42767, `mingold` = 175255, `maxgold` = 175255 WHERE `entry` = 42767; -- Ivoroc
UPDATE `creature_template` SET `lootid` = 42768, `pickpocketloot` = 42768, `skinloot` = 42768, `mingold` = 175145, `maxgold` = 175145 WHERE `entry` = 42768; -- Maimgor
UPDATE `creature_template` SET `lootid` = 42802, `pickpocketloot` = 42802, `mingold` = 174591, `maxgold` = 174591 WHERE `entry` = 42802; -- Drakonid Slayer
UPDATE `creature_template` SET `lootid` = 42803, `pickpocketloot` = 42803, `mingold` = 175042, `maxgold` = 175042 WHERE `entry` = 42803; -- Drakeadon Mongrel
UPDATE `creature_template` SET `lootid` = 43119, `pickpocketloot` = 43119, `mingold` = 173830, `maxgold` = 173830 WHERE `entry` = 43119; -- Spirit of Angerforge
UPDATE `creature_template` SET `lootid` = 43122, `pickpocketloot` = 43122, `mingold` = 175314, `maxgold` = 175314 WHERE `entry` = 43122; -- Spirit of Corehammer
UPDATE `creature_template` SET `lootid` = 43125, `pickpocketloot` = 43125, `mingold` = 174121, `maxgold` = 174121 WHERE `entry` = 43125; -- Spirit of Moltenfist
UPDATE `creature_template` SET `lootid` = 43126, `pickpocketloot` = 43126, `mingold` = 175091, `maxgold` = 175091 WHERE `entry` = 43126; -- Spirit of Thaurissan
UPDATE `creature_template` SET `lootid` = 43127, `pickpocketloot` = 43127, `mingold` = 173730, `maxgold` = 173730 WHERE `entry` = 43127; -- Spirit of Ironstar
UPDATE `creature_template` SET `lootid` = 43128, `pickpocketloot` = 43128, `mingold` = 175923, `maxgold` = 175923 WHERE `entry` = 43128; -- Spirit of Anvilrage
UPDATE `creature_template` SET `lootid` = 43129, `pickpocketloot` = 43129, `mingold` = 175551, `maxgold` = 175551 WHERE `entry` = 43129; -- Spirit of Shadowforge
UPDATE `creature_template` SET `lootid` = 43130, `pickpocketloot` = 43130, `mingold` = 173936, `maxgold` = 173936 WHERE `entry` = 43130; -- Spirit of Burningeye
UPDATE `creature_template` SET `lootid` = 46083, `pickpocketloot` = 46083, `mingold` = 175150, `maxgold` = 175150 WHERE `entry` = 46083; -- Drakeadon Mongrel

DELETE FROM `creature_loot_template` WHERE `entry` IN (42649, 42764, 42767, 42768, 42802, 42803, 43119, 43122, 43125, 43126, 43127, 43128, 43129, 43130, 46083);
INSERT INTO `creature_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(42649, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(42649, 850001, 17.09, 1, 0, -850001, 1), -- uncommon world drops, level 85
(42649, 850002, 8.315, 1, 0, -850002, 1), -- poor world drops, level 85
(42649, 850003, 0.3741, 1, 0, -850003, 1), -- rare world drops, level 85
(42649, 870005, 0.11, 1, 0, -870005, 1), -- epic world drops
(42649, 870006, 0.1099, 1, 0, -870006, 1), -- recipes
(42764, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(42764, 850001, 18.88, 1, 0, -850001, 1), -- uncommon world drops, level 85
(42764, 850002, 6.985, 1, 0, -850002, 1), -- poor world drops, level 85
(42764, 850003, 0.574, 1, 0, -850003, 1), -- rare world drops, level 85
(42764, 870005, 0.1459, 1, 0, -870005, 1), -- epic world drops
(42764, 870006, 0.2608, 1, 0, -870006, 1), -- recipes
(42767, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(42767, 850001, 18.68, 1, 0, -850001, 1), -- uncommon world drops, level 85
(42767, 850002, 7.357, 1, 0, -850002, 1), -- poor world drops, level 85
(42767, 850003, 0.5939, 1, 0, -850003, 1), -- rare world drops, level 85
(42767, 870005, 0.11, 1, 0, -870005, 1), -- epic world drops
(42767, 870006, 0.264, 1, 0, -870006, 1), -- recipes
(42768, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(42768, 850001, 18.91, 1, 0, -850001, 1), -- uncommon world drops, level 85
(42768, 850002, 7.797, 1, 0, -850002, 1), -- poor world drops, level 85
(42768, 850003, 0.4769, 1, 0, -850003, 1), -- rare world drops, level 85
(42768, 870005, 0.0988, 1, 0, -870005, 1), -- epic world drops
(42768, 870006, 0.2301, 1, 0, -870006, 1), -- recipes
(42802, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(42802, 850001, 18.15, 1, 0, -850001, 1), -- uncommon world drops, level 85
(42802, 850002, 7.378, 1, 0, -850002, 1), -- poor world drops, level 85
(42802, 850003, 0.5346, 1, 0, -850003, 1), -- rare world drops, level 85
(42802, 870005, 0.1731, 1, 0, -870005, 1), -- epic world drops
(42802, 870006, 0.2438, 1, 0, -870006, 1), -- recipes
(42803, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(42803, 850001, 17.63, 1, 0, -850001, 1), -- uncommon world drops, level 85
(42803, 850002, 9.677, 1, 0, -850002, 1), -- poor world drops, level 85
(42803, 850003, 0.3965, 1, 0, -850003, 1), -- rare world drops, level 85
(42803, 870005, 0.0728, 1, 0, -870005, 1), -- epic world drops
(42803, 870006, 0.089, 1, 0, -870006, 1), -- recipes
(43119, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(43119, 850001, 16.89, 1, 0, -850001, 1), -- uncommon world drops, level 85
(43119, 850002, 11.03, 1, 0, -850002, 1), -- poor world drops, level 85
(43119, 850003, 0.3665, 1, 0, -850003, 1), -- rare world drops, level 85
(43119, 870005, 0.095, 1, 0, -870005, 1), -- epic world drops
(43119, 870006, 0.1901, 1, 0, -870006, 1), -- recipes
(43122, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(43122, 850001, 15.71, 1, 0, -850001, 1), -- uncommon world drops, level 85
(43122, 850002, 10.17, 1, 0, -850002, 1), -- poor world drops, level 85
(43122, 850003, 0.3624, 1, 0, -850003, 1), -- rare world drops, level 85
(43122, 870005, 0.0671, 1, 0, -870005, 1), -- epic world drops
(43122, 870006, 0.3626, 1, 0, -870006, 1), -- recipes
(43125, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(43125, 850001, 15.86, 1, 0, -850001, 1), -- uncommon world drops, level 85
(43125, 850002, 9.128, 1, 0, -850002, 1), -- poor world drops, level 85
(43125, 850003, 0.4901, 1, 0, -850003, 1), -- rare world drops, level 85
(43125, 870005, 0.2314, 1, 0, -870005, 1), -- epic world drops
(43125, 870006, 0.136, 1, 0, -870006, 1), -- recipes
(43126, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(43126, 850001, 15.18, 1, 0, -850001, 1), -- uncommon world drops, level 85
(43126, 850002, 12.44, 1, 0, -850002, 1), -- poor world drops, level 85
(43126, 850003, 0.4002, 1, 0, -850003, 1), -- rare world drops, level 85
(43126, 870005, 0.1242, 1, 0, -870005, 1), -- epic world drops
(43126, 870006, 0.2623, 1, 0, -870006, 1), -- recipes
(43127, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(43127, 850001, 16.82, 1, 0, -850001, 1), -- uncommon world drops, level 85
(43127, 850002, 9.344, 1, 0, -850002, 1), -- poor world drops, level 85
(43127, 850003, 0.3356, 1, 0, -850003, 1), -- rare world drops, level 85
(43127, 870005, 0.0645, 1, 0, -870005, 1), -- epic world drops
(43127, 870006, 0.1032, 1, 0, -870006, 1), -- recipes
(43128, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(43128, 850001, 16.72, 1, 0, -850001, 1), -- uncommon world drops, level 85
(43128, 850002, 9.387, 1, 0, -850002, 1), -- poor world drops, level 85
(43128, 850003, 0.3877, 1, 0, -850003, 1), -- rare world drops, level 85
(43128, 870005, 0.2142, 1, 0, -870005, 1), -- epic world drops
(43128, 870006, 0.2007, 1, 0, -870006, 1), -- recipes
(43129, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(43129, 850001, 15.37, 1, 0, -850001, 1), -- uncommon world drops, level 85
(43129, 850002, 7.184, 1, 0, -850002, 1), -- poor world drops, level 85
(43129, 850003, 0.2926, 1, 0, -850003, 1), -- rare world drops, level 85
(43129, 870005, 0.0798, 1, 0, -870005, 1), -- epic world drops
(43129, 870006, 0.133, 1, 0, -870006, 1), -- recipes
(43130, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(43130, 850001, 16.59, 1, 0, -850001, 1), -- uncommon world drops, level 85
(43130, 850002, 9.93, 1, 0, -850002, 1), -- poor world drops, level 85
(43130, 850003, 0.5907, 1, 0, -850003, 1), -- rare world drops, level 85
(43130, 870005, 0.223, 1, 0, -870005, 1), -- epic world drops
(43130, 870006, 0.1313, 1, 0, -870006, 1), -- recipes
(46083, 59461, 2.5, 1, 0, -59461, 1), -- epics of the Blackwing Descent trash
(46083, 850001, 17.77, 1, 0, -850001, 1), -- uncommon world drops, level 85
(46083, 850002, 11.58, 1, 0, -850002, 1), -- poor world drops, level 85
(46083, 850003, 0.6451, 1, 0, -850003, 1), -- rare world drops, level 85
(46083, 870005, 0.0936, 1, 0, -870005, 1), -- epic world drops
(46083, 870006, 0.2497, 1, 0, -870006, 1), -- recipes
(42649, 53010, 34.5, 1, 0, 1, 6), -- Embersilk Cloth
(42649, 68198, 12.8, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(42649, 58268, 6.495, 1, 0, 1, 1), -- Roasted Beef
(42649, 58256, 5.332, 1, 0, 1, 1), -- Sparkling Oasis Water
(42649, 68197, 4.8, 1, 0, 1, 2), -- Scavenged Animal Parts
(42649, 68601, 1.381, 1, 0, 1, 1), -- Scaleslicer
(42649, 59466, 1.359, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(42649, 68729, 1.197, 1, 0, 1, 1), -- Elementium Lockbox
(42764, 53010, 26.6, 1, 0, 1, 6), -- Embersilk Cloth
(42764, 68198, 15.6, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(42764, 58268, 4.7, 1, 0, 1, 1), -- Roasted Beef
(42764, 68197, 4.7, 1, 0, 1, 2), -- Scavenged Animal Parts
(42764, 52976, 3.634, 1, 0, 1, 1), -- Savage Leather
(42764, 52979, 2.882, 1, 0, 1, 1), -- Blackened Dragonscale
(42764, 68601, 1.952, 1, 0, 1, 1), -- Scaleslicer
(42764, 58256, 1.6, 1, 0, 1, 1), -- Sparkling Oasis Water
(42764, 68729, 1.274, 1, 0, 1, 1), -- Elementium Lockbox
(42764, 59466, 1.211, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(42767, 53010, 28.9, 1, 0, 2, 6), -- Embersilk Cloth
(42767, 68198, 6.7, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(42767, 68197, 4.4, 1, 0, 1, 2), -- Scavenged Animal Parts
(42767, 52976, 3.161, 1, 0, 1, 1), -- Savage Leather
(42767, 52979, 2.586, 1, 0, 1, 1), -- Blackened Dragonscale
(42767, 58256, 2.2, 1, 0, 1, 1), -- Sparkling Oasis Water
(42767, 68601, 1.945, 1, 0, 1, 1), -- Scaleslicer
(42767, 59466, 1.528, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(42767, 68729, 1.352, 1, 0, 1, 1), -- Elementium Lockbox
(42768, 53010, 21.6, 1, 0, 1, 6), -- Embersilk Cloth
(42768, 68198, 9.9, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(42768, 58268, 7.2, 1, 0, 1, 1), -- Roasted Beef
(42768, 52976, 2.6, 1, 0, 1, 1), -- Savage Leather
(42768, 52979, 1.655, 1, 0, 1, 1), -- Blackened Dragonscale
(42768, 68601, 1.612, 1, 0, 1, 1), -- Scaleslicer
(42768, 59466, 1.563, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(42768, 68729, 1.16, 1, 0, 1, 1), -- Elementium Lockbox
(42768, 52980, 0.5051, 1, 0, 1, 1), -- Pristine Hide
(42768, 52719, 0.0788, 1, 0, 1, 1), -- Greater Celestial Essence
(42802, 53010, 30.8, 1, 0, 1, 6), -- Embersilk Cloth
(42802, 68198, 17.3, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(42802, 58268, 11.5, 1, 0, 1, 1), -- Roasted Beef
(42802, 58256, 5.8, 1, 0, 1, 1), -- Sparkling Oasis Water
(42802, 68601, 1.8, 1, 0, 1, 1), -- Scaleslicer
(42802, 59466, 1.486, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(42802, 68729, 1.305, 1, 0, 1, 1), -- Elementium Lockbox
(42803, 53010, 28.6, 1, 0, 1, 6), -- Embersilk Cloth
(42803, 68198, 14.3, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(42803, 68197, 10.7, 1, 0, 1, 2), -- Scavenged Animal Parts
(42803, 58268, 8.9, 1, 0, 1, 1), -- Roasted Beef
(42803, 68601, 2.086, 1, 0, 1, 1), -- Scaleslicer
(42803, 33410, 1.8, 1, 0, 1, 1), -- Ice-Bound Plate Shoulderpads
(42803, 33426, 1.8, 1, 0, 1, 1), -- Chipped Timber Axe
(42803, 58256, 1.8, 1, 0, 1, 1), -- Sparkling Oasis Water
(42803, 59466, 1.65, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(42803, 68729, 1.189, 1, 0, 1, 1), -- Elementium Lockbox
(43119, 53010, 40, 1, 0, 1, 6), -- Embersilk Cloth
(43119, 68198, 12.5, 1, 0, 1, 1), -- Ruined Embersilk Scraps
(43119, 58268, 5, 1, 0, 1, 1), -- Roasted Beef
(43119, 58256, 2.5, 1, 0, 1, 1), -- Sparkling Oasis Water
(43119, 59466, 1.586, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(43119, 68601, 1.518, 1, 0, 1, 1), -- Scaleslicer
(43119, 68729, 0.9622, 1, 0, 1, 1), -- Elementium Lockbox
(43122, 53010, 29.4, 1, 0, 1, 5), -- Embersilk Cloth
(43122, 58268, 14.7, 1, 0, 1, 1), -- Roasted Beef
(43122, 68198, 14.7, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(43122, 58256, 5.9, 1, 0, 1, 1), -- Sparkling Oasis Water
(43122, 68601, 1.829, 1, 0, 1, 1), -- Scaleslicer
(43122, 59466, 1.237, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(43122, 68729, 1.183, 1, 0, 1, 1), -- Elementium Lockbox
(43122, 33375, 0.1802, 1, 0, 1, 1), -- Fur-Lined Bracers
(43125, 53010, 28.3, 1, 0, 2, 6), -- Embersilk Cloth
(43125, 68198, 15.2, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(43125, 58256, 10.9, 1, 0, 1, 1), -- Sparkling Oasis Water
(43125, 58268, 8.7, 1, 0, 1, 1), -- Roasted Beef
(43125, 68601, 2.166, 1, 0, 1, 1), -- Scaleslicer
(43125, 59466, 1.457, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(43125, 68729, 1.185, 1, 0, 1, 1), -- Elementium Lockbox
(43126, 53010, 41.33, 1, 0, 1, 1), -- Embersilk Cloth
(43126, 68198, 14, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(43126, 58268, 6.305, 1, 0, 1, 1), -- Roasted Beef
(43126, 68197, 4.7, 1, 0, 1, 2), -- Scavenged Animal Parts
(43126, 58256, 2.3, 1, 0, 1, 1), -- Sparkling Oasis Water
(43126, 68601, 1.808, 1, 0, 1, 1), -- Scaleslicer
(43126, 59466, 1.229, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(43126, 68729, 0.9939, 1, 0, 1, 1), -- Elementium Lockbox
(43127, 53010, 36.1, 1, 0, 1, 6), -- Embersilk Cloth
(43127, 58268, 16.7, 1, 0, 1, 1), -- Roasted Beef
(43127, 68198, 11.1, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(43127, 58256, 2.8, 1, 0, 1, 1), -- Sparkling Oasis Water
(43127, 68197, 2.8, 1, 0, 2, 2), -- Scavenged Animal Parts
(43127, 68601, 1.861, 1, 0, 1, 1), -- Scaleslicer
(43127, 68729, 1.253, 1, 0, 1, 1), -- Elementium Lockbox
(43127, 59466, 1.24, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(43128, 53010, 26.5, 1, 0, 1, 6), -- Embersilk Cloth
(43128, 68198, 26.5, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(43128, 59466, 1.698, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(43128, 68601, 1.658, 1, 0, 1, 1), -- Scaleslicer
(43128, 68729, 1.297, 1, 0, 1, 1), -- Elementium Lockbox
(43129, 53010, 43.01, 1, 0, 1, 1), -- Embersilk Cloth
(43129, 58268, 15.8, 1, 0, 1, 1), -- Roasted Beef
(43129, 68197, 5.3, 1, 0, 2, 2), -- Scavenged Animal Parts
(43129, 68601, 1.931, 1, 0, 1, 1), -- Scaleslicer
(43129, 68729, 1.585, 1, 0, 1, 1), -- Elementium Lockbox
(43129, 59466, 1.572, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(43130, 53010, 42.47, 1, 0, 1, 1), -- Embersilk Cloth
(43130, 58268, 6.9, 1, 0, 1, 1), -- Roasted Beef
(43130, 68197, 6.9, 1, 0, 1, 2), -- Scavenged Animal Parts
(43130, 58256, 3.4, 1, 0, 1, 1), -- Sparkling Oasis Water
(43130, 68198, 3.4, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(43130, 68601, 1.378, 1, 0, 1, 1), -- Scaleslicer
(43130, 59466, 1.273, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(43130, 68729, 1.234, 1, 0, 1, 1), -- Elementium Lockbox
(46083, 53010, 18.8, 1, 0, 1, 6), -- Embersilk Cloth
(46083, 68198, 18.8, 1, 0, 1, 2), -- Ruined Embersilk Scraps
(46083, 58256, 9.4, 1, 0, 1, 1), -- Sparkling Oasis Water
(46083, 58268, 3.1, 1, 0, 1, 1), -- Roasted Beef
(46083, 68197, 3.1, 1, 0, 2, 2), -- Scavenged Animal Parts
(46083, 68601, 1.562, 1, 0, 1, 1), -- Scaleslicer
(46083, 59466, 1.53, 1, 0, 1, 1), -- Ironstar's Impenetrable Cover
(46083, 68729, 1.27, 1, 0, 1, 1); -- Elementium Lockbox

DELETE FROM `pickpocketing_loot_template` WHERE `entry` IN (42649, 42764, 42767, 42768, 42802, 42803, 43119, 43122, 43125, 43126, 43127, 43128, 43129, 43130, 46083);
INSERT INTO `pickpocketing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(42649, 58269, 11.94, 1, 0, 1, 1), -- Massive Turkey Leg
(42649, 63291, 27.12, 1, 0, 1, 1), -- Blood Red Ale
(42649, 63310, 7.143, 1, 0, 1, 1), -- Eau de Taurene
(42649, 63316, 3.39, 1, 0, 1, 1), -- Blunt Pocketknife
(42649, 63317, 27.12, 1, 0, 1, 1), -- Lucky Raptor Claws
(42649, 63348, 25.42, 1, 0, 1, 1), -- Goblin Gentleman's Magazine
(42764, 52976, 81.58, 1, 0, 1, 4), -- Savage Leather
(42764, 52979, 55.26, 1, 0, 1, 2), -- Blackened Dragonscale
(42767, 52976, 86.78, 1, 0, 1, 3), -- Savage Leather
(42767, 52979, 62.81, 1, 0, 1, 2), -- Blackened Dragonscale
(42768, 52976, 85.35, 1, 0, 1, 3), -- Savage Leather
(42768, 52979, 62.12, 1, 0, 1, 2), -- Blackened Dragonscale
(42768, 52980, 0.5051, 1, 0, 1, 1), -- Pristine Hide
(42802, 58269, 17.33, 1, 0, 1, 1), -- Massive Turkey Leg
(42802, 63291, 22.54, 1, 0, 1, 1), -- Blood Red Ale
(42802, 63300, 12.68, 1, 0, 1, 1), -- Rogue's Draught
(42802, 63310, 15.49, 1, 0, 1, 1), -- Eau de Taurene
(42802, 63317, 22.54, 1, 0, 1, 1), -- Lucky Raptor Claws
(42802, 63348, 27.27, 1, 0, 1, 1), -- Goblin Gentleman's Magazine
(42802, 63349, 25.35, 1, 0, 1, 1), -- Flame-Scarred Junkbox
(42803, 63291, 29.63, 1, 0, 1, 1), -- Blood Red Ale
(42803, 63310, 12.5, 1, 0, 1, 1), -- Eau de Taurene
(42803, 63317, 24.07, 1, 0, 1, 1), -- Lucky Raptor Claws
(42803, 63348, 22.22, 1, 0, 1, 1), -- Goblin Gentleman's Magazine
(42803, 63349, 27.78, 1, 0, 1, 1), -- Flame-Scarred Junkbox
(43119, 58259, 5.208, 1, 0, 1, 1), -- Highland Sheep Cheese
(43119, 58261, 8.333, 1, 0, 1, 1), -- Buttery Wheat Roll
(43119, 63271, 7.292, 1, 0, 1, 1), -- A Steamy Romance Novel: Big Brass Bombs
(43119, 63272, 6.25, 1, 0, 1, 1), -- Fras Siabi's Smoked Cologne
(43119, 63273, 22.92, 1, 0, 1, 1), -- Checked Handkerchief
(43119, 63274, 12.5, 1, 0, 1, 1), -- Rabbit's Other Foot
(43119, 63275, 16.67, 1, 0, 1, 1), -- Gilnean Fortified Brandy
(43119, 63300, 22.92, 1, 0, 1, 1), -- Rogue's Draught
(43122, 58259, 6.061, 1, 0, 1, 1), -- Highland Sheep Cheese
(43122, 58261, 4.545, 1, 0, 1, 1), -- Buttery Wheat Roll
(43122, 63271, 3.03, 1, 0, 1, 1), -- A Steamy Romance Novel: Big Brass Bombs
(43122, 63272, 16.67, 1, 0, 1, 1), -- Fras Siabi's Smoked Cologne
(43122, 63273, 22.73, 1, 0, 1, 1), -- Checked Handkerchief
(43122, 63274, 21.21, 1, 0, 1, 1), -- Rabbit's Other Foot
(43122, 63275, 25.76, 1, 0, 1, 1), -- Gilnean Fortified Brandy
(43122, 63300, 12.12, 1, 0, 1, 1), -- Rogue's Draught
(43122, 68196, 1.515, 1, 0, 1, 1), -- Corroded Bronze Rivet
(43125, 58259, 2.778, 1, 0, 1, 1), -- Highland Sheep Cheese
(43125, 58261, 4.167, 1, 0, 1, 1), -- Buttery Wheat Roll
(43125, 63271, 9.722, 1, 0, 1, 1), -- A Steamy Romance Novel: Big Brass Bombs
(43125, 63272, 11.11, 1, 0, 1, 1), -- Fras Siabi's Smoked Cologne
(43125, 63273, 19.44, 1, 0, 1, 1), -- Checked Handkerchief
(43125, 63274, 18.06, 1, 0, 1, 1), -- Rabbit's Other Foot
(43125, 63275, 20.83, 1, 0, 1, 1), -- Gilnean Fortified Brandy
(43125, 63300, 11.11, 1, 0, 1, 1), -- Rogue's Draught
(43125, 63349, 26.39, 1, 0, 1, 1), -- Flame-Scarred Junkbox
(43126, 58259, 4.918, 1, 0, 1, 1), -- Highland Sheep Cheese
(43126, 58261, 13.11, 1, 0, 1, 1), -- Buttery Wheat Roll
(43126, 63269, 1.639, 1, 0, 1, 1), -- Loaded Gnomish Dice
(43126, 63271, 4.918, 1, 0, 1, 1), -- A Steamy Romance Novel: Big Brass Bombs
(43126, 63272, 6.557, 1, 0, 1, 1), -- Fras Siabi's Smoked Cologne
(43126, 63273, 18.03, 1, 0, 1, 1), -- Checked Handkerchief
(43126, 63274, 22.95, 1, 0, 1, 1), -- Rabbit's Other Foot
(43126, 63275, 24.59, 1, 0, 1, 1), -- Gilnean Fortified Brandy
(43126, 63300, 9.836, 1, 0, 1, 1), -- Rogue's Draught
(43126, 68196, 1.639, 1, 0, 1, 1), -- Corroded Bronze Rivet
(43127, 58259, 7.5, 1, 0, 1, 1), -- Highland Sheep Cheese
(43127, 58261, 7.5, 1, 0, 1, 1), -- Buttery Wheat Roll
(43127, 63271, 8.75, 1, 0, 1, 1), -- A Steamy Romance Novel: Big Brass Bombs
(43127, 63272, 6.25, 1, 0, 1, 1), -- Fras Siabi's Smoked Cologne
(43127, 63273, 11.25, 1, 0, 1, 1), -- Checked Handkerchief
(43127, 63274, 17.5, 1, 0, 1, 1), -- Rabbit's Other Foot
(43127, 63275, 18.75, 1, 0, 1, 1), -- Gilnean Fortified Brandy
(43127, 63300, 8.75, 1, 0, 1, 1), -- Rogue's Draught
(43127, 63349, 35, 1, 0, 1, 1), -- Flame-Scarred Junkbox
(43127, 68196, 3.75, 1, 0, 1, 1), -- Corroded Bronze Rivet
(43128, 58259, 4.762, 1, 0, 1, 1), -- Highland Sheep Cheese
(43128, 58261, 11.11, 1, 0, 1, 1), -- Buttery Wheat Roll
(43128, 63271, 7.936, 1, 0, 1, 1), -- A Steamy Romance Novel: Big Brass Bombs
(43128, 63272, 6.349, 1, 0, 1, 1), -- Fras Siabi's Smoked Cologne
(43128, 63273, 33.33, 1, 0, 1, 1), -- Checked Handkerchief
(43128, 63274, 17.46, 1, 0, 1, 1), -- Rabbit's Other Foot
(43128, 63275, 22.22, 1, 0, 1, 1), -- Gilnean Fortified Brandy
(43128, 63300, 9.091, 1, 0, 1, 1), -- Rogue's Draught
(43128, 68196, 1.587, 1, 0, 1, 1), -- Corroded Bronze Rivet
(43129, 58259, 3.774, 1, 0, 1, 1), -- Highland Sheep Cheese
(43129, 58261, 16.98, 1, 0, 1, 1), -- Buttery Wheat Roll
(43129, 63271, 11.32, 1, 0, 1, 1), -- A Steamy Romance Novel: Big Brass Bombs
(43129, 63272, 3.774, 1, 0, 1, 1), -- Fras Siabi's Smoked Cologne
(43129, 63273, 16.98, 1, 0, 1, 1), -- Checked Handkerchief
(43129, 63274, 24.53, 1, 0, 1, 1), -- Rabbit's Other Foot
(43129, 63275, 16.98, 1, 0, 1, 1), -- Gilnean Fortified Brandy
(43129, 63349, 33.96, 1, 0, 1, 1), -- Flame-Scarred Junkbox
(43130, 58259, 4.167, 1, 0, 1, 1), -- Highland Sheep Cheese
(43130, 58261, 9.722, 1, 0, 1, 1), -- Buttery Wheat Roll
(43130, 63271, 9.722, 1, 0, 1, 1), -- A Steamy Romance Novel: Big Brass Bombs
(43130, 63272, 11.11, 1, 0, 1, 1), -- Fras Siabi's Smoked Cologne
(43130, 63273, 19.44, 1, 0, 1, 1), -- Checked Handkerchief
(43130, 63274, 23.61, 1, 0, 1, 1), -- Rabbit's Other Foot
(43130, 63275, 27.78, 1, 0, 1, 1), -- Gilnean Fortified Brandy
(43130, 63300, 10, 1, 0, 1, 1), -- Rogue's Draught
(43130, 63349, 26.39, 1, 0, 1, 1), -- Flame-Scarred Junkbox
(43130, 68196, 1.389, 1, 0, 1, 1), -- Corroded Bronze Rivet
(46083, 58269, 27.87, 1, 0, 1, 1), -- Massive Turkey Leg
(46083, 63291, 31.03, 1, 0, 1, 1), -- Blood Red Ale
(46083, 63300, 10.34, 1, 0, 1, 1), -- Rogue's Draught
(46083, 63310, 13.79, 1, 0, 1, 1), -- Eau de Taurene
(46083, 63317, 20.69, 1, 0, 1, 1), -- Lucky Raptor Claws
(46083, 63318, 1.724, 1, 0, 1, 1), -- Chiming Stress Balls
(46083, 63349, 24.14, 1, 0, 1, 1); -- Flame-Scarred Junkbox

DELETE FROM `skinning_loot_template` WHERE `entry` IN (42764, 42767, 42768);
INSERT INTO `skinning_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(42764, 52976, 87.56, 1, 0, 1, 1), -- Savage Leather
(42764, 52979, 57.57, 1, 0, 1, 1), -- Blackened Dragonscale
(42767, 52976, 88.98, 1, 0, 1, 1), -- Savage Leather
(42767, 52979, 56.77, 1, 0, 1, 1), -- Blackened Dragonscale
(42768, 52976, 85, 1, 0, 1, 1), -- Savage Leather
(42768, 52979, 56.36, 1, 0, 1, 1); -- Blackened Dragonscale
