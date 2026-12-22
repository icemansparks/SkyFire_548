-- Dragon Soul has the 5.4.8 spawns of the Eye of Eternity, the deck of the Skyfire and the smoke in the sky.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Ported data, compared by position with the TrinityCore 4.3.4
-- world DB (TDB 434.22011).
-- Hagara the Stormbinder, the crew and guns of the Skyfire, and the smoke screens (58115) around the temple.
-- spawnMask bits are 1 << DifficultyID: 8 and 16 are 10 and 25-man, 32 and 64 their heroic modes, 128 is Raid Finder.
-- modelid only where the template has several models. A creature_addon row only for a patrol, or where it differs from the
-- template addon. Most paths of the source are one recorded move, an open line with a doubled end point, and no patrol: those
-- spawns stand.
-- Creature guids 14193671-14193770.

SET @CGUID := 14193671;

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+99 AND `map` = 967;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `modelid`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `curhealth`, `curmana`, `MovementType`) VALUES
(@CGUID+0, 53488, 967, 120, 16925, 13622.2, 13621.7, 123.567, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+1, 53488, 967, 120, 16925, 13622.2, 13600, 123.567, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+2, 53488, 967, 120, 16925, 13451.1, -12142.6, 150.925, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+3, 53488, 967, 120, 16925, 13431.3, -12124.3, 150.934, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+4, 53488, 967, 120, 16925, 13430.4, -12140.8, 150.934, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+5, 53488, 967, 120, 16925, 13451.5, -12124.9, 150.924, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+6, 55091, 967, 120, 11686, 13449.7, -12164.7, 140.858, 0, 7200, 0, 42, 0, 0), -- General Purpose Bunny JMF (Look 2 - Flying, Infinite AOI)
(@CGUID+7, 55091, 967, 120, 11686, 13438.1, -12164.7, 140.706, 0, 7200, 0, 42, 0, 0), -- General Purpose Bunny JMF (Look 2 - Flying, Infinite AOI)
(@CGUID+8, 55091, 967, 120, 11686, 13421.1, -12163.6, 140.927, 0, 7200, 0, 42, 0, 0), -- General Purpose Bunny JMF (Look 2 - Flying, Infinite AOI)
(@CGUID+9, 55091, 967, 120, 11686, 13429.6, -12164.4, 140.658, 0, 7200, 0, 42, 0, 0), -- General Purpose Bunny JMF (Look 2 - Flying, Infinite AOI)
(@CGUID+10, 55689, 967, 248, 0, 13587.4, 13612, 122.43, 5.93, 604800, 0, 34356800, 947000, 0), -- Hagara the Stormbinder
(@CGUID+11, 55870, 967, 120, 0, 13468.2, -12139.1, 150.899, 3.05433, 7200, 0, 232470, 0, 0), -- Sky Captain Swayze
(@CGUID+12, 55891, 967, 120, 0, 13468.2, -12142.1, 150.897, 3.08923, 7200, 0, 193725, 0, 0), -- Ka'anu Reevs
(@CGUID+13, 56176, 967, 120, 11686, 13631.3, 13617.4, 123.567, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+14, 56176, 967, 120, 11686, 13551.1, 13602.4, 123.567, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+15, 56176, 967, 120, 11686, 13562.7, 13567.9, 124.564, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+16, 56176, 967, 120, 11686, 13572.1, 13595.5, 122.503, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+17, 56176, 967, 120, 11686, 13538.7, 13611.7, 124.564, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+18, 56176, 967, 120, 11686, 13558.7, 13640.5, 123.567, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+19, 56176, 967, 120, 11686, 13592.2, 13651.9, 123.567, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+20, 56176, 967, 120, 11686, 13584.6, 13569.6, 123.567, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+21, 56176, 967, 120, 11686, 13602.5, 13606.2, 122.503, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+22, 56176, 967, 120, 11686, 13587.2, 13624.8, 122.503, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+23, 56176, 967, 120, 11686, 13616.3, 13592.8, 123.567, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+24, 56176, 967, 120, 11686, 13610.9, 13637.1, 123.567, 0, 7200, 0, 77490, 0, 0), -- Dummy Lightning Target
(@CGUID+25, 56630, 967, 120, 0, 13397.5, -12136.5, 153.862, 2.21657, 7200, 0, 7749000, 890800, 0), -- Alexstrasza the Life-Binder
(@CGUID+26, 56664, 967, 120, 0, 13397.5, -12125.7, 153.862, 3.82227, 7200, 0, 7749000, 890800, 0), -- Kalecgos
(@CGUID+27, 56665, 967, 120, 0, 13387.7, -12134.8, 153.894, 0.628318, 7200, 0, 7749000, 890800, 0), -- Ysera the Awakened
(@CGUID+28, 56666, 967, 120, 0, 13387.7, -12126.2, 153.902, 5.42797, 7200, 0, 7749000, 890800, 0), -- Nozdormu the Timeless One
(@CGUID+29, 56681, 967, 120, 0, 13430.2, -12154.5, 152.083, 4.62512, 7200, 0, 77490, 200, 0), -- Skyfire Harpoon Gun
(@CGUID+30, 56681, 967, 120, 0, 13432.3, -12110.6, 152.081, 1.5708, 7200, 0, 77490, 200, 0), -- Skyfire Harpoon Gun
(@CGUID+31, 56694, 967, 120, 0, 13392.5, -12130.7, 156.187, 3.05433, 7200, 0, 858920, 94700, 0), -- The Dragon Soul
(@CGUID+32, 57238, 967, 120, 11686, 13427.4, -12141.9, 150.87, 0, 7200, 0, 61902, 0, 0), -- Onslaught Target
(@CGUID+33, 57238, 967, 120, 11686, 13447.4, -12141.9, 150.855, 0, 7200, 0, 61902, 0, 0), -- Onslaught Target
(@CGUID+34, 57238, 967, 120, 11686, 13422.4, -12126.9, 150.883, 0, 7200, 0, 61902, 0, 0), -- Onslaught Target
(@CGUID+35, 57238, 967, 120, 11686, 13422.4, -12136.9, 150.918, 0, 7200, 0, 61902, 0, 0), -- Onslaught Target
(@CGUID+36, 57238, 967, 120, 11686, 13437.4, -12126.9, 150.786, 0, 7200, 0, 61902, 0, 0), -- Onslaught Target
(@CGUID+37, 57238, 967, 120, 11686, 13452.4, -12131.9, 150.842, 0, 7200, 0, 61902, 0, 0), -- Onslaught Target
(@CGUID+38, 57238, 967, 120, 11686, 13432.4, -12136.9, 150.917, 0, 7200, 0, 61902, 0, 0), -- Onslaught Target
(@CGUID+39, 57238, 967, 120, 11686, 13442.4, -12141.9, 150.84, 0, 7200, 0, 61902, 0, 0), -- Onslaught Target
(@CGUID+40, 57238, 967, 120, 11686, 13437.4, -12121.9, 150.773, 0, 7200, 0, 61902, 0, 0), -- Onslaught Target
(@CGUID+41, 57260, 967, 120, 0, 13444, -12110.7, 152.099, 1.5708, 7200, 0, 77490, 17816, 0), -- Skyfire Cannon
(@CGUID+42, 57260, 967, 120, 0, 13421.2, -12110.6, 152.131, 1.5708, 7200, 0, 77490, 17816, 0), -- Skyfire Cannon
(@CGUID+43, 57260, 967, 120, 0, 13418.7, -12153.4, 152.12, 4.66003, 7200, 0, 77490, 17816, 0), -- Skyfire Cannon
(@CGUID+44, 57260, 967, 120, 0, 13441.6, -12155.3, 152.098, 4.62512, 7200, 0, 77490, 17816, 0), -- Skyfire Cannon
(@CGUID+45, 57264, 967, 120, 27332, 13493.9, -12147.2, 170.814, 4.94408, 7200, 0, 154980, 0, 0), -- Skyfire Commando
(@CGUID+46, 57264, 967, 120, 27332, 13496.7, -12125.2, 170.697, 1.99396, 7200, 0, 154980, 0, 0), -- Skyfire Commando
(@CGUID+47, 57264, 967, 120, 26998, 13506.1, -12133.1, 170.561, 0, 7200, 0, 154980, 0, 0), -- Skyfire Commando
(@CGUID+48, 57264, 967, 120, 27331, 13486.7, -12159.6, 155.418, 1.46918, 7200, 0, 154980, 0, 0), -- Skyfire Commando
(@CGUID+49, 57264, 967, 120, 27332, 13505.7, -12138.5, 170.561, 0, 7200, 0, 154980, 0, 0), -- Skyfire Commando
(@CGUID+50, 57264, 967, 120, 26997, 13491.2, -12089.3, 155.497, 1.51844, 7200, 0, 154980, 0, 0), -- Skyfire Commando
(@CGUID+51, 57264, 967, 120, 26998, 13486.6, -12181.1, 155.498, 4.59022, 7200, 0, 154980, 0, 0), -- Skyfire Commando
(@CGUID+52, 57264, 967, 120, 27331, 13496.6, -12113.9, 164.936, 1.55799, 7200, 0, 154980, 0, 0), -- Skyfire Commando
(@CGUID+53, 57265, 967, 120, 26992, 13469, -12118, 150.895, 4.07839, 7200, 0, 77490, 0, 0), -- Skyfire Deckhand
(@CGUID+54, 57265, 967, 120, 26989, 13441.5, -12154.2, 151.983, 4.64258, 7200, 0, 77490, 0, 0), -- Skyfire Deckhand
(@CGUID+55, 57265, 967, 120, 26990, 13455.6, -12110.9, 152.14, 1.32645, 7200, 0, 77490, 0, 0), -- Skyfire Deckhand
(@CGUID+56, 57265, 967, 120, 26990, 13419.7, -12152.5, 152.172, 3.87463, 7200, 0, 77490, 0, 0), -- Skyfire Deckhand
(@CGUID+57, 57265, 967, 120, 26991, 13415.5, -12135.2, 150.912, 4.53786, 7200, 0, 77490, 0, 0), -- Skyfire Deckhand
(@CGUID+58, 57265, 967, 120, 26989, 13414.2, -12128.4, 150.906, 2.3911, 7200, 0, 77490, 0, 0), -- Skyfire Deckhand
(@CGUID+59, 57266, 967, 120, 0, 13393.2, -12130.7, 153.947, 3.05433, 7200, 0, 858920, 94700, 0), -- Thrall
(@CGUID+60, 57379, 967, 120, 24719, 13634.4, 13612.1, 126.637, 3.14159, 7200, 0, 154980, 0, 0), -- Travel to Wyrmrest Summit
(@CGUID+61, 57852, 967, 120, 11686, 13459.9, -12105.2, 155.18, 0, 7200, 0, 61902, 0, 0), -- Fire Stalker
(@CGUID+62, 57852, 967, 120, 11686, 13494.4, -12156.3, 155.496, 0, 7200, 0, 61902, 0, 0), -- Fire Stalker
(@CGUID+63, 57852, 967, 120, 11686, 13395.8, -12144.9, 161.41, 0, 7200, 0, 61902, 0, 0), -- Fire Stalker
(@CGUID+64, 57852, 967, 120, 11686, 13366.9, -12129.9, 163.162, 0, 7200, 0, 61902, 0, 0), -- Fire Stalker
(@CGUID+65, 57852, 967, 120, 11686, 13471.4, -12136.9, 163.368, 0, 7200, 0, 61902, 0, 0), -- Fire Stalker
(@CGUID+66, 57882, 967, 120, 24719, 13496.4, -12130.4, 158.573, 3.03687, 7200, 0, 154980, 0, 0), -- Travel to Wyrmrest Base
(@CGUID+67, 57920, 967, 120, 11686, 13461.2, -12134.1, 151.111, 0, 7200, 0, 61902, 0, 0), -- Deck Fire Controller
(@CGUID+68, 58115, 967, 120, 38497, -1918.86, -2397.97, 377.436, 3.19396, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+69, 58115, 967, 120, 38497, -1709.52, -2259.04, 358.603, 1.04719, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+70, 58115, 967, 120, 38497, -1623.23, -2396.22, 353.285, 6.26573, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+71, 58115, 967, 120, 38497, -1815.66, -2524.04, 345.37, 4.4855, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+72, 58115, 967, 120, 38497, -1802.6, -2247.97, 365.274, 1.67552, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+73, 58115, 967, 120, 38497, -1861.11, -2264.98, 358.843, 2.0944, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+74, 58115, 967, 120, 38497, -1945.8, -2389.59, 348.927, 3.1067, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+75, 58115, 967, 120, 38497, -1764.78, -2533.47, 352.917, 4.85202, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+76, 58115, 967, 120, 38497, -1757.37, -2544.61, 363.678, 4.64258, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+77, 58115, 967, 120, 38497, -1939.96, -2370.21, 343.565, 3.00196, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+78, 58115, 967, 120, 38497, -1773, -2241.2, 348.326, 1.48353, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+79, 58115, 967, 120, 38497, -1780.27, -2252.41, 353.285, 1.51844, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+80, 58115, 967, 120, 38497, -1926.13, -2377.05, 384.198, 3.03688, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+81, 58115, 967, 120, 38497, -1940.63, -2362.04, 360.28, 2.93215, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+82, 58115, 967, 120, 38497, -1761.36, -2249.34, 361.449, 1.41372, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+83, 58115, 967, 120, 38497, -1632.31, -2379.2, 349.221, 0.087269, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+84, 58115, 967, 120, 38497, -1867.77, -2391.05, 341.521, 4.55514, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+85, 58115, 967, 120, 38497, -1896.82, -2423.57, 371.317, 4.84539, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+86, 58115, 967, 120, 38497, -1795.43, -2502.13, 341.541, 5.70053, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+87, 58115, 967, 120, 38497, -1652.35, -2392.17, 353.152, 6.23725, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+88, 58115, 967, 120, 38497, -1701.94, -2448.34, 341.521, 5.76716, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+89, 58115, 967, 120, 38497, -1846.62, -2437.34, 372.722, 5.14625, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+90, 58115, 967, 120, 38497, -1698.81, -2353.31, 360.505, 2.16605, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+91, 58115, 967, 120, 38497, -1613.68, -2375.71, 356.824, 0.104708, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+92, 58115, 967, 120, 38497, -1822.53, -2518.5, 371.748, 4.41568, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+93, 58115, 967, 120, 38497, -1867.02, -2454.3, 341.521, 5.28596, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+94, 58115, 967, 120, 38497, -1743.48, -2311.5, 359.535, 6.11843, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+95, 58115, 967, 120, 38497, -1708.74, -2495.88, 370.74, 0.274681, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+96, 58115, 967, 120, 38497, -1725.18, -2280.52, 369.519, 5.95775, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+97, 58115, 967, 120, 38497, -1858.14, -2360.58, 358.773, 3.97621, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+98, 58115, 967, 120, 38497, -1817.32, -2468.95, 341.521, 2.80707, 7200, 0, 32, 0, 0), -- Twilight Assaulter Smoke Screen
(@CGUID+99, 58115, 967, 120, 38497, -1882.42, -2411.64, 358.035, 4.10488, 7200, 0, 32, 0, 0); -- Twilight Assaulter Smoke Screen

DELETE FROM `creature_addon` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+99;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`) VALUES
(@CGUID+10, 0, 0, 0, 1, 0, '109247'), -- Hagara the Stormbinder
(@CGUID+11, 0, 0, 0, 1, 0, '104953'), -- Sky Captain Swayze
(@CGUID+12, 0, 0, 0, 1, 0, '105008'), -- Ka'anu Reevs
(@CGUID+31, 0, 0, 50331648, 1, 0, ''), -- The Dragon Soul
(@CGUID+59, 0, 0, 0, 1, 0, '108035'), -- Thrall
(@CGUID+60, 0, 0, 0, 1, 0, '108203'), -- Travel to Wyrmrest Summit
(@CGUID+66, 0, 0, 0, 1, 0, '108203'); -- Travel to Wyrmrest Base
-- Summon Enabler Stalker
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 99201' FROM `creature` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+5;
-- General Purpose Bunny JMF (Look 2 - Flying, Infinite AOI)
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 50331648, 1, 0, '' FROM `creature` WHERE `guid` BETWEEN @CGUID+6 AND @CGUID+9;
-- Skyfire Deckhand
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 69, '' FROM `creature` WHERE `guid` BETWEEN @CGUID+55 AND @CGUID+58;
-- Twilight Assaulter Smoke Screen
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 50331648, 1, 0, '109247' FROM `creature` WHERE `guid` BETWEEN @CGUID+68 AND @CGUID+99;
