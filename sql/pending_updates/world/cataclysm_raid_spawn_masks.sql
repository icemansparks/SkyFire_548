-- Firelands, Throne of the Four Winds and Baradin Hold spawn for every raid size and mode, not for 10-man
-- normal only.
-- spawnMask bits are 1 << DifficultyID: 8 and 16 are 10 and 25-man, 32 and 64 their heroic modes; 120 is all four.
-- MapDifficulty.dbc (5.4.8) has all four modes for all three maps, Baradin Hold too (rows 813, 814, 1614, 1615).
-- Values: alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, matched by entry within 5 yards: 311 of the 829
-- spawns have a row there with 120. 30 have one with mask 0, because its scripts bring them, and 488 have none.
-- Those take 120 as well, so that no mode misses a spawn that 10-man has. For 418 of them the 4.3.4 world DB
-- (TDB 434.22011) has the same spawn in all four modes. It has 27 of the Firelands trash in 10-man only, beside
-- a larger 25-man set that neither this DB nor 5.4.8 has; without them 25-man would have gaps there.
-- Rerunnable: an UPDATE only touches a spawn that still has mask 8.

UPDATE `creature` SET `spawnMask` = 120 WHERE `map` IN (720,754,757) AND `spawnMask` = 8;
UPDATE `gameobject` SET `spawnMask` = 120 WHERE `map` IN (720,754,757) AND `spawnMask` = 8;
