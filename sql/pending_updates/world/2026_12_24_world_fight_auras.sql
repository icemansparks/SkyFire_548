-- Six kinds of creatures in the Wrath and Cataclysm dungeons have the auras they stand with in the sources, on their normal template.
-- Four had an aura of a moment of the fight, so they had it from the spawn on: the Stormforged Lieutenant 52097 (Bjarngrim's
-- charge: 30% more damage), the Void Lord 77470 and 77591 (Void Infusion, which starts with his fight: he grew
-- every 5 seconds), Corborus 81237 (his charge) and Lord Godfrey 93597 (the pistols of his Pistol Barrage).
UPDATE `creature_template_addon` SET `auras` = NULL WHERE `entry` IN (29240, 43438, 46964);
UPDATE `creature_template_addon` SET `auras` = '77458' WHERE `entry` = 41364; -- Darkness State
-- Two Stormforged Tacticians and a Stormforged Mender near Bjarngrim have 52097 on their spawn row; the other 14 spawns do not.
UPDATE `creature_addon` SET `auras` = NULL WHERE `guid` IN (126917, 126919, 126940) AND `auras` = '52097';
-- The two Titanium statues keep their pose (16245) and get the proc aura AzerothCore has for them.
UPDATE `creature_template_addon` SET `auras` = '16245 52898' WHERE `entry` = 28961; -- Titanium Siegebreaker: Spell Damping
UPDATE `creature_template_addon` SET `auras` = '16245 52881' WHERE `entry` = 28965; -- Titanium Thunderer: Counterattack
-- Sources: the alexkulya/pandaria_5.4.8 world DB, release 2026_08_16, and its Halls of Lightning script; the AzerothCore world DB.
