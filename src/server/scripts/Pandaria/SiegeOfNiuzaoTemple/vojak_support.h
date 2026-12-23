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

// What Yang Ironclaw's event controller (boss_commander_vojak.cpp) and the helpers (vojak_support.cpp) share.

#ifndef VOJAK_SUPPORT_H_
#define VOJAK_SUPPORT_H_

#include "Creature.h"

// Runs a creature along a fixed path at the given speed (alexkulya's MoveSplinePath).
void MoveAlongPath(Creature* creature, Position const* path, uint8 length, float speed);

void StartVojakHelpers(Creature* yang);
void ResetVojakHelpers(Creature* yang);
void FinishVojakHelpers(Creature* yang);
void SendVojakHelpersToGate(Creature* yang);

// The Amberwing's place away from the fight, where it arrives and where it waits between two runs
Position const AmberwingHomePos = { 1639.88f, 5402.80f, 171.47f, 3.08f };

#endif // VOJAK_SUPPORT_H_
