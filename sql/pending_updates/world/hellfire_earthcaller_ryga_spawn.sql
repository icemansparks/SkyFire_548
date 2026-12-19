-- Earthcaller Ryga (17123), Hellfire Peninsula: the ancestral wolf of A Spirit Guide (9410) ends its path at
-- (519.1, 3886.7) and only greets Ryga when he is within 15 yards. This spawn, from the 4.3.4 data, stands
-- 15.3 yards away, so the wolf never notices him. The 5.4.8 source spawns him at the path's end.
UPDATE `creature` SET `position_x` = 517.928, `position_y` = 3883.64, `position_z` = 190.685, `orientation` = 0.111718
    WHERE `guid` = 59522 AND `id` = 17123;
