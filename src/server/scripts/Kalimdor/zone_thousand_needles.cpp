/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "Player.h"
#include "ScriptMgr.h"
#include "SpellScript.h"

// 88452 - I-Scream Cryocannon. Its conditions rows limit the area to the four "Freezing the Pipes" bunnies.
class spell_thousand_needles_i_scream_cryocannon : public SpellScript
{
    PrepareSpellScript(spell_thousand_needles_i_scream_cryocannon);

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        if (Player* caster = GetCaster()->ToPlayer())
            if (Creature* bunny = GetHitCreature())
                caster->KilledMonsterCredit(bunny->GetEntry());
    }

    void Register() OVERRIDE
    {
        OnEffectHitTarget += SpellEffectFn(spell_thousand_needles_i_scream_cryocannon::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

void AddSC_thousand_needles()
{
    RegisterSpellScript(spell_thousand_needles_i_scream_cryocannon);
}
