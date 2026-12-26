-- GS-9x Multi-Bot (42598): the line npc_dun_morogh_multibot says when it cleans a Toxic Pool.
DELETE FROM `creature_text` WHERE `entry`=42598 AND `groupid`=0 AND `id`=0;
INSERT INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(42598,0,0,'Initiating cleanup ... ...',12,0,100,0,0,0,'GS-9x Multi-Bot');
