-- Lines of the Wandering Isle's Huo turn-in, Jojo Ironbrow, Dafeng and Fe-Feng scenes, read by
-- the scripts in Pandaria/WanderingIsle.
-- The English text is what the scripts had hardcoded.
DELETE FROM `creature_text` WHERE (`entry`=54786 AND `groupid` BETWEEN 0 AND 6) OR (`entry` IN (57638,57669,57670,61126,61127) AND `groupid` IN (0,1)) OR (`entry`=55595 AND `groupid`=0) OR (`entry`=55744 AND `groupid` BETWEEN 0 AND 2) OR (`entry`=56134 AND `groupid` BETWEEN 0 AND 5);
INSERT INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(54786,0,0,'Welcome, Huo. The people have missed your warmth.',12,0,100,2,0,27788,'Master Shang Xi'),
(54786,1,0,'You have conquered every challenge I put before you, $n. You have found Huo and brought him safely to the temple.',12,0,100,1,0,27789,'Master Shang Xi'),
(54786,2,0,'There is a much larger problem we face now, my students. Shen-zin Su is in pain. If we do not act, the very land on which we stand could die, and all of us with it.',12,0,100,1,0,27790,'Master Shang Xi'),
(54786,3,0,'We need to speak to Shen-zin Su and discover how to heal it. And to do that, we need the four elemental spirits returned. Huo was the first.',12,0,100,1,0,27791,'Master Shang Xi'),
(54786,4,0,'Ji, I''d like you to go to the Dai-Lo Farmstead in search of Wugou, the spirit of earth.',12,0,100,1,0,27792,'Master Shang Xi'),
(54786,5,0,'Aysa, I want you to go to the Singing Pools to find Shu, the spirit of water.',12,0,100,1,0,27793,'Master Shang Xi'),
(54786,6,0,'And $n, you shall be the hand that guides us all. Speak with me for a moment before you join Aysa at the Singing Pools to the east.',12,0,100,1,0,27794,'Master Shang Xi'),
(61126,0,0,'Yes master.',12,0,100,2,0,27406,'Aysa Cloudsinger'),
(61127,0,0,'On it!',12,0,100,0,0,27306,'Ji Firepaw'),
(57638,0,0,'The reeds of the Singing Pools are the hardest in all of the land, but they are as air before my mighty brow.',12,0,100,1,0,0,'Jojo Ironbrow'),
(57638,1,0,'Many have tested my claim, and I yet stand proven.',12,0,100,2,0,0,'Jojo Ironbrow'),
(57669,0,0,'Our crafters build the finest wooden planks.  They would weather the most brutal of storms.  But they are as water before the storm of my crushing skull.',12,0,100,1,0,0,'Jojo Ironbrow'),
(57669,1,0,'Nothing made by pandaren hands can withstand me.',12,0,100,2,0,0,'Jojo Ironbrow'),
(57670,0,0,'These are the densest stones across all of Shen-zin Su, yet they are as nothing before my mighty head.',12,0,100,1,0,0,'Jojo Ironbrow'),
(57670,1,0,'Any who yet doubt my strength are simply foolish.',12,0,100,2,0,0,'Jojo Ironbrow'),
(55595,0,0,'Dafeng! What''s wrong? Why are you hiding back here?',12,0,100,1,0,27403,'Aysa Cloudsinger'),
(55744,0,0,'Wait!',12,0,100,5,0,27400,'Aysa Cloudsinger'),
(55744,1,0,'We need to wait for the winds to settle, then make a break for the cover of the far hallway.',12,0,100,1,0,27401,'Aysa Cloudsinger'),
(55744,2,0,'Wait for another opening. I''ll meet you on the far side.',12,0,100,1,0,27402,'Aysa Cloudsinger'),
(56134,0,0,'Let''s tackle this one together!',12,0,100,5,0,27320,'Ji Firepaw'),
(56134,1,0,'Let''s do this, monkeyface!',12,0,100,5,0,27318,'Ji Firepaw'),
(56134,2,0,'That all you''ve got?!',12,0,100,5,0,27316,'Ji Firepaw'),
(56134,3,0,'This monkey''s about to get slapped!',12,0,100,5,0,27317,'Ji Firepaw'),
(56134,4,0,'And he''s down for the count! Good going.',12,0,100,5,0,27315,'Ji Firepaw'),
(56134,5,0,'See you at the dock!',12,0,100,0,0,27319,'Ji Firepaw');
