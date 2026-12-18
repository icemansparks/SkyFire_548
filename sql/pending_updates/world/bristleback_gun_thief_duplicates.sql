-- Bristleback Gun Thief (36708) and Bristleback Invaders (2952), Mulgore: drop the second copies
-- standing 1 to 5 yd from another spawn of the same creature. SFDB holds 65 Gun Thieves
-- (two overlapping blocks, 1567xx and 1573xx, also in Cata 4.3.4 TDB 434.22011); 5.4.8 holds 46.
-- Source: alexkulya/pandaria_5.4.8 world DB release 2026_08_16. Of each pair that snaps to the
-- same 5.4.8 spawn, the copy farther from it goes: 24 Gun Thieves (41 remain) and one Invader
-- (157285, 1.4 yd from 156941). Pair 156729/157374 maps to two 5.4.8 spawns and stays.
-- No creature_addon, formation, linked respawn, pool, event or per-guid SAI rows reference them.

DELETE FROM `creature` WHERE `id` = 36708 AND `guid` IN (156758, 156768, 156774, 156776, 156779, 156780, 156782, 156790, 156795, 156796, 156802, 157305, 157306, 157312, 157328, 157336, 157338, 157342, 157365, 157373, 157379, 157385, 157386, 157387);
DELETE FROM `creature` WHERE `id` = 2952 AND `guid` = 157285;
