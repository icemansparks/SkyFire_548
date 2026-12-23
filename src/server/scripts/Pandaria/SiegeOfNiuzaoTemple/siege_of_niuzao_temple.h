/*
* This file is part of the Pandaria 5.4.8 Project. See THANKS file for Copyright information
*
* This program is free software; you can redistribute it and/or modify it
* under the terms of the GNU General Public License as published by the
* Free Software Foundation; either version 2 of the License, or (at your
* option) any later version.
*
* This program is distributed in the hope that it will be useful, but WITHOUT
* ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
* FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
* more details.
*
* You should have received a copy of the GNU General Public License along
* with this program. If not, see <http://www.gnu.org/licenses/>.
*/

// Ported from the Pandaria 5.4.8 Project (alexkulya) and adapted to SkyFire's script API.

#ifndef SIEGE_OF_NIUZAO_TEMPLE_H_
#define SIEGE_OF_NIUZAO_TEMPLE_H_

#define SiegeOfNiuzaoTempleScriptName "instance_siege_of_niuzao_temple"

enum Bosses
{
    BOSS_JINBAK,
    BOSS_VOJAK,
    BOSS_PAVALAK,
    BOSS_NERONOK,
    TOTAL_ENCOUNTERS
};

enum Creatures
{
    NPC_JINBAK          = 61567
};

enum GameObjectIds
{
    GO_HARDENED_RESIN   = 213174 // after Jin'bak
};

#endif // SIEGE_OF_NIUZAO_TEMPLE_H_
