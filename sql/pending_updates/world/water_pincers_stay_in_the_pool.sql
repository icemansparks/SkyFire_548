-- Water Pincers live in water about 0.4 yards deep and can walk, so a wander circle that reaches the bank
-- leads them out of the pool. Shrink the circles of the spawns near the bank until they hold only water.
UPDATE `creature` SET `spawndist` = 5 WHERE `guid` IN (225222, 225223, 225224, 225226, 225229, 225247, 225269) AND `id` = 60411;
UPDATE `creature` SET `spawndist` = 4 WHERE `guid` = 225225 AND `id` = 60411;
UPDATE `creature` SET `spawndist` = 2 WHERE `guid` = 225248 AND `id` = 60411;
