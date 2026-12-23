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

#ifndef BOSS_COMMANDER_VOJAK_POSITIONS_H_
#define BOSS_COMMANDER_VOJAK_POSITIONS_H_

#include "Object.h"
#include "siege_of_niuzao_temple.h"
#include <vector>

enum VojakPositionCounts
{
    WAVE_COUNT              = 4,
    BOMB_COUNT              = 5
};

struct SpawnData
{
    uint32 entry;
    Position spawnPos;
};

static std::vector<SpawnData> const LeftSpawns[WAVE_COUNT] =
{
    // row 1
    {
        { NPC_SIKTHIK_SWARMER, { 1492.31f, 5381.32f, 139.523f, 5.21757f } },
        { NPC_SIKTHIK_SWARMER, { 1497.94f, 5382.99f, 139.517f, 5.08107f } },
        { NPC_SIKTHIK_SWARMER, { 1503.62f, 5384.27f, 138.987f, 4.98993f } },
    },
    // row 2
    {
        { NPC_SIKTHIK_DEMOLISHER, { 1485.81f, 5387.15f, 139.537f, 5.13307f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1490.2f, 5388.31f, 139.501f, 5.07617f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1494.62f, 5389.79f, 139.373f, 5.21757f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1499.56f, 5390.67f, 139.093f, 5.08107f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1504.1f, 5391.9f, 138.702f, 4.98993f } }
    },
    // row 3
    {
        { NPC_SIKTHIK_SWARMER, { 1490.23f, 5395.73f, 140.125f, 5.1752f } },
        { NPC_SIKTHIK_SWARMER, { 1496.01f, 5397.63f, 140.189f, 5.0387f } },
        { NPC_SIKTHIK_SWARMER, { 1501.61f, 5398.63f, 139.612f, 4.94756f } },
    },
    // row 4
    {
        { NPC_SIKTHIK_DEMOLISHER, { 1486.66f, 5399.95f, 142.134f, 5.1069f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1490.58f, 5401.87f, 142.353f, 5.0562f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1495.18f, 5403.71f, 142.512f, 5.1752f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1499.73f, 5404.56f, 141.805f, 5.0387f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1504.15f, 5404.81f, 140.792f, 4.94756f } }
    }
};

static std::vector<SpawnData> const RightSpawns[WAVE_COUNT] =
{
    // row 1
    {
        { NPC_SIKTHIK_SWARMER, { 1518.57f, 5386.58f, 138.899f, 4.9688f } },
        { NPC_SIKTHIK_SWARMER, { 1524.63f, 5385.99f, 139.761f, 4.63027f } },
        { NPC_SIKTHIK_SWARMER, { 1529.82f, 5384.92f, 139.999f, 4.53913f } },
    },
    // row 2
    {
        { NPC_SIKTHIK_DEMOLISHER, {1517.42f, 5394.66f, 139.189f, 4.50366f} },
        { NPC_SIKTHIK_DEMOLISHER, {1522.11f, 5394.43f, 139.199f, 4.59403f} },
        { NPC_SIKTHIK_DEMOLISHER, {1526.45f, 5393.73f, 139.188f, 4.70598f} },
        { NPC_SIKTHIK_DEMOLISHER, {1531.14f, 5393.0f, 139.114f, 4.56948f} },
        { NPC_SIKTHIK_DEMOLISHER, {1534.96f, 5390.47f, 139.256f, 4.47834f} },
    },
    // row 3
    {
        { NPC_SIKTHIK_SWARMER, { 1519.44f, 5400.56f, 139.6f, 4.66401f } },
        { NPC_SIKTHIK_SWARMER, { 1534.09f, 5398.92f, 139.13f, 4.43637f } },
        { NPC_SIKTHIK_SWARMER, { 1526.4f, 5400.53f, 139.564f, 4.52751f } },
    },
    // row 4
    {
        { NPC_SIKTHIK_DEMOLISHER, { 1517.7f, 5406.8f, 140.215f, 4.67264f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1522.76f, 5407.42f, 140.269f, 4.71994f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1527.97f, 5406.99f, 140.135f, 4.66401f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1533.31f, 5406.38f, 139.854f, 4.52751f } },
        { NPC_SIKTHIK_DEMOLISHER, { 1538.09f, 5404.21f, 139.43f, 4.43637f } },
    }
};

static Position const bombsPos[BOMB_COUNT] =
{
    { 1621.851f, 5411.984f, 138.73839f, 6.125f },
    { 1621.851f, 5408.082f, 138.74924f, 6.126f },
    { 1621.229f, 5404.804f, 138.73306f, 6.176f },
    { 1620.734f, 5400.718f, 138.73073f, 6.141f },
    { 1620.033f, 5397.146f, 139.07486f, 6.090f }
};

static uint8 const yangIronclawPathLength = 18;
static Position const yangIronclawPath[yangIronclawPathLength] =
{
    { 1494.23f, 5287.28f, 184.718f, 0.0f },
    { 1483.31f, 5286.88f, 179.771f, 0.0f },
    { 1476.42f, 5292.71f, 179.706f, 0.0f },
    { 1474.88f, 5301.14f, 176.123f, 0.0f },
    { 1479.86f, 5321.44f, 176.123f, 0.0f },
    { 1506.89f, 5326.1f,  161.209f, 0.0f },
    { 1556.49f, 5335.32f, 161.656f, 0.0f },
    { 1561.72f, 5345.77f, 161.21f,  0.0f },
    { 1549.24f, 5350.51f, 161.009f, 0.0f },
    { 1524.46f, 5348.87f, 146.23f,  0.0f },
    { 1512.02f, 5359.53f, 146.237f, 0.0f },
    { 1511.78f, 5372.53f, 139.081f, 0.0f },
    { 1518.06f, 5398.04f, 139.317f, 0.0f },
    { 1543.72f, 5404.46f, 139.159f, 0.0f },
    { 1565.09f, 5410.88f, 137.895f, 0.0f },
    { 1583.2f,  5415.66f, 138.417f, 0.0f },
    { 1602.04f, 5416.52f, 138.472f, 0.0f },
    { 1612.17f, 5415.12f, 138.691f, 0.0f },
};

// From the lower court up the ramp to the platform
static Position const PATH_POINTS[] =
{
    { 1511.885f, 5378.232f, 138.95970f, 4.761f },
    { 1512.162f, 5372.485f, 139.08124f, 4.765f },
    { 1512.879f, 5359.946f, 146.22418f, 4.816f },
    { 1524.942f, 5348.655f, 146.23088f, 0.053f },
    { 1549.231f, 5350.165f, 160.99088f, 0.037f },
    { 1567.434f, 5341.903f, 161.21361f, 3.485f },
    { 1555.366f, 5329.321f, 161.66699f, 3.151f },
    { 1507.551f, 5326.483f, 161.21100f, 3.233f },
    { 1480.644f, 5324.358f, 176.12379f, 3.237f },
    { 1470.566f, 5301.831f, 176.12379f, 4.769f },
    { 1471.052f, 5292.643f, 179.70631f, 4.789f },
    { 1483.235f, 5286.341f, 179.77177f, 0.159f },
    { 1493.571f, 5287.627f, 184.71986f, 0.127f }
};

#endif // BOSS_COMMANDER_VOJAK_POSITIONS_H_
