-- Darkmoon Treasure Chest (gameobject 209620, Darkmoon Island): spawn it only during the
-- Darkmoon Deathmatch (game event 83, 30 minutes every 3 hours) instead of the whole Faire week
-- (event 75). go_darkmoon_treasure_chest clears its loot outside event 83, and the chest is
-- opened by spell, so its gossip-hello block does not stop players: it stood in the pit all week
-- and opened empty.
-- Source: warcraft.wiki.gg "Darkmoon Treasure Chest": the chest spawns in the middle of the pit
-- every three hours, starting at midnight.
-- npc_darkmoon_deathmatch_announcer finds the event-spawned chest by entry when event 83 starts,
-- and the first looter's SetWinner stops event 83, which despawns it.

DELETE `geg` FROM `game_event_gameobject` `geg`
JOIN `gameobject` `g` ON `g`.`guid` = `geg`.`guid`
WHERE `g`.`id` = 209620 AND `g`.`map` = 974;

INSERT INTO `game_event_gameobject` (`eventEntry`, `guid`)
SELECT 83, `guid` FROM `gameobject` WHERE `id` = 209620 AND `map` = 974;
