-- 12 more SmartAI casts use cast flag 16 ("force target self": in 5.4.8 each target of a
-- SMART_ACTION_CAST casts the spell on itself). SkyFire ignores the flag, so the scripted NPC casts
-- each spell instead, and these spells act on their caster: the NPC takes the phase or the
-- see-invisibility aura, creates the quest item for itself, takes the taxi, or boards the vehicle
-- it summons (Friz Groundspin's gyrocopter, The Vortex's Whirling Vortex). Archmage Malin and
-- Lady Jaina, whose teleport spell has no target position, hop onto the player's spot.
-- The player (the invoker, also the one stored target of the Malin and Jaina scripts) now casts
-- them, as an invoker cast (action 85), triggered (flag 2), as smartai_force_target_self_casts.sql
-- does. 11 of the rows come from eastern_kingdoms_smartai.sql and kalimdor_smartai.sql; on a
-- database without those rows the matching updates change nothing.
-- Left as they are: casts on the NPC itself (the flag changes nothing), and flag-16 casts whose
-- spell lands on its explicit target, so the result is the same whoever casts: kill credits
-- 43037 and 70941, item 50737, force cast 65424, and Telestra's clone-death auras on the boss,
-- which boss_magus_telestra does not read. Action 85 ignores flag 16 in 5.4.8 too.
-- Source: alexkulya/pandaria_5.4.8 SmartScript.cpp (SMARTCAST_FORCE_TARGET_SELF, 0x10) and its
-- world DB release 2026_08_16, which holds all 12 rows with flag 16.

UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='The Vortex - On Gossip Select - Invoker Cast Vortex: Summon Whirling Vortex' WHERE `entryorguid`=34289 AND `source_type`=0 AND `id`=0 AND `action_type`=11 AND `action_param1`=65186 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Arctanus - On Accepted Quest - Invoker Cast Put Out The Fire: Summon Freezing Surger' WHERE `entryorguid`=34292 AND `source_type`=0 AND `id`=0 AND `action_type`=11 AND `action_param1`=65171 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Friz Groundspin - On Gossip Select - Invoker Cast Summon Gyrocopter' WHERE `entryorguid`=37005 AND `source_type`=0 AND `id`=0 AND `action_type`=11 AND `action_param1`=69794 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Jinky Twizzlefixxit - On Accepted Quest - Invoker Cast Phase - Quest Zone-Specific 1' WHERE `entryorguid`=40475 AND `source_type`=0 AND `id`=0 AND `action_type`=11 AND `action_param1`=68243 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Razzeric - On Accepted Quest - Invoker Cast Phase - Quest Zone-Specific 1' WHERE `entryorguid`=40487 AND `source_type`=0 AND `id`=0 AND `action_type`=11 AND `action_param1`=68243 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Krom\'gar Wagon - On Spellclick - Invoker Cast Generic Phase Shift 1' WHERE `entryorguid`=41744 AND `source_type`=0 AND `id`=0 AND `action_type`=11 AND `action_param1`=65141 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Schnottz Scout - On Gossip Select - Invoker Cast Create Scout\'s Journal' WHERE `entryorguid`=45874 AND `source_type`=0 AND `id`=0 AND `action_type`=11 AND `action_param1`=85796 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Schnottz Scout - On Gossip Select - Invoker Cast Create Broken Spectacles' WHERE `entryorguid`=45874 AND `source_type`=0 AND `id`=2 AND `action_type`=11 AND `action_param1`=85798 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Lakota Windsong - On Accepted Quest - Invoker Cast See Quest Invisibility 1' WHERE `entryorguid`=47580 AND `source_type`=0 AND `id`=0 AND `action_type`=11 AND `action_param1`=65051 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Ut-Nam - On Gossip Select - Invoker Cast \'Glassfin Village to Dawnblossom\'' WHERE `entryorguid`=56737 AND `source_type`=0 AND `id`=0 AND `action_type`=11 AND `action_param1`=113893 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Archmage Malin - On Script - Invoker Cast Teleport to Stormwind' WHERE `entryorguid`=270800 AND `source_type`=9 AND `id`=1 AND `action_type`=11 AND `action_param1`=133568 AND `action_param2`=16;
UPDATE `smart_scripts` SET `action_type`=85, `action_param2`=2, `comment`='Lady Jaina Proudmoore - On Script - Invoker Cast Teleport to Stormwind' WHERE `entryorguid`=496800 AND `source_type`=9 AND `id`=1 AND `action_type`=11 AND `action_param1`=133568 AND `action_param2`=16;
