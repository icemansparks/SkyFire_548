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
    TOTAL_ENCOUNTERS,

    DATA_VOJAK_DOOR
};

enum Creatures
{
    NPC_JINBAK              = 61567,
    NPC_VOJAK               = 61634,

    // Commander Vo'jak event
    NPC_INVISIBLE_STALKER   = 57478,
    NPC_SIKTHIK_DEMOLISHER  = 61670,
    NPC_AMBERWING           = 61699,
    NPC_SIKTHIK_WARRIOR     = 61701,
    NPC_LI_CHU              = 61812,
    NPC_MANTID_TAR_KEG      = 61817,
    NPC_BARREL_TARGET       = 62684,
    NPC_LO_CHU              = 62794,
    NPC_DEAD_WARDEN         = 62795,
    NPC_SIKTHIK_SWARMER     = 63106,
    NPC_BREACHING_CHARGE    = 65168
};

enum GameObjectIds
{
    GO_FIRE_WALL        = 210097, // closed until Vo'jak dies
    GO_DOOR             = 212921, // breached by Yang Ironclaw after Vo'jak
    GO_HARDENED_RESIN   = 213174  // after Jin'bak
};

enum VojakWorldStates
{
    WORLDSTATE_WHERE_IS_MY_AIR_SUPPORT  = 11982 // 1 once the Amberwing is dead, read when Vo'jak dies
};

// Shared between the Vo'jak event scripts
enum VojakActions
{
    ACTION_ENGAGE_COMBAT    = 1,
    ACTION_RESET_COMBAT     = 2,
    ACTION_BOMBARDMENT      = 3
};

#endif // SIEGE_OF_NIUZAO_TEMPLE_H_
