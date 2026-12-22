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

#include "ScriptMgr.h"
#include "ScriptedCreature.h"

// Sik'Thik Vanguard - 61434
class npc_sikthik_vanguard : public CreatureScript
{
    enum Spells
    {
        SPELL_BESIEGE                       = 119347,
        SPELL_WILL_OF_THE_EMPRESS           = 124172
    };

    public:
        npc_sikthik_vanguard() : CreatureScript("npc_sikthik_vanguard") { }

        struct npc_sikthik_vanguardAI : public ScriptedAI
        {
            npc_sikthik_vanguardAI(Creature* creature) : ScriptedAI(creature) { }

            void Reset() OVERRIDE
            {
                besiegeTimer = urand(5000, 6000);
                willTimer = 100;
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (!UpdateVictim())
                    return;

                if (me->HasUnitState(UNIT_STATE_CASTING))
                    return;

                if (besiegeTimer <= diff)
                {
                    // Position 1 is the source's: the farthest player is skipped, a single player is never hit
                    if (Unit* target = SelectTarget(SELECT_TARGET_FARTHEST, 1, 0.0f, true, -SPELL_BESIEGE))
                        DoCast(target, SPELL_BESIEGE, false);
                    besiegeTimer = urand(10000, 15000);
                } else besiegeTimer -= diff;

                if (willTimer <= diff)
                {
                    DoCast(me, SPELL_WILL_OF_THE_EMPRESS, true);
                    willTimer = urand(18000, 20000);
                } else willTimer -= diff;

                DoMeleeAttackIfReady();
            }

        private:
            uint32 besiegeTimer;
            uint32 willTimer;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_sikthik_vanguardAI(creature);
        }
};

// Sik'Thik Bladedancer - 61436
class npc_sikthik_bladedancer : public CreatureScript
{
    enum Spells
    {
        SPELL_BLADE_DANCE           = 124253,
        SPELL_SIKTHIK_STRIKE        = 119354
    };

    public:
        npc_sikthik_bladedancer() : CreatureScript("npc_sikthik_bladedancer") { }

        struct npc_sikthik_bladedancerAI : public ScriptedAI
        {
            npc_sikthik_bladedancerAI(Creature* creature) : ScriptedAI(creature) { }

            void Reset() OVERRIDE
            {
                danceTimer = urand(5000, 6000);
                strikeTimer = urand(1000, 2000);
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (!UpdateVictim())
                    return;

                if (me->HasUnitState(UNIT_STATE_CASTING))
                    return;

                if (danceTimer <= diff)
                {
                    DoCastVictim(SPELL_BLADE_DANCE, false);
                    danceTimer = urand(7000, 9000);
                    return;
                } else danceTimer -= diff;

                if (strikeTimer <= diff)
                {
                    DoCastVictim(SPELL_SIKTHIK_STRIKE, false);
                    strikeTimer = urand(5000, 5500);
                } else strikeTimer -= diff;

                DoMeleeAttackIfReady();
            }

        private:
            uint32 danceTimer;
            uint32 strikeTimer;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_sikthik_bladedancerAI(creature);
        }
};

// Sik'Thik Battle-Mender - 67093
class npc_sikthik_battle_mender : public CreatureScript
{
    enum Spells
    {
        SPELL_MENDING           = 131968,
        SPELL_WINDS_GRACE       = 131972
    };

    public:
        npc_sikthik_battle_mender() : CreatureScript("npc_sikthik_battle_mender") { }

        struct npc_sikthik_battle_menderAI : public ScriptedAI
        {
            npc_sikthik_battle_menderAI(Creature* creature) : ScriptedAI(creature) { }

            void Reset() OVERRIDE
            {
                mendingTimer = urand(5000, 6000);
                graceTimer = urand(1000, 2000);
            }

            void UpdateAI(uint32 diff) OVERRIDE
            {
                if (!UpdateVictim())
                    return;

                if (me->HasUnitState(UNIT_STATE_CASTING))
                    return;

                if (mendingTimer <= diff)
                {
                    // Mending heals an ally
                    mendingTimer = urand(1000, 2000);
                    if (Unit* target = DoSelectLowestHpFriendly(40.0f, 1))
                    {
                        DoCast(target, SPELL_MENDING);
                        return;
                    }
                } else mendingTimer -= diff;

                if (graceTimer <= diff)
                {
                    DoCast(me, SPELL_WINDS_GRACE, false);
                    graceTimer = 60000;
                } else graceTimer -= diff;

                DoMeleeAttackIfReady();
            }

        private:
            uint32 mendingTimer;
            uint32 graceTimer;
        };

        CreatureAI* GetAI(Creature* creature) const OVERRIDE
        {
            return new npc_sikthik_battle_menderAI(creature);
        }
};

void AddSC_siege_of_niuzao_temple()
{
    new npc_sikthik_vanguard();
    new npc_sikthik_bladedancer();
    new npc_sikthik_battle_mender();
}
