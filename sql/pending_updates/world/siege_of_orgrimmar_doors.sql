-- Siege of Orgrimmar: the doors the instance script opens cannot be opened by a player before the boss is dead.
-- They had no faction and no flags, so the core opened them for any click.
-- 48: never despawns, not selectable. The core refuses a use only for a gameobject that is not selectable.
-- 1375: a faction no player can interact with, from another 5.4.8 project (alexkulya, gameobject_template_addon).
UPDATE `gameobject_template` SET `flags` = 48
WHERE `entry` IN (221245, 221446, 221447, 221602, 221611, 221620, 221663, 221785, 221793, 221794, 221795, 221796,
    221797, 221798, 221799, 221800, 221801, 221912, 223058, 223222, 223231, 223235, 223739);
UPDATE `gameobject_template` SET `faction` = 1375
WHERE `entry` IN (221245, 221446, 221447, 221611, 221620, 223058, 223222);
