-- Prismatic Jokers

SMODS.Joker {
	key = 'world_destroyer',
	loc_txt = {
		name = {'World Destroyer', "{C:inactive,s:0.5}Omniversal Catalyst + Intergalactic Tempest{}"},
		text = {
            {
			    may.hyp(3, 'chips', '+^^^#1#').." Chips per {C:attention}held{} {C:planet}Planet Card{}", 
				may.pager(),
                "At the {C:attention}end of round{}, {C:mult}destroys{} all", 
                "held {C:planet}Planet Cards{} and gains "..may.hyp(3, 'chips', '+^^^#2#').." Chips", 
                "per {C:mult}destroyed{} {C:planet}Planet Card{}", 
				may.pager(),
				"{C:inactive}Currently "..may.hyp(3, 'chips', '^^^#3#').." {C:inactive}Chips, will gain "..may.hyp(3, 'chips', '+^^^#4#')
            }, 
            may.add_fusion_text('Zodiac', 'Astral Expunger')
		}
	},
	config = { extra = { EEEchip_gain = 0.5, EEEchip = 1, temp_scale = 0 } },
	pos = { x = 4, y = 15 },
	soul_pos = { x = 5, y = 15 },
	cost = 500,
	rarity = 'may_prismatic',
	unlocked = true,
	discovered = true,
	immutable = true,
	endless = true,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	attributes = {
		'eechips', 
		'planet', 
		'destroy_card', 
		'scaling'
	}, 
    loc_vars = function(self, info_queue, card)
        local amount = 0
        if G.consumeables then
            for k, v in pairs(G.consumeables.cards) do 
                if v:gc().set == 'Planet' then 
                    amount = amount + v:getQty()
                end
            end
        end
        return {vars = { card.ability.extra.EEEchip, card.ability.extra.EEEchip_gain, 1 + (card.ability.extra.EEEchip * amount), card.ability.extra.EEEchip_gain * amount }}
    end,
    calculate = function(self, card, context)
		if context.joker_main or context.forcetrigger then 
            local amount = 0
            for k, v in pairs(G.consumeables.cards) do 
                if v:gc().set == 'Planet' then 
                    amount = amount + v:getQty()
                end 
            end 
            if 1 + (amount * card.ability.extra.EEEchip) > 1 then
			    return {
				    EEEchip_mod = 1 + (amount * card.ability.extra.EEEchip),
				    card = card,			
			    }
            end
		end
		if context.end_of_round and context.cardarea == G.jokers and not context.blueprint then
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
            card.ability.extra.temp_scale = amount * card.ability.extra.EEEchip_gain
            SMODS.scale_card(card, {
				ref_table = card.ability.extra,
				ref_value = "EEEchip",
				scalar_value = "temp_scale",
                scaling_message = {
                    colour = G.C.CHIPS, 
					message = localize('k_upgrade_ex')
				}
			})
		end
	end
}

SMODS.Joker {
	key = 'aurora_rave',
	loc_txt = {
		name = {'Aurora Rave', "{C:inactive,s:0.5}Party Time + Omniversal Catalyst{}"},
		text = {
			{
				"{C:attention}+#5#{} {C:dark_edition}Score Operator{} level when obtained",
				"if {C:dark_edition}Score Operator{} is less than {C:attention}2{}",
				may.pager(),
				"Before scoring, {C:green}#1# in #2#{}",
				"chance to {C:attention}increase{} {C:dark_edition}Score Operator{} level",
				"by {C:attention}#3#{}",
				may.pager(),
				"Only works {C:mult}once{}", 
				may.pager(),
				"{X:may_ee_chips,C:white}^^#4#{} Blind Size",
			},
			may.add_fusion_text('Wizard University', 'Planet Ibiza'),
		}
	},
	sub_text = {
		{
			text = {'Art: Pakins'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	config = { extra = { obtained = 1, odds = 10, mod = 1, blindmult = 2, active = false } },
	rarity = 'may_prismatic',
	atlas = 'joker2',
	blueprint_compat = false,
	demicoloncompat = true,
	endless = true,
	pos = { x = 6, y = 3 },
	soul_pos = { x = 6, y = 4 },
	cost = 600,
	attributes = {
		'chance', 
		'eeblindsize'
	}, 
	loc_vars = function(self, info_queue, card)
		local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Aurora Rave")
		return { vars = { normal, odds, card.ability.extra.mod, card.ability.extra.blindmult, card.ability.extra.obtained } }
	end,
	add_to_deck = function(self, card, from_debuff)
		if not from_debuff then
			if SMODS.Scoring_Calculations[G.GAME.current_scoring_calculation_key or "multiply"].order and SMODS.Scoring_Calculations[G.GAME.current_scoring_calculation_key or "multiply"].order < 2 then 
				change_operator(card.ability.extra.obtained)
			end
		end
	end,
	calculate = function(self, card, context)
		if context.before and context.cardarea == G.jokers and (not card.ability.extra.active) and (not context.blueprint) then
			if SMODS.pseudorandom_probability(card, "may_aurora_rave", 1, card.ability.extra.odds, "Aurora Rave") then
				change_operator(card.ability.extra.mod)
                card.ability.extra.active = true 
				return {
					message = 'Upgraded!',
					card = card
				}
			end
		end
		if context.forcetrigger then
            if not card.ability.extra.active then 
			    change_operator(card.ability.extra.mod)
                card.ability.extra.active = true
			    return {
				    message = 'Upgraded!',
				    card = card
			    }
            end
		end
		if context.setting_blind then
			G.GAME.blind.chips = to_big(G.GAME.blind.chips):arrow(2, card.ability.extra.blindmult):normalize()
			G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
		end
	end
}

SMODS.Joker {
	key = 'acum_universum',
	loc_txt = {
		name = {'Acum Universum', "{C:inactive,s:0.5}Omniversal Catalyst + Acum{}"},
		text = {
			{
				"{C:attention}After hand{} is played, create a {C:dark_edition}Negative{}",
				"copy of {C:spectral}Grim{}",
				may.pager(),
				"Played {C:attention}Aces{} are retriggered {C:attention}#1#{} times",
				"and give "..may.hyp(3, 'mult', '^^^#2#').." Mult",
			},
			may.add_fusion_text('Omniversal Catalyst', 'Acum Multiplexum'),
		}
	},
	config = { extra = { repetitions = 4, eee_mult = 2 } },
	immutable = true,
	rarity = "may_prismatic",
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	endless = true,
	pos = { x = 0, y = 5 },
	soul_pos = { x = 1, y = 5 },
	cost = 555,
	attributes = {
		'ace', 
		'eeemult', 
		'retrigger'
	}, 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.c_grim
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		return { vars = { card.ability.extra.repetitions, card.ability.extra.eee_mult } }
	end,
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.repetition then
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
					eee_mult = card.ability.extra.eee_mult,
					card = card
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
				eee_mult = card.ability.extra.eee_mult,
				card = card,
			}
		end
	end
}

SMODS.Joker {
	key = 'kepler',
	loc_txt = {
		name = {'Kepler', "{C:inactive,s:0.5}Cosmos + Omniversal Catalyst{}"},
		text = {
			{
				"{C:attention}Gives{} the {C:planet}level{} of played {C:purple}Poker Hand{}",
				"as "..may.hyp(3, 'mult', '^^^Mult'),
				"{C:inactive}Max of ^^1e300{}",
			},
			may.add_fusion_text('Omniversal Catalyst', 'Kepler\'s Dream'),
		}
	},
	pos = { x = 2, y = 1 },
	soul_pos = { x = 3, y = 1 },
	cost = 500,
	rarity = 'may_prismatic',
	unlocked = true,
	discovered = true,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	endless = true,
	attributes = {
		'eeemult'
	}, 
    calculate = function(self, card, context)
		if context.joker_main then
			return {
				eee_mult = to_big(math.min(1e300, G.GAME.hands[context.scoring_name].level)),
				card = card,
			}
		end
		if context.forcetrigger then
			return {
				eee_mult = to_big(math.min(1e300, G.GAME.hands[context.scoring_name].level)),
				card = card,
			}
		end
	end
}

SMODS.Joker {
	key = 'diskus_dominus',
	loc_txt = {
		name = {'Diskus Dominus', "{C:inactive,s:0.5}Diskus Kollectum + Collector's Edition{}"},
		text = {
			{
				"When {C:attention}Blind{} is selected,",
				"create {C:attention}#1#{} {C:dark_edition}Negative{} copies of {C:purple}The Wheel of Fortune{}",
				"with {C:mult}0{} {C:money}sell value{}", 
				may.pager(65),
				"{C:attention}Increases{} by {C:attention}#2#{} per {C:attention}card{} in played {C:attention}hand{}",
				may.pager(65),
				may.hyp(3, 'mult', '+^^^#3#').." Mult per {C:attention}Joker{} with an {C:dark_edition}Edition{}",
				may.hyp(3, 'mult', '+^^^#4#').." Mult instead if this {C:attention}Joker{} has an {C:dark_edition}Edition{}",
				may.pager(65), 
				"{C:inactive}Currently "..may.hyp(3, 'mult', '^^^#5#').." {C:inactive}Mult{}"
			},
			may.add_fusion_text('Omniversal Catalyst', 'Diskus Distruktum'),
		}
	},
	rarity = 'may_prismatic',
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	custom_soul_anim = 'diskus_spin',
	pos = { x = 4, y = 12 },
	soul_pos = { x = 5, y = 12 },
	cost = 500,
	config = { extra = { blindcards = 40, cards_gain = 10, EEEmult = 14, EEEmult_alt = 42 } },
	attributes = {
		'generation', 
		'wheel', 
		'scaling', 
		'editions', 
		'joker', 
		'eeemult',
	}, 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.c_wheel_of_fortune
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		local num = 1
		if G.jokers then
			for k, v in pairs(G.jokers.cards) do
				if v.edition and v.edition.key then
					if card.edition then
						num = num + card.ability.extra.EEEmult_alt
					else
					    num = num + card.ability.extra.EEEmult
					end
				end
			end
		end
		return { vars = { card.ability.extra.blindcards, card.ability.extra.cards_gain, card.ability.extra.EEEmult, card.ability.extra.EEEmult_alt, num} }
	end,
	calculate = function(self, card, context)
		if context.before and not context.blueprint then
			card.ability.extra.blindcards = card.ability.extra.blindcards + (card.ability.extra.cards_gain * #G.play.cards)
			return {
				message = 'Upgraded!',
				card = card
			}
		end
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
		if context.joker_main or context.forcetrigger then
			local num = 1
			for k, v in pairs(G.jokers.cards) do
				if v.edition and v.edition.key then
					if card.edition then
						num = num + card.ability.extra.EEEmult_alt
					else
					    num = num + card.ability.extra.EEEmult
					end
				end
			end
			if num > 1 then
			    return {
				    eee_mult = num,
				    card = card 
			    }
			end
		end
	end
}

SMODS.Joker {
	key = 'eternity_stone',
	loc_txt = {
		name = {'Eternity Stone', "{C:inactive,s:0.5}Bismuth Joker + Cement Joker{}"},
		text = {
			{
				may.hyp(3, 'chips', '^^^#1#').." Chips",
				may.pager(),
                "When {C:attention}Blind{} is {C:attention}selected{},", 
				"create a {C:dark_edition}Negative{} copy of {C:spectral}Medusa{} and {C:planet}Hi'iaka{}",
				may.pager(),
                "After scoring, {C:mult}destroy{} all", 
				"{C:dark_edition}Stone Cards{} {C:attention}held in hand{} and gain", 
				may.hyp(3, 'chips', '+^^^#2#').." Chips per destroyed card",
				may.pager(), 
				"Played {C:dark_edition}Stone Cards{} increase", 
				may.hyp(3, 'chips', '^^^Chips').." gain by "..may.hyp(3, 'chips', '+^^^#3#').." before scoring",
				may.pager(),
				"{C:planet}Hi'iaka{} {C:green}no longer{} {C:mult}destroys{} cards", 
				"and gives this Joker's "..may.hyp(3, 'chips', '^^^Chips'),
			},
            may.add_fusion_text('Omniversal Catalyst', 'Rock of Paramountcy'),
		}
	},
	sub_text = {
		{
			text = {'Art: XZ0204'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	rarity = "may_prismatic",
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	pos = { x = 3, y = 8 },
	soul_pos = { x = 4, y = 8 },
	config = { extra = { EEEchip = 1, EEEchip_gain = 0.5, EEEchip_gain2 = 0.1, } },
	loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_medusa
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_hiiaka
		return { vars = { card.ability.extra.EEEchip, card.ability.extra.EEEchip_gain, card.ability.extra.EEEchip_gain2 } }
	end,
	cost = 550,
	attributes = {
		'eeechips', 
		'generation', 
		'destroy_card', 
		'stone', 
		'scaling'
	},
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
                eee_chips = card.ability.extra.EEEchip, 
                card = card, 
            }
        end
		if context.using_consumeable and context.consumeable:gc().key == 'c_may_hiiaka' then 
            may.hand_multchips_all(context.consumeable, nil, nil, {3, card.ability.extra.EEEchip})
        end
	end
}

SMODS.Joker {
	key = 'spectra_enigmaticum',
	loc_txt = {
		name = {'Spectra Enigmaticum', '{C:inactive,s:0.5}Kaleidoscope + Achromatopsia{}'}, 
		text = {
			{
				may.hyp(3, 'mult', "^^^#1#").." Mult", 
				may.pager(82),
				"Increases by "..may.hyp(3, 'mult', "+^^^N").." Mult per played {C:dark_edition}Polychrome{} card", 
				"and {C:attention}Joker{} with an {C:dark_edition}Edition{} after scoring,", 
				"where {C:may_demiurgic}N{} is the {C:may_demiurgic}Level{} {C:mult}Mult{} of the played {C:purple}Poker Hand{} {X:dark_edition,C:white}^#2#{}", 
				may.pager(82),
				"After scoring, but before {C:green}scaling{} "..may.hyp(3, 'mult', "^^^Mult")..":", 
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
	rarity = 'may_prismatic',
	atlas = 'placeholder',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 0 },
	config = { extra = { eee_mult = 1, exp = 0.1, exp_gain = 0.01, scale = 0 } },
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
		return { vars = { card.ability.extra.eee_mult, card.ability.extra.exp, card.ability.extra.exp_gain } }
	end,
	cost = 577,
	attributes = {
		'eeemult', 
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
					ref_value = "eee_mult",
					scalar_value = "scale",
					scaling_message = {
						colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_eee_mult_bg, 
						text_colour = may.conf.legacy_formatting and G.C.WHITE or SMODS.Gradients.may_eee_mult,
						message = localize('k_upgrade_ex')
					}
				})
			end
		end 
		if (context.joker_main or context.forcetrigger) and card.ability.extra.eee_mult > 1 then
			return {
				eee_mult = card.ability.extra.eee_mult,
				card = card 
			}
		end
	end
}

SMODS.Joker {
	key = 'thesaurus_arcanum',
	loc_txt = {
		name = {'Thesaurus Arcanum', '{C:inactive,s:0.5}Fortuitum Magica + Cartomancer{}'}, 
		text = {
			{
				may.hyp(3, 'mult', "^^^#1#").." Mult", 
				may.pager(80),
				"When a {C:dark_edition}Lucky Card{} is scored:",
				may.pager(80),
				"{C:green}#2# in #3#{} chance to give "..may.hyp(3, 'mult', "^^^#4#").." Mult and {C:green}increase{}", 
				"unconditional "..may.hyp(3, 'mult', "^^^Mult").." by "..may.hyp(3, 'mult', "+^^^#5#"),
				may.pager(80), 
				"{C:green}#6# in #7#{} chance to give "..may.hyp(3, 'chips', "^^^#8#").." Chips and {C:green}increase{}", 
				"unconditional "..may.hyp(3, 'mult', "^^^Mult").." by "..may.hyp(3, 'mult', "+^^^#5#"), 
				may.pager(80),
				"{C:green}Increase{} unconditional "..may.hyp(3, 'mult', "^^^Mult").." by "..may.hyp(3, 'mult', "+^^^#9#").." {C:inactive}(guaranteed){}", 
				may.pager(80),
				"After scoring, give played {C:purple}Poker Hand{}", 
				may.hyp(3, 'chips', "+^^^#10#").." Chips per scoring {C:dark_edition}Lucky Card{}",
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
	rarity = 'may_prismatic',
	atlas = 'placeholder',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 0 },
	config = { extra = { eee_mult_g = 1, eee_mult_gain1 = 0.4, eee_mult_gain2 = 0.8, eee_mult = 6, eee_chips = 8, eee_chips_h = 0.4, odds1 = 2, odds2 = 4, magics = 2 } },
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
			card.ability.extra.eee_mult_g,
			normal1,
			odds1,
			card.ability.extra.eee_mult, 
			card.ability.extra.eee_mult_gain2, 
			normal2, 
			odds2, 
			card.ability.extra.eee_chips, 
			card.ability.extra.eee_mult_gain1, 
			card.ability.extra.eee_chips_h,
			card.ability.extra.magics, 
		} }
	end,
	cost = 577,
	attributes = {
		'eeemult', 
		'eeechips', 
		'chance',
	}, 
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then 
			if SMODS.has_enhancement(context.other_card, 'm_lucky') then 
				local ret = { message_card = card }
				if SMODS.pseudorandom_probability(card, "may_fortuitum_magica", 1, card.ability.extra.odds1, "Fortuitum Magica") then
					ret['eee_mult'] = card.ability.extra.eee_mult
					SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "eee_mult_g",
                        scalar_value = "eee_mult_gain2",
						scaling_message = {
                            colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_eee_mult_bg, 
							message = localize('k_upgrade_ex')..' (Lucky!)'
						}
                    })
				end 
				if SMODS.pseudorandom_probability(card, "may_fortuitum_magica", 1, card.ability.extra.odds2, "Fortuitum Magica") then
					ret['eee_chips'] = card.ability.extra.eee_chips
					SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "eee_mult_g",
                        scalar_value = "eee_mult_gain2",
						scaling_message = {
                            colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_eee_mult_bg, 
							message = localize('k_upgrade_ex')..' (Lucky!)'
						}
                    })
				end 
				SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "eee_mult_g",
                    scalar_value = "eee_mult_gain1",
					scaling_message = {
                        colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_eee_mult_bg, 
						message = localize('k_upgrade_ex')
					}
                }) 
				return ret
			end
		end
		if (context.joker_main or context.forcetrigger) and card.ability.extra.eee_mult_g > 1 then
			return {
				eee_mult = card.ability.extra.eee_mult_g,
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
				may.hand_multchips(card, context.scoring_name, false, {3, 1 + card.ability.extra.eee_chips_h * num})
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