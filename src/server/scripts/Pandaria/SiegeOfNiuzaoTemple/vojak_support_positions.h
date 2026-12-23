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

#ifndef VOJAK_SUPPORT_POSITIONS_H_
#define VOJAK_SUPPORT_POSITIONS_H_

#include "Object.h"

// Left (Li Chu) and right (Lo Chu)
static Position const kegPoolPositions[2] =
{
    { 1488.913f, 5299.012f, 184.64816f, 4.785f },
    { 1548.154f, 5287.516f, 184.74574f, 4.749f }
};

// The Amberwing's run over the platform: approach, bombing position, way out
static uint8 const amberwingPathLength = 3;
static Position const amberwingPath[amberwingPathLength] =
{
    { 1518.50f, 5418.21f, 195.18f, 3.26f },
    { 1528.25f, 5317.22f, 189.86f, 4.82f },
    { 1615.87f, 5261.91f, 218.84f, 5.80f }
};

// The helpers' way from the platform to the gate after the kill
static uint8 const loChuPathLength = 26;
static Position const loChuPath[loChuPathLength] =
{
    { 1494.23f, 5287.28f, 184.718f, 0.0f },
    { 1483.31f, 5286.88f, 179.771f, 0.0f },
    { 1476.42f, 5292.71f, 179.706f, 0.0f },
    { 1474.88f, 5301.14f, 176.123f, 0.0f },
    { 1479.86f, 5321.44f, 176.123f, 0.0f },
    { 1550.88f, 5329.24f, 161.349f, 0.0f },
    { 1557.13f, 5332.74f, 161.849f, 0.0f },
    { 1562.88f, 5337.99f, 161.349f, 0.0f },
    { 1561.38f, 5346.24f, 161.349f, 0.0f },
    { 1557.13f, 5350.49f, 161.349f, 0.0f },
    { 1549.88f, 5351.74f, 161.349f, 0.0f },
    { 1537.63f, 5350.99f, 154.099f, 0.0f },
    { 1525.13f, 5349.99f, 146.599f, 0.0f },
    { 1520.63f, 5349.74f, 146.599f, 0.0f },
    { 1516.63f, 5351.74f, 146.599f, 0.0f },
    { 1513.38f, 5354.99f, 146.599f, 0.0f },
    { 1513.13f, 5359.24f, 146.599f, 0.0f },
    { 1511.88f, 5371.99f, 139.849f, 0.0f },
    { 1512.13f, 5381.74f, 139.349f, 0.0f },
    { 1520.88f, 5386.74f, 139.099f, 0.0f },
    { 1534.38f, 5388.99f, 139.849f, 0.0f },
    { 1549.38f, 5389.49f, 139.349f, 0.0f },
    { 1568.38f, 5390.99f, 140.099f, 0.0f },
    { 1585.38f, 5388.74f, 139.849f, 0.0f },
    { 1589.13f, 5387.99f, 139.849f, 0.0f },
    { 1591.88f, 5385.49f, 140.099f, 0.0f }
};

static uint8 const liChuPathLength = 30;
static Position const liChuPath[liChuPathLength] =
{
    { 1494.23f, 5287.28f, 184.718f, 0.0f },
    { 1483.31f, 5286.88f, 179.771f, 0.0f },
    { 1476.42f, 5292.71f, 179.706f, 0.0f },
    { 1474.88f, 5301.14f, 176.123f, 0.0f },
    { 1479.86f, 5321.44f, 176.123f, 0.0f },
    { 1521.96f, 5324.58f, 161.355f, 0.0f },
    { 1540.71f, 5326.33f, 161.355f, 0.0f },
    { 1550.96f, 5328.08f, 161.355f, 0.0f },
    { 1556.96f, 5330.08f, 161.855f, 0.0f },
    { 1561.46f, 5333.58f, 161.355f, 0.0f },
    { 1564.71f, 5337.58f, 161.355f, 0.0f },
    { 1565.21f, 5342.58f, 161.355f, 0.0f },
    { 1562.71f, 5347.58f, 161.355f, 0.0f },
    { 1558.96f, 5350.83f, 161.355f, 0.0f },
    { 1554.71f, 5352.83f, 161.355f, 0.0f },
    { 1550.21f, 5353.58f, 161.355f, 0.0f },
    { 1537.71f, 5352.83f, 154.105f, 0.0f },
    { 1525.21f, 5351.58f, 146.605f, 0.0f },
    { 1520.21f, 5351.33f, 146.605f, 0.0f },
    { 1516.96f, 5354.58f, 146.605f, 0.0f },
    { 1515.46f, 5358.83f, 146.605f, 0.0f },
    { 1514.46f, 5365.83f, 143.605f, 0.0f },
    { 1514.46f, 5371.83f, 139.855f, 0.0f },
    { 1517.71f, 5380.83f, 139.355f, 0.0f },
    { 1523.21f, 5384.08f, 139.855f, 0.0f },
    { 1535.71f, 5385.33f, 140.105f, 0.0f },
    { 1548.71f, 5385.83f, 139.605f, 0.0f },
    { 1564.46f, 5386.08f, 140.355f, 0.0f },
    { 1574.96f, 5384.83f, 140.605f, 0.0f },
    { 1582.21f, 5381.83f, 140.105f, 0.0f }
};

#endif // VOJAK_SUPPORT_POSITIONS_H_
