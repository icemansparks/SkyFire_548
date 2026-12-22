-- Dragon Soul has its 5.4.8 ground trash and Morchok; the map had no creatures.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Ported data, compared by position with the TrinityCore 4.3.4
-- world DB (TDB 434.22011).
-- Morchok, the elementals, the Twilight siege and its portals around Wyrmrest Temple.
-- spawnMask bits are 1 << DifficultyID: 8 and 16 are 10 and 25-man, 32 and 64 their heroic modes, 128 is Raid Finder.
-- modelid only where the template has several models. A creature_addon row only for a patrol, or where it differs from the
-- template addon. Most paths of the source are one recorded move, an open line with a doubled end point, and no patrol: those
-- spawns stand.
-- Creature guids 14193212-14193292.

SET @CGUID := 14193212;

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+80 AND `map` = 967;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `modelid`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `curhealth`, `curmana`, `MovementType`) VALUES
(@CGUID+0, 55265, 967, 120, 0, -1997.53, -2408.27, 70.1805, 0.276496, 604800, 0, 36000200, 9470, 0), -- Morchok
(@CGUID+1, 57158, 967, 120, 0, -2169.54, -2504.27, 75.8664, 1.72958, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+2, 57158, 967, 120, 0, -2150.48, -2501.27, 76.8297, 1.66046, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+3, 57158, 967, 120, 0, -2005.11, -2273.26, 73.2131, 4.67329, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+4, 57158, 967, 120, 0, -2144.78, -2298.52, 78.1539, 3.01429, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+5, 57158, 967, 120, 0, -2076.85, -2590.29, 82.4004, 0.872073, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+6, 57158, 967, 120, 0, -2059.04, -2563.89, 79.2572, 0.220362, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+7, 57158, 967, 120, 0, -2093.69, -2405.19, 72.4149, 3.06845, 7200, 0, 3487050, 8908, 2), -- Earthen Destroyer
(@CGUID+8, 57158, 967, 248, 0, -2056.89, -2385.63, 73.7524, 3.10945, 7200, 0, 7749000, 4412, 0), -- Earthen Destroyer
(@CGUID+9, 57158, 967, 248, 0, -2055.29, -2424.8, 72.7198, 2.99557, 7200, 0, 7749000, 4412, 0), -- Earthen Destroyer
(@CGUID+10, 57158, 967, 248, 0, -2220.78, -2484.5, 79.079, 1.95457, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+11, 57158, 967, 120, 0, -2189.02, -2408.99, 83.2142, 3.01593, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+12, 57158, 967, 120, 0, -2187.66, -2343.94, 80.4849, 1.51111, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+13, 57158, 967, 120, 0, -2077.38, -2495.57, 75.1407, 3.76991, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+14, 57158, 967, 120, 0, -2128.77, -2578.66, 79.9226, 3.08923, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+15, 57158, 967, 120, 0, -2047.48, -2355.12, 72.0458, 2.44346, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+16, 57158, 967, 120, 0, -2227.97, -2557.91, 71.8403, 1.88496, 7200, 0, 3487050, 8908, 0), -- Earthen Destroyer
(@CGUID+17, 57159, 967, 248, 0, -2086.16, -2393.18, 73.6133, 3.09594, 7200, 0, 3487050, 0, 2), -- Earthen Soldier
(@CGUID+18, 57159, 967, 248, 0, -2085.12, -2416.29, 71.8677, 3.06453, 7200, 0, 3487050, 0, 2), -- Earthen Soldier
(@CGUID+19, 57159, 967, 120, 0, -1995.39, -2289.73, 68.4466, 4.247, 7200, 0, 2324700, 100, 0), -- Earthen Soldier
(@CGUID+20, 57159, 967, 120, 0, -2016.3, -2279.61, 73.2224, 0.279105, 7200, 0, 2324700, 100, 0), -- Earthen Soldier
(@CGUID+21, 57159, 967, 120, 0, -2047.99, -2541.72, 76.5369, 1.95953, 7200, 0, 2324700, 100, 0), -- Earthen Soldier
(@CGUID+22, 57159, 967, 120, 0, -2034.72, -2514.04, 71.0356, 4.87722, 7200, 0, 2324700, 100, 0), -- Earthen Soldier
(@CGUID+23, 57159, 967, 120, 0, -2130.09, -2348, 81.872, 2.60054, 7200, 0, 2324700, 100, 0), -- Earthen Soldier
(@CGUID+24, 57159, 967, 120, 0, -2118.19, -2354.07, 81.872, 2.37365, 7200, 0, 2324700, 100, 0), -- Earthen Soldier
(@CGUID+25, 57159, 967, 120, 0, -2111.57, -2341.89, 81.8855, 3.42085, 7200, 0, 2324700, 100, 0), -- Earthen Soldier
(@CGUID+26, 57159, 967, 120, 0, -2121.97, -2342.31, 81.872, 1.58825, 7200, 0, 2324700, 100, 0), -- Earthen Soldier
(@CGUID+27, 57160, 967, 120, 0, -2161.01, -2494.52, 76.176, 1.6533, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+28, 57160, 967, 120, 0, -2145.92, -2308.42, 78.3849, 3.02595, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+29, 57160, 967, 120, 0, -2053.18, -2572.72, 78.139, 3.36193, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+30, 57160, 967, 120, 0, -2044.28, -2516.91, 72.108, 4.88113, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+31, 57160, 967, 248, 0, -2057.76, -2403.46, 73.5168, 3.12909, 7200, 0, 7749000, 4412, 0), -- Ancient Water Lord
(@CGUID+32, 57160, 967, 248, 0, -2230.05, -2450.06, 83.1158, 5.04903, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+33, 57160, 967, 120, 0, -2192.77, -2393.94, 83.3828, 3.07484, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+34, 57160, 967, 120, 0, -2199.69, -2315.4, 83.8803, 5.45381, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+35, 57160, 967, 120, 0, -2107.68, -2514.01, 78.8494, 0.680678, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+36, 57160, 967, 120, 0, -2164.72, -2580, 75.8791, 6.23082, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+37, 57160, 967, 120, 0, -2072.76, -2330.24, 76.6181, 5.63741, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+38, 57160, 967, 120, 0, -2242.79, -2525.59, 70.7333, 5.02655, 7200, 0, 3487050, 8908, 0), -- Ancient Water Lord
(@CGUID+39, 57206, 967, 120, 27823, -2246.52, -2388.83, 86.5681, 1.09583, 7200, 0, 82994, 0, 0), -- Pure Waters
(@CGUID+40, 57206, 967, 120, 27823, -2232.75, -2465.69, 82.1658, 3.52389, 7200, 0, 82994, 0, 0), -- Pure Waters
(@CGUID+41, 57206, 967, 120, 27823, -2194.83, -2339.64, 80.5731, 3.93959, 7200, 0, 82994, 0, 0), -- Pure Waters
(@CGUID+42, 57206, 967, 120, 27823, -2076.67, -2396.43, 74.2339, 4.45547, 7200, 0, 82994, 0, 0), -- Pure Waters
(@CGUID+43, 57206, 967, 120, 27823, -2167.49, -2501.34, 75.7307, 2.93356, 7200, 0, 82994, 0, 0), -- Pure Waters
(@CGUID+44, 57206, 967, 120, 27823, -2076.41, -2332.14, 76.102, 3.09304, 7200, 0, 82994, 0, 0), -- Pure Waters
(@CGUID+45, 57206, 967, 120, 27823, -2110.34, -2507.82, 78.0217, 0.951566, 7200, 0, 82994, 0, 0), -- Pure Waters
(@CGUID+46, 57231, 967, 248, 39581, -2188.18, -2327.78, 86.3943, 4.95902, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+47, 57231, 967, 248, 39581, -2224.36, -2467.28, 86.9341, 3.34472, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+48, 57231, 967, 120, 39581, -1941.61, -2542.95, 64.0374, 0.872665, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+49, 57231, 967, 120, 39581, -2235.29, -2541.95, 71.0676, 0, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+50, 57231, 967, 120, 39581, -2092.65, -2507.05, 77.7093, 0, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+51, 57231, 967, 120, 39581, -1971.2, -2310.62, 64.1745, 6.03884, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+52, 57231, 967, 120, 39581, -1968.88, -2487.97, 63.6711, 0.331613, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+53, 57231, 967, 120, 39581, -2147.18, -2579.14, 77.4418, 1.20428, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+54, 57231, 967, 120, 39581, -2062.34, -2343.12, 75.0955, 4.95674, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+55, 57231, 967, 120, 39581, -1909.45, -2249.81, 58.8439, 5.58505, 7200, 0, 1659880, 0, 0), -- Twilight Portal
(@CGUID+56, 57280, 967, 248, 0, -2183.88, -2320.59, 81.9827, 3.96736, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+57, 57280, 967, 248, 0, -2213.56, -2465.88, 79.7484, 3.30545, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+58, 57280, 967, 120, 34631, -2146.53, -2591.85, 76.6864, 1.64061, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+59, 57280, 967, 120, 34631, -2147.92, -2565.73, 77.4483, 4.79965, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+60, 57280, 967, 120, 34631, -1949.99, -2536.64, 65.4531, 5.58505, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+61, 57280, 967, 120, 34631, -1945.98, -2549.06, 64.9011, 0.872665, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+62, 57280, 967, 120, 34631, -1932.75, -2549.85, 62.5344, 2.40855, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+63, 57280, 967, 120, 34631, -2234.52, -2470.76, 82.4031, 0.324853, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+64, 57280, 967, 120, 34631, -2049.95, -2329.34, 72.6154, 3.94444, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+65, 57280, 967, 120, 34631, -2071.47, -2352.1, 76.3256, 1.11701, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+66, 57280, 967, 120, 34631, -2101.29, -2491.81, 75.9123, 5.2709, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+67, 57280, 967, 120, 34631, -2082.64, -2517.94, 77.6597, 2.44346, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+68, 57280, 967, 120, 34631, -1971.68, -2300.25, 64.7033, 4.4855, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+69, 57280, 967, 120, 34631, -1982.64, -2310.07, 65.7568, 6.03884, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+70, 57280, 967, 120, 34631, -1976.67, -2321.34, 64.2443, 0.820305, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+71, 57280, 967, 120, 34631, -1974.81, -2478.87, 64.5605, 5.11381, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+72, 57280, 967, 120, 34631, -1963.69, -2497.09, 63.0064, 2.05949, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+73, 57280, 967, 120, 34631, -1976.16, -2492.52, 64.1227, 0.453786, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+74, 57280, 967, 120, 34631, -2199.69, -2333.44, 80.8183, 0.579086, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+75, 57280, 967, 120, 34631, -2245.69, -2546.06, 70.6892, 0.436332, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+76, 57280, 967, 120, 34631, -2224.39, -2537.38, 71.1649, 3.59538, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+77, 57280, 967, 120, 34631, -1905.04, -2238.86, 59.0304, 4.53786, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+78, 57280, 967, 120, 34631, -1915.65, -2258.59, 58.1424, 0.942478, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+79, 57280, 967, 120, 34631, -1917.57, -2244.71, 60.2448, 5.70723, 7200, 0, 1991850, 201140, 0), -- Twilight Siege Captain
(@CGUID+80, 57684, 967, 120, 0, -2223.11, -2397.47, 85.1713, 3.1826, 7200, 0, 2074850, 0, 0); -- Image of Tyrygosa

DELETE FROM `creature_addon` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+80;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`) VALUES
(@CGUID+0, 0, 0, 0, 1, 0, '109247'), -- Morchok
(@CGUID+7, (@CGUID+7)*10, 0, 0, 1, 0, '109247'), -- Earthen Destroyer
(@CGUID+11, 0, 0, 0, 1, 0, '109247'), -- Earthen Destroyer
(@CGUID+12, 0, 0, 0, 1, 0, '109247'), -- Earthen Destroyer
(@CGUID+17, (@CGUID+17)*10, 0, 0, 0, 0, ''), -- Earthen Soldier
(@CGUID+18, (@CGUID+18)*10, 0, 0, 0, 0, ''), -- Earthen Soldier
(@CGUID+33, 0, 0, 0, 1, 0, '109247'), -- Ancient Water Lord
(@CGUID+34, 0, 0, 0, 1, 0, '109247'), -- Ancient Water Lord
(@CGUID+46, 0, 0, 50331648, 1, 0, ''), -- Twilight Portal
(@CGUID+47, 0, 0, 50331648, 1, 0, ''), -- Twilight Portal
(@CGUID+80, 0, 0, 0, 1, 0, '108841'); -- Image of Tyrygosa
-- Earthen Destroyer
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247' FROM `creature` WHERE `guid` BETWEEN @CGUID+1 AND @CGUID+6;
-- Earthen Destroyer
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 51835' FROM `creature` WHERE `guid` BETWEEN @CGUID+13 AND @CGUID+16;
-- Earthen Soldier
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 107849' FROM `creature` WHERE `guid` BETWEEN @CGUID+19 AND @CGUID+26;
-- Ancient Water Lord
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247' FROM `creature` WHERE `guid` BETWEEN @CGUID+27 AND @CGUID+30;
-- Ancient Water Lord
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 51835' FROM `creature` WHERE `guid` BETWEEN @CGUID+35 AND @CGUID+38;
-- Twilight Portal
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 50331648, 1, 0, '109247' FROM `creature` WHERE `guid` BETWEEN @CGUID+48 AND @CGUID+55;
-- Twilight Siege Captain
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247' FROM `creature` WHERE `guid` BETWEEN @CGUID+58 AND @CGUID+79;

DELETE FROM `waypoint_data` WHERE `id` BETWEEN (@CGUID+0)*10 AND (@CGUID+80)*10;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
-- Earthen Destroyer
((@CGUID+7)*10, 0, -2124.88, -2404.02, 79.239, 0),
((@CGUID+7)*10, 1, -2155.41, -2400.98, 81.143, 0),
((@CGUID+7)*10, 2, -2124.88, -2404.02, 79.239, 0),
((@CGUID+7)*10, 3, -2093.69, -2405.19, 72.4149, 0),
-- Earthen Soldier
((@CGUID+17)*10, 0, -2115.26, -2390.33, 77.3262, 0),
((@CGUID+17)*10, 1, -2147.9, -2389.6, 80.8009, 0),
((@CGUID+17)*10, 2, -2115.26, -2390.33, 77.3262, 0),
((@CGUID+17)*10, 3, -2086.16, -2393.18, 73.6133, 0),
-- Earthen Soldier
((@CGUID+18)*10, 0, -2117.98, -2418.85, 76.0988, 0),
((@CGUID+18)*10, 1, -2147.8, -2417.02, 80.74, 0),
((@CGUID+18)*10, 2, -2117.98, -2418.85, 76.0988, 0),
((@CGUID+18)*10, 3, -2085.12, -2416.29, 71.8677, 0);
