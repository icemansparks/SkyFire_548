-- The yearly holidays ended on 2020-12-31 in `game_event`, so none of them starts any more.
-- Times are the server's local time. 10:00 starts follow the 5.4.8 Holidays.dbc dates from 2013 on.
-- Moving holidays are dated for 2027 and end after that run: Noblegarden Easter Monday; Children's Week
-- last Monday of April; Lunar Festival Monday of the week before Chinese New Year's week; Love is in the
-- Air a Monday near 14 February, off the Lunar Festival; Harvest Festival 6 days before the Mid-Autumn
-- Festival. Fixed-date holidays repeat every 365 days and end in 2037.

UPDATE `game_event` SET `start_time` = '2027-01-25 10:00:00', `occurence` = 525600, `length` = 20160, `end_time` = '2027-02-08 10:00:00' WHERE `eventEntry` = 7 AND `holiday` = 327; -- Lunar Festival: 25 Jan 2027
UPDATE `game_event` SET `start_time` = '2027-02-08 10:00:00', `occurence` = 525600, `length` = 20160, `end_time` = '2027-02-22 10:00:00' WHERE `eventEntry` = 8 AND `holiday` = 423; -- Love is in the Air: 08 Feb 2027
UPDATE `game_event` SET `start_time` = '2027-03-29 10:00:00', `occurence` = 525600, `length` = 10080, `end_time` = '2027-04-05 10:00:00' WHERE `eventEntry` = 9 AND `holiday` = 181; -- Noblegarden: 29 Mar 2027
UPDATE `game_event` SET `start_time` = '2027-04-26 10:00:00', `occurence` = 525600, `length` = 10080, `end_time` = '2027-05-03 10:00:00' WHERE `eventEntry` = 10 AND `holiday` = 201; -- Children's Week: 26 Apr 2027
UPDATE `game_event` SET `start_time` = '2027-09-09 10:00:00', `occurence` = 525600, `length` = 10080, `end_time` = '2027-09-16 10:00:00' WHERE `eventEntry` = 11 AND `holiday` = 321; -- Harvest Festival: 09 Sep 2027
UPDATE `game_event` SET `start_time` = '2027-06-21 10:00:00', `occurence` = 525600, `length` = 20160, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 1 AND `holiday` = 341; -- Midsummer Fire Festival: 21 Jun 2027
UPDATE `game_event` SET `start_time` = '2027-09-20 10:00:00', `occurence` = 525600, `length` = 23040, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 24 AND `holiday` = 372; -- Brewfest: 20 Sep 2027
UPDATE `game_event` SET `start_time` = '2027-11-01 10:00:00', `occurence` = 525600, `length` = 2880, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 51 AND `holiday` = 409; -- Day of the Dead: 01 Nov 2027
UPDATE `game_event` SET `start_time` = '2028-01-01 00:00:00', `occurence` = 525600, `length` = 120, `end_time` = '2037-12-31 23:59:59' WHERE `eventEntry` = 6 AND `holiday` = 0; -- New Year's Eve: 01 Jan 2028
