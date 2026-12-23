-- Demiurgic Jokers

SMODS.Joker {
	key = 'acum_multiplexum',
	loc_txt = {
		name = {'Acum Multiplexum', "{C:inactive,s:0.5}Omniversal Catalyst + Acum Universum{}"},
		text = {
			{
				"{C:attention}After hand{} is played, create a {C:dark_edition}Negative{}",
				"copy of {C:spectral}Grim{}",
				may.pager(),
				"Played {C:attention}Aces{} are retriggered {C:attention}#1#{} times",
				"and give "..may.hyp(4, 'mult', '^^^^#2#').." Mult",
			},
			may.add_fusion_text('Kepler\'s Dream', 'As Ultimatum'),
		}
	},
	config = { extra = { repetitions = 4, eeee_mult = 2 } },
	rarity = "may_demiurgic",
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	endless = true,
	pos = { x = 4, y = 2 },
	soul_pos = { x = 5, y = 2 },
	cost = 888,
	attributes = {
		'ace', 
		'hypermult', 
		'retrigger'
	}, 
	loc_vars = function(self, info_queue, card)
		local count = 1
		for k, v in pairs(G.GAME.hands) do 
			count = math.max(count, v.level)
		end
		may.fuse_tip(info_queue, 'kepler', { count })
		info_queue[#info_queue + 1] = G.P_CENTERS.c_grim
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		return { vars = { card.ability.extra.repetitions, card.ability.extra.eeee_mult } }
	end,
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.repetition and not context.repetition_only then
			if context.other_card:get_id() == 14 then
				return {
					message = 'Again!',
					repetitions = card.ability.extra.repetitions,
					card = card,
				}
			end
		end
		if context.individual and context.cardarea == G.play then
			if context.other_card:get_id() == 14 then	
				return {
					hyper_mult = {4, card.ability.extra.eeee_mult},
					card = card,
				}
			end
		end
		if context.after or (context.blueprint and context.after) then
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
				card:juice_up(0.3, 0.5)
				local grim = create_card('Spectral', G.consumeables, nil, nil, nil, nil, 'c_grim', nil)
				grim.no_variants = true
				grim:set_edition({negative = true}, true)
				grim:set_cost()
				grim:add_to_deck()
				G.consumeables:emplace(grim)
			return true end}))
		end
		if context.forcetrigger then
			return {
				hyper_mult = {4, card.ability.extra.eeee_mult}, 
				colour = G.C.MULT,
				card = card,
			}
		end
	end
}

SMODS.Joker {
	key = 'planet_ibiza',
	loc_txt = {
		name = {'Planet Ibiza', "{C:inactive,s:0.5}Aurora Rave + Wizard University{}"},
		text = {
			{
				"{C:attention}+#5#{} {C:dark_edition}Score Operator{} level when obtained",
				"if {C:dark_edition}Score Operator{} level is less than {C:attention}3{}", 
				may.pager(85),
				"Apply random {C:dark_edition}Editions{} to all {C:attention}played cards before scoring{}",
				may.pager(85),
				"{C:attention}Held in hand{} cards with {C:dark_edition}Editions{} give "..may.hyp(4, 'chips', '#6##7#').." Chips",
				"where {C:attention}N{} is current {C:dark_edition}Score Operator{} level", 
				may.pager(85),
				"{C:green}#1# in #2#{} chance to {C:attention}increase{} {C:dark_edition}Score Operator{} level",
				"by {C:attention}#3#{} after scoring",
				may.pager(85),
				"Only works {C:mult}once{}", 
				may.pager(85),
				"{X:may_eee_chips,C:white}^^^#4#{} Blind Size",
			},
            may.add_fusion_text('Diskus Distruktum', 'Rondo Discoteca'), 
		}
	},
	sub_text = {
		{
			text = {'Art: Pakins'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	config = { extra = { obtained = 1, odds = 5, mod = 1, blindmult = 200, h_chips = 10, active = 1 } },
	rarity = 'may_demiurgic',
	atlas = 'joker2',
	blueprint_compat = false ,
	demicoloncompat = true,
	endless = true,
	pos = { x = 4, y = 6 },
	soul_pos = { x = 5, y = 6 },
	cost = 900,
	attributes = {
		'chance', 
		'eeeblindsize', 
		'hyperchips', 
		'editions', 
	}, 
	loc_vars = function(self, info_queue, card)
		local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Planet Ibiza")
		return { vars = { normal, odds, card.ability.extra.mod, card.ability.extra.blindmult, card.ability.extra.obtained, '{N}', card.ability.extra.h_chips, card.ability.extra.active} }
	end,
	add_to_deck = function(self, card, from_debuff)
		if not from_debuff then
			if SMODS.Scoring_Calculations[G.GAME.current_scoring_calculation_key or "multiply"].order and SMODS.Scoring_Calculations[G.GAME.current_scoring_calculation_key or "multiply"].order < 3 then
				change_operator(card.ability.extra.obtained)
			end
		end
	end,
	calculate = function(self, card, context)
		if context.before and context.cardarea == G.jokers then
			for k, v in ipairs(context.scoring_hand) do
				if not v.edition then
					v:set_edition(poll_edition('may_planet_ibiza', nil, true, true), false, false)
				end
			end
		end
		if context.individual and context.cardarea == G.hand and not context.end_of_round then
			if context.other_card.edition then
				local op = SMODS.Scoring_Calculations[G.GAME.current_scoring_calculation_key or "multiply"].order
				if G.GAME.current_scoring_calculation_key == 'talisman_hyper' then
					op = G.GAME.hyper_operator
				end
				if context.other_card.debuff then
					return {
						message = localize('k_debuffed'),
						colour = G.C.RED
					}
				else
					return {
						hyper_chips = {op, card.ability.extra.h_chips},
						card = context.other_card
					}
				end
			end
		end
		if context.forcetrigger then
			change_operator(card.ability.extra.mod)
			return {
				message = 'Upgraded!',
				card = card
			}
		end
		if context.after and context.cardarea == G.jokers and not context.blueprint then
			if SMODS.pseudorandom_probability(card, "may_planet_ibiza", 1, card.ability.extra.odds, "Planet Ibiza") then
				if card.ability.extra.active > 0 then
					card.ability.extra.active = card.ability.extra.active - 1
					change_operator(card.ability.extra.mod)
					return {
						message = 'Upgraded!',
						card = card
					}
				end
			end
		end
		if context.setting_blind then
			G.GAME.blind.chips = to_big(G.GAME.blind.chips):arrow(3, card.ability.extra.blindmult):normalize()
			G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
		end
	end
}

SMODS.Joker {
	key = 'keplers_dream',
	loc_txt = {
		name = {'Kepler\'s Dream', "{C:inactive,s:0.5}Omniversal Catalyst + Kepler{}"},
		text = {
			{
				"{C:attention}Gives{} the {C:planet}level{} of played {C:purple}Poker Hand{}",
				"as "..may.hyp(4, 'mult', '^^^^Mult'), 
				"{C:inactive}Max of ^^^^1e300{}",
			},
			may.add_fusion_text('Acum Multiplexum', 'As Ultimatum'),
		}
	},
	sub_text = {
		{
			text = {'Idea: pyleup'}, 
			colours = {G.C.MONEY}
		}, 
	}, 
	pos = { x = 4, y = 1 },
	soul_pos = { x = 5, y = 1 },
	cost = 850,
	rarity = 'may_demiurgic',
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	endless = true,
	attributes = {
		'hypermult'
	}, 
    calculate = function(self, card, context)
		if context.joker_main or context.forcetrigger then
			return {
				hyper_mult = {4, to_big(math.min(1e300, G.GAME.hands[context.scoring_name].level))},
				card = context.other_card,				
			}
		end
	end
}

SMODS.Joker {
	key = 'diskus_distruktum',
	loc_txt = {
		name = {'Diskus Distruktum', "{C:inactive,s:0.5}Omniversal Catalyst + Diskus Dominus{}"},
		text = {
            {
			    "When {C:attention}Blind{} is selected, create", 
				"{C:attention}#1#{} {C:dark_edition}Negative{} copies of {C:purple}The Wheel of Fortune{}",
				"with {C:mult}0{} {C:money}sell value{}", 
				may.pager(90),
			    "{C:attention}Increases{} by {C:attention}#2#{} when {C:purple}The Wheel of Fortune{} is used",
				may.pager(90),
				may.hyp(4, 'mult', '+^^^^#3#').." Mult per {C:attention}Joker{} with an {C:dark_edition}Edition{}",
			    "{C:attention}Increases{} by "..may.hyp(4, 'mult', '+^^^^#4#').." at the {C:attention}end of round{} if", 
				"{C:attention}this Joker{} has an {C:dark_edition}Edition{}",
				may.pager(90), 
				"{C:inactive}Currently "..may.hyp(4, 'mult', '^^^^#5#').." {C:inactive}Mult{}"
            }, 
            may.add_fusion_text('Planet Ibiza', 'Rondo Discoteca')
		}
	},
	config = { extra = { blindcards = 140, scale = 14, EEEEmult = 14, EEEEmult_gain = 14 } },
	pos = { x = 4, y = 11 },
	soul_pos = { x = 5, y = 11 },
	cost = 848,
	rarity = 'may_demiurgic',
	immutable = true,
	unlocked = true,
	discovered = true,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	endless = true,
	custom_soul_anim = 'diskus_spin_fast',
	attributes = {
		'generation', 
		'wheel', 
		'scaling', 
		'editions', 
		'joker', 
		'hypermult',
	}, 
    loc_vars = function(self, info_queue, card)
		may.fuse_tip(info_queue, 'world_destroyer', { may.ctu('Planet') })
		info_queue[#info_queue + 1] = G.P_CENTERS.c_wheel_of_fortune
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		local num = 1
		if G.jokers then
			for k, v in pairs(G.jokers.cards) do
				if v.edition and v.edition.key then
					num = num + card.ability.extra.EEEEmult
				end
			end
		end
        return {vars = {card.ability.extra.blindcards, card.ability.extra.scale, card.ability.extra.EEEEmult, card.ability.extra.EEEEmult_gain, num}}
    end,
    calculate = function(self, card, context)
		if context.setting_blind then
			G.E_MANAGER:add_event(Event({ func = function()
				card:juice_up(0.5, 0.5)
				local wheel = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_wheel_of_fortune', nil)
				wheel.no_variants = true
				wheel:setQty(card.ability.extra.blindcards)
				wheel:add_to_deck()
			    wheel:set_edition({negative = true}, false, false)
				G.consumeables:emplace(wheel)
				wheel.sell_cost = 0
			return true end}))
		end
		if context.using_consumeable and context.consumeable:gc().key == 'c_wheel_of_fortune' and not context.blueprint then
			SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "blindcards",
                scalar_value = "scale",
				scaling_message = {
                    colour = G.C.SECONDARY_SET.Tarot, 
					message = localize('k_upgrade_ex')
				}
            })
		end
		if context.end_of_round and context.cardarea == G.jokers and not context.blueprint then
			if card.edition then
				card.ability.extra.EEEEmult = card.ability.extra.EEEEmult + card.ability.extra.EEEEmult_gain
				return {
					message = 'Upgraded!',
					colour = G.C.MULT,
					card = card,
				}
			end
		end
		if context.joker_main or context.forcetrigger then
			local num = 1
			for k, v in pairs(G.jokers.cards) do
				if v.edition and v.edition.key then
					num = num + card.ability.extra.EEEEmult
				end
			end 
			if num > 1 then
			    return {
				    hyper_mult = {4, num},
				    card = card 
			    }
			end
		end
	end
}

SMODS.Joker {
	key = 'astral_expunger',
	loc_txt = {
		name = {'Astral Expunger', "{C:inactive,s:0.5}World Destroyer + Zodiac{}"},
		text = {
            {
			    may.hyp(4, 'chips', '+^^^^#1#').." Chips per {C:attention}held{} {C:planet}Planet Card{}", 
				may.pager(90),
                "At the {C:attention}end of round{}, {C:mult}destroys{} all", 
                "held {C:planet}Planet Cards{} and gains "..may.hyp(4, 'chips', '+^^^^#2#').." Chips", 
                "per {C:mult}destroyed{} {C:planet}Planet Card{}", 
				may.pager(90),
                "When a {C:tarot}Tarot Card{} is {C:attention}used{}", 
                "{C:attention}most played{} {C:purple}Poker Hand{} gains {X:may_col_huge_operator_alt,C:white}^^^^#6#{} levels", 
				may.pager(90),
			    "{C:inactive}#3#, currently "..may.hyp(4, 'chips', '^^^^#4#').." {C:inactive}Chips, will gain "..may.hyp(4, 'chips', '+^^^^#5#'),
            }, 
			may.add_fusion_text('Rock of Paramountcy', 'Zodium Calamitas'),
		}
	},
	sub_text = {
		{
			text = {'Art: XZ0204'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	config = { extra = { EEEEchip_gain = 0.5, EEEEchip = 1, temp_scale = 0 } },
	pos = { x = 7, y = 2 }, 
	soul_pos = { x = 8, y = 2 }, 
	cost = 830,
	rarity = 'may_demiurgic',
	unlocked = true,
	discovered = true,
	immutable = true,
	endless = true,
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	attributes = {
		'hyperchips', 
		'planet', 
		'destroy_card', 
		'scaling', 
		'tarot'
	}, 
	show_ring_display = true,
    loc_vars = function(self, info_queue, card)
		may.fuse_tip(info_queue, 'zodium_calamitas', { (G.GAME.may_stones_destroyed or 0), may.ctu('Tarot') })
        local amount = 0
        if G.consumeables then
            for k, v in pairs(G.consumeables.cards) do 
                if v:gc().set == 'Planet' then 
                    amount = amount + v:getQty()
                end
            end
        end
        return {vars = { card.ability.extra.EEEEchip, card.ability.extra.EEEEchip_gain, may.favhand(), 1 + (card.ability.extra.EEEEchip * amount), card.ability.extra.EEEEchip_gain * amount, '(1 + Base ^^^^Chips)'}}
    end,
    calculate = function(self, card, context)
		if context.joker_main or context.forcetrigger then 
            local amount = 0
            for k, v in pairs(G.consumeables.cards) do 
                if v:gc().set == 'Planet' then 
                    amount = amount + v:getQty()
                end 
            end 
            if 1 + (amount * card.ability.extra.EEEEchip) > 1 then
			    return {
				    hyper_chips = {4, 1 + (amount * card.ability.extra.EEEEchip)},
				    card = card,			
			    }
            end
		end
		if context.end_of_round and context.cardarea == G.jokers and not context.blueprint  then
            local amount = 0
			for k, v in pairs(G.consumeables.cards) do 
                if v:gc().set == 'Planet' then 
                    amount = amount + v:getQty()
                    G.E_MANAGER:add_event(Event({func = function()
						play_sound('card3')
                        v:start_dissolve()
                    return true end}))
                end 
            end 
            card.ability.extra.temp_scale = amount * card.ability.extra.EEEEchip_gain
            SMODS.scale_card(card, {
				ref_table = card.ability.extra,
				ref_value = "EEEEchip",
				scalar_value = "temp_scale",
                scaling_message = {
                    colour = G.C.CHIPS, 
					message = localize('k_upgrade_ex')
				}
			})
		end
        if context.using_consumeable and context.consumeable and context.consumeable:gc().set == 'Tarot' then 
			may.th(may.favhand())
            may.level_up_hand_hyper(card, may.favhand(), false, 1 + card.ability.extra.EEEEchip, 4)
			may.ch()
        end
	end
}

SMODS.Joker {
	key = 'rock_of_paramountcy',
	loc_txt = {
		name = {'Rock of Paramountcy', "{C:inactive,s:0.5}Eternity Stone + Omniversal Catalyst{}"},
		text = {
			{
				may.hyp(4, 'chips', '^^^^#1#').." Chips",
				may.pager(90),
                "When {C:attention}Blind{} is selected,", 
				"create a {C:dark_edition}Negative{} copy of {C:spectral}Medusa{} and {C:planet}Hi'iaka{}",
				may.pager(90),
                "After scoring, {C:mult}destroy{} all", 
				"{C:dark_edition}Stone Cards{} {C:attention}held in hand{} and gain", 
				may.hyp(4, 'chips', '+^^^^#2#').." Chips per destroyed card",
				may.pager(90), 
				"Played {C:dark_edition}Stone Cards{} increase", 
				may.hyp(4, 'chips', '^^^^Chips').." gain by "..may.hyp(4, 'chips', '+^^^^#3#').." before scoring",
				may.pager(90),
				"{C:planet}Hi'iaka{} {C:green}no longer{} {C:mult}destroys{} cards", 
				"and gives this Joker's "..may.hyp(4, 'chips', '^^^^Chips')
			},
            may.add_fusion_text('Astral Expunger', 'Zodium Calamitas')
		}
	},
	rarity = "may_demiurgic",
	atlas = 'placeholder',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	endless = true,
	pos = { x = 0, y = 0 },
	config = { extra = { EEEEchip = 1, EEEEchip_gain = 1, EEEEchip_gain2 = 0.5, } },
	attributes = {
		'hyperchips', 
		'generation', 
		'destroy_card', 
		'stone', 
		'scaling'
	}, 
	loc_vars = function(self, info_queue, card)
		may.fuse_tip(info_queue, 'zodium_calamitas', { (G.GAME.may_stones_destroyed or 0), may.ctu('Tarot') })
        info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_medusa
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_hiiaka
		return { vars = { card.ability.extra.EEEEchip, card.ability.extra.EEEEchip_gain, card.ability.extra.EEEEchip_gain2 } }
	end,
	cost = 850,
	calculate = function(self, card, context)
		if context.setting_blind then 
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				local card2 = create_card('Spectral', G.consumeables, nil, nil, nil, nil, 'c_may_medusa', 'may_rocco_pfilosofia')
			    card2:set_edition({negative = true}, false, false)
			    G.consumeables:emplace(card2)
			    card2:add_to_deck()
				local card3 = create_card('Planet', G.consumeables, nil, nil, nil, nil, 'c_may_hiiaka', 'may_rocco_pfilosofia')
			    card3:set_edition({negative = true}, false, false)
			    G.consumeables:emplace(card3)
			    card3:add_to_deck()
			return true end})) 
		end
        if context.after and not context.blueprint then 
            for k, v in pairs(G.hand.cards) do
                if SMODS.has_enhancement(v, 'm_stone') then 
                    SMODS.destroy_cards(v)
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "EEEchip",
                        scalar_value = "EEEchip_gain",
						scaling_message = {
                            colour = G.C.CHIPS, 
							message = localize('k_upgrade_ex')
						}
                    })
                end 
            end 
        end
		if context.before and not context.blueprint then
			for k, v in pairs(G.play.cards) do
                if SMODS.has_enhancement(v, 'm_stone') then
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "EEEchip_gain",
                        scalar_value = "EEEchip_gain2",
						scaling_message = {
                            colour = G.C.CHIPS, 
							message = localize('k_upgrade_ex')
						}
                    })
                end 
            end
		end
        if (context.joker_main or context.forcetrigger) and card.ability.extra.EEEchip > 1 then
            return {
                eeee_chips = card.ability.extra.EEEEchip, 
                card = card, 
            }
        end
		if context.using_consumeable and context.consumeable:gc().key == 'c_may_hiiaka' then 
            may.hand_multchips_all(context.consumeable, nil, nil, {4, card.ability.extra.EEEEchip})
        end
	end
}

SMODS.Joker {
	key = 'multiversum_abstractum',
	loc_txt = {
		name = {'Multiversum Abstractum', '{C:inactive,s:0.5}Omniversal Catalyst + Spectra Enigmaticum{}'}, 
		text = {
			{
				may.hyp(4, 'mult', "^^^^#1#").." Mult", 
				may.pager(82),
				"Increases by "..may.hyp(4, 'mult', "+^^^^N").." Mult per played {C:dark_edition}Polychrome{} card", 
				"and {C:attention}Joker{} with an {C:dark_edition}Edition{} after scoring,", 
				"where {C:may_demiurgic}N{} is the {C:may_demiurgic}Level{} {C:mult}Mult{} of the played {C:purple}Poker Hand{} {X:dark_edition,C:white}^#2#{}", 
				may.pager(82),
				"After scoring, but before {C:green}scaling{} "..may.hyp(4, 'mult', "^^^^Mult")..":", 
				may.pager(82), 
				"1. Apply {C:dark_edition}Polychrome{} to all played cards {C:mult}without{}", 
				"an {C:dark_edition}Edition{} and a random {C:dark_edition}Edition{} to a random {C:attention}Joker{} {C:mult}without{} an {C:dark_edition}Edition{}",
				"{C:inactive}Negative excluded{}",
				may.pager(82), 
				"2. {C:mult}Remove{} the {C:dark_edition}Edition{} of another random {C:attention}Joker{} and", 
				"{C:green}increase{} {C:dark_edition}exponent{} applied to {C:may_demiurgic}N{} by {X:dark_edition,C:white}+^#3#{}",
				"{C:inactive}Negative excluded{}"
			},
			may.add_fusion_text('Omniversal Catalyst', 'Multiversum Abstractum'), 
		}
	},
	sub_text = {
		{
			text = {'Art: Pakins'}, 
			colours = {G.C.PURPLE}
		}, 
		{
			text = {'Idea: Pakins'}, 
			colours = {G.C.MONEY}
		}, 
	},
	rarity = 'may_demiurgic',
	atlas = 'placeholder',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 0 },
	config = { extra = { hex_mult = 1, exp = 0.1, exp_gain = 0.02, scale = 0 } },
	misc_badge = {
		colour = SMODS.Gradients.may_col_opalescent,
		text_colour = G.C.WHITE,
		text = {
			'Sly25 Winner',
			'Pakins'
		}
	},
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.e_polychrome
		return { vars = { card.ability.extra.hex_mult, card.ability.extra.exp, card.ability.extra.exp_gain } }
	end,
	cost = 877,
	attributes = {
		'hypermult', 
		'modify_card',
	}, 
	calculate = function(self, card, context)
		if context.after then
			local count = 0
			for k, v in pairs(context.full_hand) do
				if not v.edition then
					G.E_MANAGER:add_event(Event({func = function()
						v:juice_up(0.3, 0.5)
						card:juice_up(0.3, 0.5)
						v:set_edition('e_polychrome', true)
						play_sound('tarot1', 1, 0.7)
					return true end}))
					count = count + 1
				else
					if v.edition.key == 'e_polychrome' then 
						count = count + 1
					end
				end
			end
			
			local j_pool = {}
			for k, v in ipairs(G.jokers.cards) do
				if not v.edition then
					table.insert(j_pool, v)
				else 
					count = count + 1
				end
			end
			if #j_pool ~= 0 then 
				local j_target = pseudorandom_element(j_pool, pseudoseed('may_prism'))
				G.E_MANAGER:add_event(Event({func = function()
					j_target:juice_up(0.3, 0.5)
					card:juice_up(0.3, 0.5)
					j_target:set_edition(SMODS.poll_edition({guaranteed = true, no_negative = true}))
					play_sound('tarot1', 1, 0.7)
				return true end})) 
				count = count + 1
			end
			
			local j_pool2 = {}
			for k, v in pairs(G.jokers.cards) do 
				if v ~= j_target and v.edition and v.edition.key ~= 'e_negative' then 
					table.insert(j_pool2, v)
				end
			end
			if #j_pool2 ~= 0 then
				local j_target2 = pseudorandom_element(j_pool2, pseudoseed('may_spectra_enigmtaicum'))
				G.E_MANAGER:add_event(Event({func = function()
					j_target2:juice_up(0.3, 0.5)
					card:juice_up(0.3, 0.5)
					j_target2:set_edition()
					play_sound('tarot1', 1, 0.7)
				return true end})) 
				SMODS.scale_card(card, {
                	ref_table = card.ability.extra,
                	ref_value = "exp",
					scalar_value = "exp_gain",
					scaling_message = {
						colour = G.C.DARK_EDITION, 
						message = localize('k_upgrade_ex')
					}
            	})
				count = count - 1
			end 
			
			if count ~= 0 and not context.blueprint then
				card.ability.extra.scale = (G.GAME.hands[context.scoring_name].l_mult ^ card.ability.extra.exp) * count
				SMODS.scale_card(card, {
					ref_table = card.ability.extra,
					ref_value = "hex_mult",
					scalar_value = "scale",
					scaling_message = {
						colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_col_huge_operator_alt, 
						text_colour = may.conf.legacy_formatting and G.C.WHITE or SMODS.Gradients.may_hyper_mult,
						message = localize('k_upgrade_ex')
					}
				})
			end
		end
		if (context.joker_main or context.forcetrigger) and card.ability.extra.hex_mult > 1 then
			return {
				hyper_mult = {4, card.ability.extra.hex_mult},
				card = card 
			}
		end
	end
}

SMODS.Joker {
	key = 'chromatyx_galactica',
	loc_txt = {
		name = {'Chromatyx Galactica', '{C:inactive,s:0.5}Omniversal Catalyst + Thesaurus Arcanum{}'}, 
		text = {
			{
				may.hyp(4, 'mult', "^^^^#1#").." Mult", 
				may.pager(80),
				"When a {C:dark_edition}Lucky Card{} is scored:",
				may.pager(80),
				"{C:green}#2# in #3#{} chance to give "..may.hyp(4, 'mult', "^^^^#4#").." Mult and {C:green}increase{}", 
				"unconditional "..may.hyp(4, 'mult', "^^^^Mult").." by "..may.hyp(4, 'mult', "+^^^^#5#"),
				may.pager(80), 
				"{C:green}#6# in #7#{} chance to give "..may.hyp(4, 'chips', "^^^^#8#").." Chips and {C:green}increase{}", 
				"unconditional "..may.hyp(4, 'mult', "^^^^Mult").." by "..may.hyp(4, 'mult', "+^^^^#5#"), 
				may.pager(80),
				"{C:green}Increase{} unconditional "..may.hyp(4, 'mult', "^^^^Mult").." by "..may.hyp(4, 'mult', "+^^^^#9#").." {C:inactive}(guaranteed){}", 
				may.pager(80),
				"After scoring, give played {C:purple}Poker Hand{}", 
				may.hyp(4, 'chips', "+^^^^#10#").." Chips per scoring {C:dark_edition}Lucky Card{}",
				"and create {C:attention}#11#{} {C:dark_edition}Negative{} copies of {C:tarot}The Magician{}"
			}, 
			may.add_fusion_text('Illusion', 'Kaleidoscope'), 
		}
	},
	sub_text = {
		{
			text = {'Idea: Pakins'}, 
			colours = {G.C.MONEY}
		}, 
	},
	rarity = 'may_demiurgic',
	atlas = 'placeholder',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 0 },
	config = { extra = { hex_mult_g = 1, hex_mult_gain1 = 0.2, hex_mult_gain2 = 0.3, hex_mult = 2, hex_chips = 3, hex_chips_h = 0.15, odds1 = 2, odds2 = 3, magics = 3 } },
	misc_badge = {
		colour = SMODS.Gradients.may_col_opalescent,
		text_colour = G.C.WHITE,
		text = {
			'Sly25 Winner',
			'Pakins'
		}
	},
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.m_lucky
		local normal1, odds1 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds1, "Fortuitum Magica")
		local normal2, odds2 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds2, "Fortuitum Magica")
		return { vars = { 
			card.ability.extra.hex_mult_g,
			normal1,
			odds1,
			card.ability.extra.hex_mult, 
			card.ability.extra.hex_mult_gain2, 
			normal2, 
			odds2, 
			card.ability.extra.hex_chips, 
			card.ability.extra.hex_mult_gain1, 
			card.ability.extra.hex_chips_h,
			card.ability.extra.magics, 
		} }
	end,
	cost = 577,
	attributes = {
		'hypermult', 
		'hyperchips', 
		'chance',
	}, 
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then 
			if SMODS.has_enhancement(context.other_card, 'm_lucky') then 
				local ret = { message_card = card }
				if SMODS.pseudorandom_probability(card, "may_fortuitum_magica", 1, card.ability.extra.odds1, "Fortuitum Magica") then
					ret['hyper_mult'] = {4, card.ability.extra.hex_mult} 
					SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "hex_mult_g",
                        scalar_value = "hex_mult_gain2",
						scaling_message = {
                            colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_col_huge_operator_alt, 
						text_colour = may.conf.legacy_formatting and G.C.WHITE or SMODS.Gradients.may_hyper_mult,
							message = localize('k_upgrade_ex')..' (Lucky!)'
						}
                    })
				end 
				if SMODS.pseudorandom_probability(card, "may_fortuitum_magica", 1, card.ability.extra.odds2, "Fortuitum Magica") then
					ret['hyper_chips'] = {4, card.ability.extra.hex_chips} 
					SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "hex_mult_g",
                        scalar_value = "hex_mult_gain2",
						scaling_message = {
                            colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_col_huge_operator_alt, 
						text_colour = may.conf.legacy_formatting and G.C.WHITE or SMODS.Gradients.may_hyper_mult,
							message = localize('k_upgrade_ex')..' (Lucky!)'
						}
                    })
				end 
				SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "hex_mult_g",
                    scalar_value = "hex_mult_gain1",
					scaling_message = {
                        colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_col_huge_operator_alt, 
						text_colour = may.conf.legacy_formatting and G.C.WHITE or SMODS.Gradients.may_hyper_mult,
						message = localize('k_upgrade_ex')
					}
                }) 
				return ret
			end
		end
		if (context.joker_main or context.forcetrigger) and card.ability.extra.hex_mult_g > 1 then
			return {
				hyper_mult = {4, card.ability.extra.hex_mult_g},
				card = card 
			}
		end
		if context.after then 
			local num = 0
			for k, v in pairs(context.scoring_hand) do 
				if SMODS.has_enhancement(v, 'm_lucky') then 
					num = num + 1
				end
			end
			if num > 0 then 
				may.hand_multchips(card, context.scoring_name, false, {4, 1 + card.ability.extra.hex_chips_h * num})
				may.ch()
			end
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				local card2 = SMODS.add_card({ key = 'c_magician' })
				card2:setQty(card.ability.extra.magics)
				card2:set_edition('e_negative')
				card2:juice_up(0.3, 0.5)
				card:juice_up(0.3, 0.5)
				play_sound('timpani')
			return true end})) 
		end
	end
}