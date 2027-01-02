-- The Call to Arms weekends and the Kalu'ak Fishing Derby ended on 2020-12-31 in `game_event`, so none
-- of them starts any more. Source: the 5.4.8 Holidays.dbc.
-- Call to Arms: 96 h from Friday 00:00, every 77 days (96 h + 1752 h), one battleground a week starting
-- with Arathi Basin on 2007-10-12. Each row starts at a weekend from November 2026 on.
-- Derby: Saturday 14:00, pools for one hour, turn-ins for two.
-- The intervals are real time: with daylight saving the events start one hour later in summer.

UPDATE `game_event` SET `start_time` = '2026-12-18 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 20 AND `holiday` = 285; -- Arathi Basin
UPDATE `game_event` SET `start_time` = '2026-12-25 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 21 AND `holiday` = 353; -- Eye of the Storm
UPDATE `game_event` SET `start_time` = '2027-01-01 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 18 AND `holiday` = 283; -- Alterac Valley
UPDATE `game_event` SET `start_time` = '2027-01-08 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 19 AND `holiday` = 284; -- Warsong Gulch
UPDATE `game_event` SET `start_time` = '2027-01-15 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 53 AND `holiday` = 400; -- Strand of the Ancients
UPDATE `game_event` SET `start_time` = '2026-11-06 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 54 AND `holiday` = 420; -- Isle of Conquest
UPDATE `game_event` SET `start_time` = '2026-11-13 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 65 AND `holiday` = 435; -- The Battle for Gilneas
UPDATE `game_event` SET `start_time` = '2026-11-20 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 66 AND `holiday` = 436; -- Twin Peaks
UPDATE `game_event` SET `start_time` = '2026-11-27 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 70 AND `holiday` = 488; -- Silvershard Mines
UPDATE `game_event` SET `start_time` = '2026-12-04 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 71 AND `holiday` = 489; -- Temple of Kotmogu
UPDATE `game_event` SET `start_time` = '2026-12-11 00:00:00', `occurence` = 110880, `length` = 5760, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 76 AND `holiday` = 515; -- Deepwind Gorge
UPDATE `game_event` SET `start_time` = '2027-01-02 14:00:00', `occurence` = 10080, `length` = 120, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 63 AND `holiday` = 424; -- Derby turn-ins
UPDATE `game_event` SET `start_time` = '2027-01-02 14:00:00', `occurence` = 10080, `length` = 60, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 64; -- Derby pools
