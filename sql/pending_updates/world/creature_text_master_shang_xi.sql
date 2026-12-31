-- Master Shang Xi's lines in the Temple of Five Dawns (54786), on the way to the Wood of Staves (56159) and in it (55672).
DELETE FROM `creature_text` WHERE (`entry`=54786 AND `groupid` BETWEEN 7 AND 9) OR (`entry`=55672 AND `groupid` BETWEEN 1 AND 6) OR (`entry`=56159 AND `groupid` BETWEEN 0 AND 4);
INSERT INTO `creature_text` (`entry`,`groupid`,`id`,`text`,`type`,`language`,`probability`,`emote`,`duration`,`sound`,`comment`) VALUES
(54786,7,0,'You''ve returned with the spirits of water and earth. You make an old master proud.',12,0,100,1,0,27776,'Master Shang Xi'),
(54786,8,0,'Wugou and Shu are welcome here. We will care for them well.',12,0,100,1,0,27777,'Master Shang Xi'),
(54786,9,0,'The only remaining spirit is Dafeng, who hides somewhere across the Dawning Span to the west.',12,0,100,1,0,27778,'Master Shang Xi'),
(55672,1,0,'For 3,000 years, we have passed the knowledge of our people down. Elder to youth. Master to student.',12,0,100,1,0,27807,'Master Shang Xi'),
(55672,2,0,'Every elder reaches the day where he must pass on and plant his stave with the staves of his ancestors. Today is the day when my staff joins these woods.',12,0,100,1,0,27808,'Master Shang Xi'),
(55672,3,0,'$p, our people have lived the wholes of their lives on this great turtle, Shen-zin Su, but not in hundreds of years has anyone spoken to him.',12,0,100,1,0,27809,'Master Shang Xi'),
(55672,4,0,'Now Shen-zin Su is ill, and we are all in danger. With the help of the elements, you will break the silence. You will speak to him.',12,0,100,1,0,27810,'Master Shang Xi'),
(55672,5,0,'Aysa and Ji have retrieved the spirits and brought them here. You are to go with them, speak to the great Shen-zin Su, and do what must be done to save our people.',12,0,100,1,0,27811,'Master Shang Xi'),
(55672,6,0,'You''ve come far, my young student. I see within you a great hero. I leave the fate of this land to you.',12,0,100,396,0,27812,'Master Shang Xi'),
(56159,0,0,'Come child. We have one final journey to take together before your training is complete.',12,0,100,1,0,27797,'Master Shang Xi'),
(56159,1,0,'Beyond the Elders'' Path lies the Wood of Staves, a sacred place that only the worthy may enter.',12,0,100,1,0,27800,'Master Shang Xi'),
(56159,2,0,'Of the many ways to prove your worth, I require the simplest of you now. I must know that you will fight for our people. I must know that you can keep them safe.',12,0,100,1,0,27801,'Master Shang Xi'),
(56159,3,0,'Defeat the Guardian of the Elders, and we may pass.',12,0,100,1,0,27802,'Master Shang Xi'),
(56159,4,0,'You''ve become strong indeed, child. This is good. You will need that strength soon.',12,0,100,1,0,27803,'Master Shang Xi');
