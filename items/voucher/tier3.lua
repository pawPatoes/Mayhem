-- Tier 3 Vouchers

SMODS.Voucher {
	key = 'power_trip',
	loc_txt = {
		name = "Power Trip",
		text = {
			{
				"{X:"..may.epic_key..",C:white}Epic{} Jokers will", 
				"appear {X:green,C:white}X4{} more frequently",
			}, 
		}
	},
	sub_text = {
		{
			text = {'Art: zikir8'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 7, y = 1 },
	atlas = 'voucher',
	cost = 15,
	unlocked = true,
	requires = {'v_may_natural_selection'},
	redeem = function(self, card)
		G.GAME[may.epic_key..'_mod'] = G.GAME[may.epic_key..'_mod'] * 4
	end,
	unredeem = function(self, card)
		G.GAME[may.epic_key..'_mod'] = G.GAME[may.epic_key..'_mod'] / 4
	end,
}

SMODS.Voucher {
	key = 'booster_cataclysm',
	loc_txt = {
		name = "Booster Cataclysm",
		text = {
			{
				"{C:attention}+2{} {C:green}Booster Packs{} in shop",
			}, 
		}
	},
	sub_text = {
		{
			text = {'Art: zikir8'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 6, y = 1 },
	atlas = 'voucher',
	cost = 10,
	unlocked = true,
	requires = {'v_may_booster_overabundance'},
	redeem = function(self, card)
		SMODS.change_booster_limit(2)
	end,
	unredeem = function(self, card)
		SMODS.change_booster_limit(-2)
	end,
}

SMODS.Voucher {
	key = 'trifecta',
	loc_txt = {
		name = "Trifecta",
		text = {
			{
				"{C:spectral}Spectral Cards{} may appear in {C:attention}shop{}"
			},
		}
	},
	sub_text = {
		{
			text = {'Art: zikir8'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 7, y = 0 },
	atlas = 'voucher',
	cost = 15,
	unlocked = true,
	requires = {'v_may_extended_selection'},
	redeem = function(self, card)
		G.GAME.spectral_rate = 4
	end,
	unredeem = function(self, card)
		G.GAME.spectral_rate = 0
	end,
}

SMODS.Voucher {
	key = 'quasar',
	loc_txt = {
		name = "Quasar",
		text = {
			{
				"{C:purple}Poker Hands{} gain {X:may_score,C:white}X1.02{} Score", 
				"when {C:planet}leveled up{}"
			},
		}
	},
	sub_text = {
		{
			text = {'Art: zikir8'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 6, y = 0 },
	atlas = 'voucher',
	requires = {'v_may_meteor'},
	cost = 15,
	unlocked = true,
	loc_vars = function(self, info_queue, card)
		may.tut_tip(info_queue, 'hand_score')
	end,
	calculate = function(self, card, context)
		if context.level_up_hand and to_big(context.amount) > to_big(0) then
			may.hand_mod_score(context.other_card, context.hand, context.instant, 0, 1.02 ^ context.amount)
		end
	end
}
