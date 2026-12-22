-- Dragon Soul has the 5.4.8 spawns of the two lairs below the temple and of Deathwing's platforms.
-- Source: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16. Ported data, compared by position with the TrinityCore 4.3.4
-- world DB (TDB 434.22011).
-- Warlord Zon'ozz, Yor'sahj, their tentacles and globules, the Aspects, targets and stalkers at the Maelstrom, and
-- Deathwing's back plates. Deathwing himself comes from a script in 5.4.8 and is left out.
-- The Greater Caches and Elementium Fragments have a negative respawn time: they stay hidden until a script shows them. The
-- 25-man heroic ones (209897, 210220) get 64: the source has them at 8, a second 10-man spawn. The Raid Finder caches have
-- spawnMask 0 there and are left out.
-- spawnMask bits are 1 << DifficultyID: 8 and 16 are 10 and 25-man, 32 and 64 their heroic modes, 128 is Raid Finder.
-- modelid only where the template has several models. A creature_addon row only for a patrol, or where it differs from the
-- template addon. Most paths of the source are one recorded move, an open line with a doubled end point, and no patrol: those
-- spawns stand.
-- Creature guids 14193771-14193918, gameobject guids 9069088-9069103.

SET @CGUID := 14193771;
SET @OGUID := 9069088;

DELETE FROM `creature` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+147 AND `map` = 967;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `modelid`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `curhealth`, `curmana`, `MovementType`) VALUES
(@CGUID+0, 53488, 967, 120, 16925, -1871.88, -3079.85, -175.26, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+1, 53488, 967, 120, 16925, -1846.25, -3069.19, -178.385, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+2, 53488, 967, 120, 16925, -1823.24, -3078.79, -178.411, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+3, 53488, 967, 120, 16925, -1735.93, -1818.24, -219.328, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+4, 53488, 967, 120, 16925, -1767.14, -1831.75, -221.844, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+5, 53488, 967, 120, 16925, -1746.56, -1849.31, -221.717, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+6, 53488, 967, 120, 16925, -1835.74, -3045.15, -179.079, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+7, 53488, 967, 120, 16925, -1717.78, -1849.03, -222.001, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+8, 53488, 967, 120, 16925, -12098.6, 12160.6, -2.65092, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+9, 53488, 967, 120, 16925, -12046.9, 12234.8, -6.0689, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+10, 53488, 967, 120, 16925, -11958, 12265, 1.38396, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+11, 53488, 967, 120, 16925, -12031.4, 12221.1, -6.0689, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+12, 53488, 967, 120, 16925, -11960.3, 12283.8, 1.38396, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+13, 53488, 967, 120, 16925, -11950.2, 12250.5, 1.38396, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+14, 53488, 967, 120, 16925, -12079.9, 12150.8, -2.65092, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+15, 53488, 967, 120, 16925, -12119.1, 12074.4, 2.39029, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+16, 53488, 967, 120, 16925, -12140.5, 12082.7, 2.39029, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+17, 53488, 967, 120, 16925, -12020.9, 12210.8, -6.0689, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+18, 53488, 967, 120, 16925, -12116.9, 12170.9, -2.65091, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+19, 53488, 967, 120, 16925, -12100.4, 12072.4, 2.39029, 0, 7200, 0, 12600, 0, 0), -- Summon Enabler Stalker
(@CGUID+20, 55308, 967, 120, 0, -1769.33, -1916.87, -226.271, 1.29154, 604800, 0, 68198240, 0, 0), -- Warlord Zon'ozz
(@CGUID+21, 55312, 967, 248, 0, -1765.66, -3034.35, -182.376, 3.52556, 604800, 0, 47240600, 0, 0), -- Yor'sahj the Unsleeping
(@CGUID+22, 55416, 967, 120, 0, -1792.2, -1988.63, -221.373, 1.41372, 7200, 0, 232470, 0, 0), -- Eye of Go'rath
(@CGUID+23, 55416, 967, 120, 0, -1839.37, -1895.09, -221.381, 5.98648, 7200, 0, 232470, 0, 0), -- Eye of Go'rath
(@CGUID+24, 55544, 967, 120, 11686, -1768.49, -1919.78, -203.449, 4.90438, 7200, 0, 54243, 0, 0), -- Maw of Shu'ma
(@CGUID+25, 56099, 967, 120, 0, -11957.3, 12338.3, 38.9364, 5.06145, 7200, 0, 85892000, 0, 0), -- Alexstrasza
(@CGUID+26, 56100, 967, 120, 0, -12157.4, 12212.5, 36.0152, 5.75959, 7200, 0, 85892000, 0, 0), -- Ysera
(@CGUID+27, 56101, 967, 120, 0, -12224.8, 12128.5, 68.96, 5.84685, 7200, 0, 85892000, 0, 0), -- Kalecgos
(@CGUID+28, 56102, 967, 120, 0, -12093.8, 12312, 43.228, 5.42797, 7200, 0, 85892000, 4735000, 0), -- Nozdormu
(@CGUID+29, 56103, 967, 120, 0, -12074.3, 12159.5, -2.65091, 2.84489, 7200, 0, 858920, 94700, 0), -- Thrall
(@CGUID+30, 56307, 967, 120, 27823, -12111.4, 12169.9, -2.65092, 5.68977, 7200, 0, 82994, 0, 0), -- Platform
(@CGUID+31, 56307, 967, 120, 27823, -11960.5, 12288.5, 1.38396, 4.92183, 7200, 0, 82994, 0, 0), -- Platform
(@CGUID+32, 56307, 967, 120, 27823, -12139.4, 12080.6, 2.39029, 5.79449, 7200, 0, 82994, 0, 0), -- Platform
(@CGUID+33, 56307, 967, 120, 27823, -12040.3, 12232.5, -6.0689, 5.51524, 7200, 0, 82994, 0, 0), -- Platform
(@CGUID+34, 56332, 967, 120, 27823, -12094.9, 12158.7, -2.7342, 5.68977, 7200, 0, 82994, 0, 0), -- Time Zone Target
(@CGUID+35, 56332, 967, 120, 27823, -12025.9, 12218.6, -6.08199, 5.51524, 7200, 0, 82994, 0, 0), -- Time Zone Target
(@CGUID+36, 56332, 967, 120, 27823, -12106.2, 12164.1, -2.66644, 0, 7200, 0, 82994, 0, 0), -- Time Zone Target
(@CGUID+37, 56332, 967, 120, 27823, -12106.2, 12162.1, -2.66644, 0, 7200, 0, 82994, 0, 0), -- Time Zone Target
(@CGUID+38, 56359, 967, 120, 27823, -12118.7, 12171.1, -2.6833, 2.16421, 7200, 0, 82994, 0, 0), -- Hemorrhage Target
(@CGUID+39, 56359, 967, 120, 27823, -12033.9, 12231.4, -6.06753, 2.16421, 7200, 0, 82994, 0, 0), -- Hemorrhage Target
(@CGUID+40, 56359, 967, 120, 27823, -11960, 12296.2, 1.30971, 2.16421, 7200, 0, 82994, 0, 0), -- Hemorrhage Target
(@CGUID+41, 56359, 967, 120, 27823, -12148.6, 12075.3, 2.35931, 2.16421, 7200, 0, 82994, 0, 0), -- Hemorrhage Target
(@CGUID+42, 56519, 967, 120, 27823, -12139.7, 12166, -6.67281, 6.0912, 7200, 0, 82994, 0, 0), -- Tail Tentacle Target
(@CGUID+43, 56519, 967, 120, 27823, -12107.4, 12201.9, -5.40731, 5.16617, 7200, 0, 82994, 0, 0), -- Tail Tentacle Target
(@CGUID+44, 56519, 967, 120, 27823, -12082.4, 12227.6, -7.63099, 0.331613, 7200, 0, 82994, 0, 0), -- Tail Tentacle Target
(@CGUID+45, 56519, 967, 120, 27823, -12028.8, 12265.6, -6.3548, 4.13643, 7200, 0, 82994, 0, 0), -- Tail Tentacle Target
(@CGUID+46, 56519, 967, 120, 27823, -11993.3, 12286.3, -2.66448, 5.91667, 7200, 0, 82994, 0, 0), -- Tail Tentacle Target
(@CGUID+47, 56519, 967, 120, 27823, -11929.2, 12297.8, -2.25274, 4.38078, 7200, 0, 82994, 0, 0), -- Tail Tentacle Target
(@CGUID+48, 56519, 967, 120, 27823, -12160.9, 12057, 2.39029, 0.733038, 7200, 0, 82994, 0, 0), -- Tail Tentacle Target
(@CGUID+49, 56581, 967, 120, 27823, -12082.1, 12164.8, -1.7342, 2.42764, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+50, 56581, 967, 120, 27823, -12075.7, 12162.3, -1.7342, 4.07698, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+51, 56581, 967, 120, 27823, -12100.6, 12168.1, -1.6833, 1.60135, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+52, 56581, 967, 120, 27823, -12076, 12162.5, -1.7342, 0.0950134, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+53, 56581, 967, 120, 27823, -12095.2, 12167.7, -1.62278, 1.98069, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+54, 56581, 967, 120, 27823, -12048.8, 12212.5, -4.94253, 1.04142, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+55, 56581, 967, 120, 27823, -12045.9, 12251.5, -5.03902, 0.635412, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+56, 56581, 967, 120, 27823, -12047.8, 12211, -4.94253, 0.982517, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+57, 56581, 967, 120, 27823, -11945.9, 12254, 2.40669, 5.32136, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+58, 56581, 967, 120, 27823, -11967, 12257.2, 2.3323, 2.30538, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+59, 56581, 967, 120, 27823, -11947.4, 12263.4, 2.40669, 2.67678, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+60, 56581, 967, 120, 27823, -11966.9, 12257.7, 2.3323, 1.36737, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+61, 56581, 967, 120, 27823, -11966.4, 12256.8, 2.40669, 6.18579, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+62, 56581, 967, 120, 27823, -12154.4, 12068.7, 3.35931, 5.01529, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+63, 56581, 967, 120, 27823, -12155.5, 12075, 3.35931, 4.38697, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+64, 56581, 967, 120, 27823, -12144.5, 12063, 3.33359, 3.34734, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+65, 56581, 967, 120, 27823, -12148.9, 12068.8, 3.35931, 3.89864, 7200, 0, 82994, 0, 0), -- Crush Target
(@CGUID+66, 56642, 967, 120, 27823, -12158.2, 12049, -26.8812, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+67, 56642, 967, 120, 27823, -11691.9, 12003.7, 12.1688, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+68, 56642, 967, 120, 27823, -12038, 12099.3, -32.4914, 0.139626, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+69, 56642, 967, 120, 27823, -11902.5, 12187.9, -36.5867, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+70, 56642, 967, 120, 27823, -11964.7, 12212.8, -26.1026, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+71, 56642, 967, 120, 27823, -12374.2, 12266.4, 9.70486, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+72, 56642, 967, 120, 27823, -12120.6, 12133.4, -19.5708, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+73, 56642, 967, 120, 27823, -12245.5, 12321.8, 1.5968, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+74, 56642, 967, 120, 27823, -11903.4, 12283.8, 49.897, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+75, 56642, 967, 120, 27823, -12032.6, 12175.5, -5.71428, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+76, 56642, 967, 120, 27823, -12211, 12033.6, 73.0329, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+77, 56642, 967, 120, 27823, -12070.2, 12020.4, -53.1772, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+78, 56642, 967, 120, 27823, -12313.4, 12207.6, -10.4946, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+79, 56642, 967, 120, 27823, -12167.9, 12415.4, 25.0736, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+80, 56642, 967, 120, 27823, -12067.8, 12040.9, -29.8254, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+81, 56642, 967, 120, 27823, -11923.4, 12298.3, 1.38396, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+82, 56642, 967, 120, 27823, -11969.6, 12428.7, -9.83081, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+83, 56642, 967, 120, 27823, -12079, 12206.2, -20.6085, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+84, 56642, 967, 120, 27823, -12311.1, 12354.2, 38.1453, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+85, 56642, 967, 120, 27823, -12020.5, 12299.7, -27.8903, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+86, 56642, 967, 120, 27823, -12222, 12108.5, 9.21142, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+87, 56642, 967, 120, 27823, -12071.4, 12491.1, -10.6945, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+88, 56642, 967, 120, 27823, -12166.1, 12385.2, 2.22749, 0, 7200, 0, 82994, 0, 0), -- Cataclysm Stalker
(@CGUID+89, 56694, 967, 120, 0, -12074.5, 12161.2, -0.338313, 2.84489, 7200, 0, 858920, 94700, 0), -- The Dragon Soul
(@CGUID+90, 56699, 967, 120, 27823, -11972.8, 12272.8, 1.38396, 4.01426, 7200, 0, 82994, 0, 0), -- Jump Pad
(@CGUID+91, 56699, 967, 120, 27823, -12118.2, 12084.9, 2.39029, 1.0821, 7200, 0, 82994, 0, 0), -- Jump Pad
(@CGUID+92, 56699, 967, 120, 27823, -12099.6, 12152.8, -2.65092, 1.0821, 7200, 0, 82994, 0, 0), -- Jump Pad
(@CGUID+93, 56699, 967, 120, 27823, -12047.9, 12213.9, -5.94278, 4.7822, 7200, 0, 82994, 0, 0), -- Jump Pad
(@CGUID+94, 56699, 967, 120, 27823, -12087.5, 12165.7, -2.65091, 1.0821, 7200, 0, 82994, 0, 0), -- Jump Pad
(@CGUID+95, 56699, 967, 120, 27823, -12023, 12228.5, -6.0689, 1.0821, 7200, 0, 82994, 0, 0), -- Jump Pad
(@CGUID+96, 56844, 967, 120, 0, -11857, 11795.6, -73.9549, 2.23402, 7200, 0, 13399151, 0, 0), -- Tail Tentacle
(@CGUID+97, 57328, 967, 120, 24719, -1733.02, -1810.59, -213.36, 4.53786, 7200, 0, 154980, 0, 0), -- Travel to Wyrmrest Temple
(@CGUID+98, 57328, 967, 120, 24719, -1878.42, -3081.37, -169.203, 0.453786, 7200, 0, 154980, 0, 0), -- Travel to Wyrmrest Temple
(@CGUID+99, 57333, 967, 120, 0, -1715.36, -3028.82, -180.455, 4.63308, 7200, 0, 2987784, 0, 0), -- Acidic Globule
(@CGUID+100, 57333, 967, 120, 0, -1734.88, -2981.18, -180.499, 2.68747, 7200, 0, 2987784, 0, 0), -- Acidic Globule
(@CGUID+101, 57378, 967, 120, 24719, -12132.6, 12172.9, 0.317583, 5.77704, 7200, 0, 154980, 0, 0), -- Travel to the deck of The Skyfire
(@CGUID+102, 57382, 967, 120, 0, -1790.43, -2984.12, -180.428, 3.30176, 7200, 0, 2987784, 0, 0), -- Dark Globule
(@CGUID+103, 57382, 967, 120, 0, -1825, -3041.13, -180.434, 1.71733, 7200, 0, 2987784, 0, 0), -- Dark Globule
(@CGUID+104, 57382, 967, 120, 0, -1739.72, -3066.96, -180.677, 0.615758, 7200, 0, 2987784, 0, 0), -- Dark Globule
(@CGUID+105, 57384, 967, 120, 0, -1820.23, -3034.65, -180.516, 4.85717, 7200, 0, 2987784, 0, 0), -- Cobalt Globule
(@CGUID+106, 57384, 967, 120, 0, -1808.86, -3052.07, -180.106, 2.03453, 7200, 0, 2987784, 0, 0), -- Cobalt Globule
(@CGUID+107, 57384, 967, 120, 0, -1739.81, -2991.36, -180.24, 2.68724, 7200, 0, 2987784, 0, 0), -- Cobalt Globule
(@CGUID+108, 57386, 967, 120, 0, -1794.12, -2973.5, -180.633, 3.32807, 7200, 0, 2987784, 0, 0), -- Crimson Globule
(@CGUID+109, 57386, 967, 120, 0, -1739.22, -3073.53, -180.301, 3.6505, 7200, 0, 2987784, 0, 0), -- Crimson Globule
(@CGUID+110, 57386, 967, 120, 0, -1721.48, -3034.16, -180.623, 1.36665, 7200, 0, 2987784, 0, 0), -- Crimson Globule
(@CGUID+111, 57387, 967, 120, 0, -1831.42, -3036.36, -179.691, 4.85901, 7200, 0, 2987784, 0, 0), -- Glowing Globule
(@CGUID+112, 57387, 967, 120, 0, -1733.19, -3076.2, -180.359, 0.615751, 7200, 0, 2987784, 0, 0), -- Glowing Globule
(@CGUID+113, 57387, 967, 120, 0, -1811.96, -3058.61, -180.131, 5.16686, 7200, 0, 2987784, 0, 0), -- Glowing Globule
(@CGUID+114, 57387, 967, 120, 0, -1710.3, -3035.55, -180.448, 1.36718, 7200, 0, 2987784, 0, 0), -- Glowing Globule
(@CGUID+115, 57388, 967, 120, 0, -1797.56, -2980.41, -180.554, 3.53696, 7200, 0, 2987784, 0, 0), -- Shadowed Globule
(@CGUID+116, 57388, 967, 120, 0, -1818.89, -3057.31, -180.393, 2.03842, 7200, 0, 2987784, 0, 0), -- Shadowed Globule
(@CGUID+117, 57388, 967, 120, 0, -1742.44, -2983.8, -180.278, 5.84298, 7200, 0, 2987784, 0, 0), -- Shadowed Globule
(@CGUID+118, 57686, 967, 120, 0, -11852.1, 12036.4, -49.9821, 2.16421, 7200, 0, 240497600, 0, 0), -- Deathwing Arm R
(@CGUID+119, 57694, 967, 120, 0, -11967.1, 11958.8, -49.9822, 2.16421, 7200, 0, 240497600, 0, 0), -- Deathwing Arm L
(@CGUID+120, 57695, 967, 120, 0, -11842.2, 11974.8, -60.3748, 2.16421, 7200, 0, 240497600, 0, 0), -- Deathwing Wing R
(@CGUID+121, 57696, 967, 120, 0, -11913.8, 11926.5, -60.3749, 2.16421, 7200, 0, 240497600, 0, 0), -- Deathwing Wing L
(@CGUID+122, 57788, 967, 120, 27823, -12075.2, 12133.7, -2.65092, 0, 7200, 0, 82994, 0, 0), -- Congealing Blood Target
(@CGUID+123, 57788, 967, 120, 27823, -12099.1, 12142.7, -2.65092, 0, 7200, 0, 82994, 0, 0), -- Congealing Blood Target
(@CGUID+124, 57788, 967, 120, 27823, -12083.2, 12173.7, -4.71937, 0, 7200, 0, 82994, 0, 0), -- Congealing Blood Target
(@CGUID+125, 57788, 967, 120, 27823, -12117.8, 12155.3, -2.65092, 0, 7200, 0, 82994, 0, 0), -- Congealing Blood Target
(@CGUID+126, 57788, 967, 120, 27823, -12128.5, 12171.4, -2.65091, 0, 7200, 0, 82994, 0, 0), -- Congealing Blood Target
(@CGUID+127, 57836, 967, 120, 11686, -1694.3, -1901.15, -223.37, 4.77323, 7200, 0, 60124, 0, 0), -- Tentacle Toss Stalker
(@CGUID+128, 57836, 967, 120, 11686, -1690.8, -1908.38, -222.79, 4.2177, 7200, 0, 60124, 0, 0), -- Tentacle Toss Stalker
(@CGUID+129, 57836, 967, 120, 11686, -1691.21, -1919.33, -223.258, 5.15296, 7200, 0, 60124, 0, 0), -- Tentacle Toss Stalker
(@CGUID+130, 57836, 967, 120, 11686, -1760.91, -1985.11, -224.106, 3.25467, 7200, 0, 60124, 0, 0), -- Tentacle Toss Stalker
(@CGUID+131, 57836, 967, 120, 11686, -1762.57, -1984.83, -224.128, 2.84823, 7200, 0, 60124, 0, 0), -- Tentacle Toss Stalker
(@CGUID+132, 57836, 967, 120, 11686, -1842.29, -1951.83, -221.061, 1.03171, 7200, 0, 60124, 0, 0), -- Tentacle Toss Stalker
(@CGUID+133, 57836, 967, 120, 11686, -1849.27, -1876.22, -220.777, 5.57935, 7200, 0, 60124, 0, 0), -- Tentacle Toss Stalker
(@CGUID+134, 57875, 967, 120, 0, -1696.95, -1941.09, -221.292, 1.90241, 7200, 0, 2402190, 0, 0), -- Eye of Go'rath
(@CGUID+135, 57877, 967, 120, 0, -1810.03, -1987.75, -222.273, 0.767945, 7200, 0, 2014740, 0, 0), -- Flail of Go'rath
(@CGUID+136, 57877, 967, 120, 0, -1785.86, -1977.56, -223.089, 0.767945, 7200, 0, 2014740, 0, 0), -- Flail of Go'rath
(@CGUID+137, 57877, 967, 120, 0, -1785.09, -2010.68, -220.38, 0.767945, 7200, 0, 2014740, 0, 0), -- Flail of Go'rath
(@CGUID+138, 57877, 967, 120, 0, -1859.52, -1889.74, -219.881, 0.767945, 7200, 0, 2014740, 0, 0), -- Flail of Go'rath
(@CGUID+139, 57877, 967, 120, 0, -1842.49, -1881.98, -222.078, 0.767945, 7200, 0, 2014740, 0, 0), -- Flail of Go'rath
(@CGUID+140, 57877, 967, 120, 0, -1836.64, -1911.88, -224.235, 0.767945, 7200, 0, 2014740, 0, 0), -- Flail of Go'rath
(@CGUID+141, 57877, 967, 120, 0, -1702.41, -1959.18, -222.931, 1.90241, 7200, 0, 2014740, 0, 0), -- Flail of Go'rath
(@CGUID+142, 57877, 967, 120, 0, -1707.44, -1931.7, -223.415, 1.90241, 7200, 0, 2014740, 0, 0), -- Flail of Go'rath
(@CGUID+143, 57877, 967, 120, 0, -1675.77, -1936.17, -220.48, 1.90241, 7200, 0, 2014740, 0, 0), -- Flail of Go'rath
(@CGUID+144, 57882, 967, 120, 24719, -12128.2, 12181.2, 0.317583, 5.58505, 7200, 0, 154980, 0, 0), -- Travel to Wyrmrest Base
(@CGUID+145, 57890, 967, 120, 0, -1804.33, -2009.03, -219.785, 0.767945, 7200, 0, 3874500, 0, 0), -- Claw of Go'rath
(@CGUID+146, 57890, 967, 120, 0, -1855.32, -1911.4, -221.435, 1.51844, 7200, 0, 3874500, 0, 0), -- Claw of Go'rath
(@CGUID+147, 57890, 967, 120, 0, -1682.55, -1959.72, -220.006, 1.90241, 7200, 0, 3874500, 0, 0); -- Claw of Go'rath

DELETE FROM `gameobject` WHERE `guid` BETWEEN @OGUID+0 AND @OGUID+15 AND `map` = 967;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID+0, 209623, 967, 120, -13855, -13639.7, 267.866, 1.58825, 0, 0, 0.71325, 0.70091, 7200, 255, 1), -- Deathwing Back Plate 1 (DWR_PLATE_02)
(@OGUID+1, 209631, 967, 120, -13855, -13619.1, 269.869, 1.58825, 0, 0, 0.71325, 0.70091, 7200, 255, 1), -- Deathwing Back Plate 2 (DWR_PLATE_03)
(@OGUID+2, 209632, 967, 120, -13855.4, -13597.8, 272.356, 1.58825, 0, 0, 0.71325, 0.70091, 7200, 255, 1), -- Deathwing Back Plate 3 (DWR_PLATE_04)
(@OGUID+3, 209894, 967, 8, -12075.2, 12168.2, -2.56926, 3.57793, 0, 0, -0.976295, 0.216442, -604800, 100, 1), -- Greater Cache of the Aspects
(@OGUID+4, 209895, 967, 16, -12075.2, 12168.2, -2.56926, 3.57793, 0, 0, -0.976295, 0.216442, -604800, 100, 1), -- Greater Cache of the Aspects
(@OGUID+5, 209896, 967, 32, -12075.2, 12168.2, -2.56926, 3.57793, 0, 0, -0.976295, 0.216442, -604800, 100, 1), -- Greater Cache of the Aspects
(@OGUID+6, 209897, 967, 64, -12075.2, 12168.2, -2.56926, 3.57793, 0, 0, -0.976295, 0.216442, -604800, 100, 1), -- Greater Cache of the Aspects
(@OGUID+7, 210079, 967, 120, -12100.5, 12173.6, -2.73425, 5.09636, 0, 0, -0.559193, 0.829038, -604800, 100, 1), -- Elementium Fragment
(@OGUID+8, 210147, 967, 120, -11890.7, 12286.2, -7.09796, 5.75086, 0, 0, -0.263031, 0.964787, 7200, 255, 1), -- Dragon Soul - Deathwing - Lightning Object 4
(@OGUID+9, 210148, 967, 120, -11998.9, 11736.7, -36.0088, 6.06502, 0, 0, -0.108867, 0.994056, 7200, 255, 1), -- Dragon Soul - Deathwing - Lightning Object 3
(@OGUID+10, 210150, 967, 120, -11717.3, 11946.8, -103.36, 2.68781, 0, 0, 0.97437, 0.224951, 7200, 255, 1), -- Dragon Soul - Deathwing - Lightning Object 2
(@OGUID+11, 210151, 967, 120, -12078.6, 12023.1, -25.9596, 5.58505, 0, 0, -0.34202, 0.939693, 7200, 255, 1), -- Dragon Soul - Deathwing - Lightning Object 1
(@OGUID+12, 210217, 967, 8, -12100.5, 12173.6, -2.73425, 5.09636, 0, 0, -0.559193, 0.829038, -604800, 100, 1), -- Elementium Fragment
(@OGUID+13, 210218, 967, 16, -12100.5, 12173.6, -2.73425, 5.09636, 0, 0, -0.559193, 0.829038, -604800, 100, 1), -- Elementium Fragment
(@OGUID+14, 210219, 967, 32, -12100.5, 12173.6, -2.73425, 5.09636, 0, 0, -0.559193, 0.829038, -604800, 100, 1), -- Elementium Fragment
(@OGUID+15, 210220, 967, 64, -12100.5, 12173.6, -2.73425, 5.09636, 0, 0, -0.559193, 0.829038, -604800, 100, 1); -- Elementium Fragment

DELETE FROM `creature_addon` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+147;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`) VALUES
(@CGUID+20, 0, 0, 0, 1, 0, '109247'), -- Warlord Zon'ozz
(@CGUID+21, 0, 0, 0, 1, 0, '109247'), -- Yor'sahj the Unsleeping
(@CGUID+22, 0, 0, 0, 1, 0, '109247 103932'), -- Eye of Go'rath
(@CGUID+23, 0, 0, 0, 1, 0, '109247 103932'), -- Eye of Go'rath
(@CGUID+24, 0, 0, 0, 1, 0, '109247'), -- Maw of Shu'ma
(@CGUID+25, 0, 0, 50331648, 1, 0, '105825'), -- Alexstrasza
(@CGUID+26, 0, 0, 50331648, 1, 0, '106456 106463'), -- Ysera
(@CGUID+27, 0, 0, 50331648, 1, 0, '106026 106039'), -- Kalecgos
(@CGUID+28, 0, 0, 50331648, 1, 0, '105823'), -- Nozdormu
(@CGUID+89, 0, 0, 50331648, 1, 0, ''), -- The Dragon Soul
(@CGUID+96, 0, 0, 50331648, 1, 0, '109247 110470'), -- Tail Tentacle
(@CGUID+97, 0, 0, 0, 1, 0, '108203'), -- Travel to Wyrmrest Temple
(@CGUID+98, 0, 0, 0, 1, 0, '108203'), -- Travel to Wyrmrest Temple
(@CGUID+99, 0, 0, 0, 1, 0, '109247 110743'), -- Acidic Globule
(@CGUID+100, 0, 0, 0, 1, 0, '109247 110743'), -- Acidic Globule
(@CGUID+101, 0, 0, 0, 1, 0, '108203'), -- Travel to the deck of The Skyfire
(@CGUID+118, 0, 0, 0, 1, 0, '109247'), -- Deathwing Arm R
(@CGUID+119, 0, 0, 0, 1, 0, '109247'), -- Deathwing Arm L
(@CGUID+120, 0, 0, 0, 1, 0, '109247'), -- Deathwing Wing R
(@CGUID+121, 0, 0, 0, 1, 0, '109247'), -- Deathwing Wing L
(@CGUID+134, 0, 0, 0, 1, 0, '109247 103932'), -- Eye of Go'rath
(@CGUID+144, 0, 0, 0, 1, 0, '108203'); -- Travel to Wyrmrest Base
-- Summon Enabler Stalker
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 99201' FROM `creature` WHERE `guid` BETWEEN @CGUID+0 AND @CGUID+19;
-- Tail Tentacle Target
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 50331648, 1, 0, '' FROM `creature` WHERE `guid` BETWEEN @CGUID+42 AND @CGUID+48;
-- Crush Target
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 50331648, 1, 0, '' FROM `creature` WHERE `guid` BETWEEN @CGUID+49 AND @CGUID+65;
-- Cataclysm Stalker
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 50331648, 1, 0, '' FROM `creature` WHERE `guid` BETWEEN @CGUID+66 AND @CGUID+88;
-- Jump Pad
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 50331648, 1, 0, '' FROM `creature` WHERE `guid` BETWEEN @CGUID+90 AND @CGUID+95;
-- Dark Globule
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 110746' FROM `creature` WHERE `guid` BETWEEN @CGUID+102 AND @CGUID+104;
-- Cobalt Globule
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 108268 110747' FROM `creature` WHERE `guid` BETWEEN @CGUID+105 AND @CGUID+107;
-- Crimson Globule
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 110750' FROM `creature` WHERE `guid` BETWEEN @CGUID+108 AND @CGUID+110;
-- Glowing Globule
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 110753' FROM `creature` WHERE `guid` BETWEEN @CGUID+111 AND @CGUID+114;
-- Shadowed Globule
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 105850 110748' FROM `creature` WHERE `guid` BETWEEN @CGUID+115 AND @CGUID+117;
-- Tentacle Toss Stalker
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247' FROM `creature` WHERE `guid` BETWEEN @CGUID+127 AND @CGUID+133;
-- Flail of Go'rath
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 109352' FROM `creature` WHERE `guid` BETWEEN @CGUID+135 AND @CGUID+143;
-- Claw of Go'rath
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `auras`)
SELECT `guid`, 0, 0, 0, 1, 0, '109247 109365' FROM `creature` WHERE `guid` BETWEEN @CGUID+145 AND @CGUID+147;
