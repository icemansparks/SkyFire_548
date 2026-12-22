/*
 * This file is part of Project SkyFire https://www.projectskyfire.org.
 * See LICENSE.md file for Copyright information
 */
#include "siege_of_niuzao_temple_save_data.h"

int main()
{
    namespace Save = SiegeOfNiuzaoTempleSaveData;
    using States = std::array<std::uint32_t, 4>;
    States const untouched = { 9, 9, 9, 9 };

    // A dead first boss (DONE = 3) survives the round trip.
    States states = untouched;
    if (!Save::Read(Save::Write("3 0 0 0 "), states) || states != States{ 3, 0, 0, 0 }) return 1;

    // A fight in progress and bosses that never spawned (TO_BE_DECIDED = 5) load as not started.
    states = untouched;
    if (!Save::Read(Save::Write("3 1 5 2 "), states) || states != States{ 3, 0, 0, 2 }) return 2;

    // Truncated, empty, foreign and corrupt strings are refused and change nothing.
    for (char const* data : { "N T 3", "N T 3 0 0", "N T ", "N", "", "X Y 3 0 0 0 ", "N T 3 x 0 0 ", "N T 33 0 0 0 ", "N T 3 0 0 0x", "N T 3 0 0 0 0 " })
    {
        states = untouched;
        if (Save::Read(data, states) || states != untouched) return 3;
    }
    return 0;
}
