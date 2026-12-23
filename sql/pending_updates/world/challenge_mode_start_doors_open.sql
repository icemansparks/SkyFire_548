-- The challenge mode start doors spawn closed across the dungeon entrance, and no script starts a challenge
-- mode and opens them. Spawn them open until one does.
UPDATE `gameobject` SET `state` = 0 WHERE `id` IN (211989, 211991) AND `spawnMask` = 256;
