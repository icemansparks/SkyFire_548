-- Falconwing Square Inn (Eversong Woods) gives no rest: the 5.4.8 AreaTrigger.dbc has no trigger there,
-- and Cata TDB 434.22011 and the alexkulya 5.4.8 world list no tavern for it either.
-- Footprint from 3.3.5 AreaTrigger.dbc 4486 (the id is unused in 5.4.8). Cross-checked against the 5.4.8
-- spawns: Innkeeper Delaniel (guid 55372), the ground floor chairs and the hanging lights are inside,
-- the mailbox, the guards and the square in front of the door are outside.
-- Undo: DELETE FROM `areatrigger_tavern_rest_area` WHERE `id` = 4486; and restore the id comment
-- 'AreaTrigger.dbc id from areatrigger_tavern'.
ALTER TABLE `areatrigger_tavern_rest_area` MODIFY `id` int unsigned NOT NULL COMMENT 'Tavern trigger from areatrigger_tavern, or an id missing from AreaTrigger.dbc for a server-only inn';

DELETE FROM `areatrigger_tavern_rest_area` WHERE `id` = 4486;
INSERT INTO `areatrigger_tavern_rest_area` (`id`, `map`, `position_x`, `position_y`, `position_z`, `radius`, `box_x`, `box_y`, `box_z`, `box_orientation`, `name`) VALUES
(4486, 530, 9477.67, -6858.7, 17.3575, 0, 45.61, 21.47, 43.11, 5.48, 'Eversong Woods - Falconwing Square Inn');
