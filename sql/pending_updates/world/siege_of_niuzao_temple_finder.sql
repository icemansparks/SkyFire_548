-- Siege of Niuzao Temple (map 1011): the four bosses count as dungeon encounters, and Wing Leader Ner'onok, the last one, finishes the finder dungeon.
-- Encounter ids are DungeonEncounter.dbc, 630 is LfgDungeons.dbc. The finder accepts 630 for a heroic group too.
DELETE FROM `instance_encounters` WHERE `entry` IN (1447,1464,1465,1502);
INSERT INTO `instance_encounters` (`entry`,`creditType`,`creditEntry`,`lastEncounterDungeon`,`comment`) VALUES
(1465,0,61567,0,'Vizier Jin\'bak'),
(1502,0,61634,0,'Commander Vo\'jak'),
(1447,0,61485,0,'General Pa\'valak'),
(1464,0,62205,630,'Wing Leader Ner\'onok');
