/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "Player.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellScript.h"

enum BackOnTheirFeet
{
    NPC_INJURED_GAO_RAN_BLACKGUARD = 61692
};

// 120573 - Cintron-Infused Bandage. Only a full channel heals the Blackguard: an interrupted one gives no credit.
class spell_item_cintron_infused_bandage : public AuraScript
{
    PrepareAuraScript(spell_item_cintron_infused_bandage);

    void OnRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        if (GetTargetApplication()->GetRemoveMode() != AURA_REMOVE_BY_EXPIRE)
            return;

        Creature* target = GetTarget()->ToCreature();
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : NULL;
        if (!player || !target || target->GetEntry() != NPC_INJURED_GAO_RAN_BLACKGUARD)
            return;

        target->HandleEmoteCommand(EMOTE_STATE_STAND);
        target->DespawnOrUnsummon(4000);
        player->KilledMonsterCredit(NPC_INJURED_GAO_RAN_BLACKGUARD);
    }

    void Register() OVERRIDE
    {
        AfterEffectRemove += AuraEffectRemoveFn(spell_item_cintron_infused_bandage::OnRemove, EFFECT_0, SPELL_AURA_OBS_MOD_HEALTH, AURA_EFFECT_HANDLE_REAL);
    }
};

void AddSC_townlong_steppes()
{
    RegisterAuraScript(spell_item_cintron_infused_bandage);
}
