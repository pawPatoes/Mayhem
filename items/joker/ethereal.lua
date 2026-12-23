-- Ethereal Jokers

SMODS.Joker {
	key = 'party_time',
	loc_txt = {
		name = {'Party Time', "{C:inactive,s:0.5}Daredevil + Omniversal Catalyst{}"},
		text = {
			{
				"After hand is played, {C:green}#1# in #2#{}",
				"chance to {C:attention}increase{} {C:dark_edition}Score Operator{} level",
				"by {C:attention}#3#{}",
				may.pager(),
				"Only works {C:mult}once{}", 
				may.pager(),
				"{X:attention,C:white}X#4#{} Blind Size",
			},
			may.add_fusion_text('Omniversal Catalyst', 'Aurora Rave'),
		}
	},
	sub_text = {
		{
			text = {'Art: Pakins'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	config = { extra = { odds = 15, mod = 2, blindmult = 200, active = false } },
	rarity = 'may_ethereal',
	atlas = 'joker1',
	blueprint_compat = false,
	demicoloncompat = true,
	endless = true,
	pos = { x = 3, y = 3 },
	soul_pos = { x = 2, y = 3 },
	cost = 300,
	attributes = {
		'chance', 
		'xblindsize'
	}, 
	loc_vars = function(self, info_queue, card)
		local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Party Time")
		return { vars = { normal, odds, card.ability.extra.mod, card.ability.extra.blindmult } }
	end,
	calculate = function(self, card, context)
		if context.after and context.cardarea == G.jokers and not context.blueprint then
			if SMODS.pseudorandom_probability(card, "may_party_time", 1, card.ability.extra.odds, "Party Time") then
				if not card.ability.extra.active then
					card.ability.extra.active = true
					change_operator(card.ability.extra.mod)
					return {
						message = 'Upgraded!',
						card = card
					}
				end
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
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
				G.GAME.blind.chips = to_big(G.GAME.blind.chips):mul(card.ability.extra.blindmult)
				G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
			return true end}))
		end
	end
}

SMODS.Joker {
	key = 'acum',
	loc_txt = {
		name = {'Acum', "{C:inactive,s:0.5}Omniversal Catalyst + AAAA{}"},
		text = {
			{
				"{C:attention}After hand{} is played, create a {C:dark_edition}Negative{}",
				"copy of {C:spectral}Grim{}",
				may.pager(),
				"Played {C:attention}Aces{} are retriggered {C:attention}#1#{} times",
				"and give "..may.hyp(2, 'mult', '^^#2#').." Mult",
			},
			may.add_fusion_text('Omniversal Catalyst', 'Acum Universum'),
		}
	},
	config = { extra = { repetitions = 4, ee_mult = 2 } },
	rarity = "may_ethereal",
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	endless = true,
	atlas = 'joker1',
	pos = { x = 5, y = 5 },
	soul_pos = { x = 0, y = 6 },
	cost = 444,
	attributes = {
		'generation', 
		'ace', 
		'eemult', 
		'retrigger'
	}, 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.c_grim
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		return { vars = { card.ability.extra.repetitions, card.ability.extra.ee_mult } }
	end,
	calculate = function(self, card, context)
		if (context.cardarea == G.play and context.repetition) or (context.blueprint and context.cardarea == G.play and context.repetition) and not context.repetition_only then
			if context.other_card:get_id() == 14 then
				return {
					message = 'Again!',
					repetitions = card.ability.extra.repetitions,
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
		if (context.individual and context.cardarea == G.play) or (context.individual and context.cardarea == G.play and context.blueprint) then
			if context.other_card:get_id() == 14 then	
				return {
					ee_mult = card.ability.extra.ee_mult,
					card = context.other_card,
				}
			end
		end
		if context.forcetrigger then
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
				card:juice_up(0.3, 0.5)
				local grim = create_card('Spectral', G.consumeables, nil, nil, nil, nil, 'c_grim', nil)
				grim:set_edition({negative = true}, true)
				grim:set_cost()
				grim:add_to_deck()
				G.consumeables:emplace(grim)
			return true end}))
		end
	end
}

SMODS.Joker {
	key = 'intergalactic_tempest',
	loc_txt = {
		name = {'Intergalactic Tempest', "{C:inactive,s:0.5}Omniversal Catalyst + Destroyer{}"},
		text = {
			{
				may.hyp(2, 'chips', '+^^#1#').." Chips per {C:attention}held{} {C:planet}Planet Card{}", 
				may.pager(),
                "At the {C:attention}end of round{}, {C:mult}destroys{} all", 
                "held {C:planet}Planet Cards{} and gains "..may.hyp(2, 'chips', '+^^#2#').." Chips", 
                "per {C:mult}destroyed{} {C:planet}Planet Card{}", 
				may.pager(),
				"{C:inactive}Currently "..may.hyp(2, 'chips', '^^#3#').." {C:inactive}Chips, will gain "..may.hyp(2, 'chips', '+^^#4#')
			},
			may.add_fusion_text('Omniversal Catalyst', 'World Destroyer'),
		}
	},
	config = { extra = { EEchip_gain = 3, EEchip = 1, temp_scale = 0} },
	pos = { x = 2, y = 4 },
	soul_pos = { x = 3, y = 4 },
	cost = 300,
	rarity = 'may_ethereal',
	unlocked = true,
	immutable = true,
	discovered = true,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	endless = true,
	attributes = {
		'eechips', 
		'planet', 
		'destroy_card', 
		'scaling'
	}, 
    loc_vars = function(self, info_queue, card)
		may.fuse_tip(info_queue, 'world_destroyer', { may.ctu('Planet') })
        local amount = 0
        if G.consumeables then
            for k, v in pairs(G.consumeables.cards) do 
                if v:gc().set == 'Planet' then 
                    amount = amount + v:getQty()
                end
            end
        end
        return {vars = { card.ability.extra.EEchip, card.ability.extra.EEchip_gain, 1 + (card.ability.extra.EEchip * amount), card.ability.extra.EEchip_gain * amount }}
    end,
    calculate = function(self, card, context)
		if context.joker_main or context.forcetrigger then 
            local amount = 0
            for k, v in pairs(G.consumeables.cards) do 
                if v:gc().set == 'Planet' then 
                    amount = amount + v:getQty()
                end 
            end 
            if 1 + (amount * card.ability.extra.EEchip) > 1 then
			    return {
				    ee_chips = 1 + (amount * card.ability.extra.EEchip),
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
            card.ability.extra.temp_scale = amount * card.ability.extra.EEchip_gain
            SMODS.scale_card(card, {
				ref_table = card.ability.extra,
				ref_value = "EEchip",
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
	key = 'cosmos',
	loc_txt = {
		name = {'Cosmos', "{C:inactive,s:0.5}Omniversal Catalyst + Nebula{}"},
		text = {
			{
				"{C:attention}Gives{} the {C:planet}level{} of played {C:purple}Poker Hand{}",
				"as "..may.hyp(2, 'mult', '^^Mult'), 
				"{C:inactive}Max of ^^1e300{}",
			},
			may.add_fusion_text('Omniversal Catalyst', 'Kepler'),
		}
	},
	pos = { x = 5, y = 6 },
	soul_pos = { x = 0, y = 7 },
	cost = 300,
	rarity = 'may_ethereal',
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	endless = true,
	attributes = {
		'eemult'
	}, 
    calculate = function(self, card, context)
		if context.joker_main then
			return {
				ee_mult = to_big(math.min(1e300, G.GAME.hands[context.scoring_name].level)),
				card = card,
			}
		end
		if context.forcetrigger then
			return {
				ee_mult = to_big(math.min(1e300, G.GAME.hands[context.scoring_name].level)),
				card = card, 
			}
		end
	end
}

SMODS.Joker {
	key = 'diskus_kollectum',
	loc_txt = {
		name = {'Diskus Kollectum', "{C:inactive,s:0.5}Diskus + Collectionist{}"},
		text = {
			{
				"When {C:attention}Blind{} is {C:attention}selected{},",
				"create {C:attention}#1#{} {C:dark_edition}Negative{} copies of {C:purple}The Wheel of Fortune{}",
				"with {C:mult}0{} {C:money}sell value{}", 
				may.pager(60),
				"{C:attention}Increases{} by {C:attention}#2#{} before scoring",
				may.pager(60),
				may.hyp(2, 'mult', '+^^#3#').." Mult per {C:attention}Joker{} with an {C:dark_edition}Edition{}",
				may.pager(60), 
				"{C:inactive}Currently "..may.hyp(2, 'mult', '+^^#4#').." {C:inactive}Mult{}"
			},
			may.add_fusion_text('Collector\'s Edition', 'Diskus Dominus'),
		}
	},
	rarity = 'may_ethereal',
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	custom_soul_anim = 'diskus_spin',
	pos = { x = 3, y = 12 },
	soul_pos = { x = 0, y = 13 },
	cost = 314,
	config = { extra = { blindcards = 20, cards_gain = 5, EEmult = 14, } },
	attributes = {
		'generation', 
		'wheel', 
		'scaling', 
		'editions', 
		'joker', 
		'eemult',
	}, 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.c_wheel_of_fortune
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		local num = 1
		if G.jokers then
			for k, v in pairs(G.jokers.cards) do
				if v.edition and v.edition.key then
					num = num + card.ability.extra.EEmult
				end
			end
		end
		return { vars = { card.ability.extra.blindcards, card.ability.extra.cards_gain, card.ability.extra.EEmult, num } }
	end,
	calculate = function(self, card, context)
		if context.before and not context.blueprint then
			card.ability.extra.blindcards = card.ability.extra.blindcards + card.ability.extra.cards_gain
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
					num = num + card.ability.extra.EEmult
				end
			end 
			if num > 1 then
			    return {
				    ee_mult = num,
				    card = card 
			    }
			end
		end
	end
}

SMODS.Joker {
	key = 'bismuth_joker',
	loc_txt = {
		name = {'Bismuth Joker', "{C:inactive,s:0.5}Bedrock Joker + Stone Joker{}"},
		text = {
			{
				may.hyp(2, 'chips', '^^#1#').." Chips",
				may.pager(),
                "When {C:attention}Blind{} is selected,", 
				"create a {C:dark_edition}Negative{} copy of {C:spectral}Medusa{}",
				may.pager(),
                "After scoring, {C:mult}destroy{} all", 
				"{C:dark_edition}Stone Cards{} {C:attention}held in hand{} and gain", 
				may.hyp(2, 'chips', '+^^#2#').." Chips per destroyed card",
				may.pager(), 
				"Played {C:dark_edition}Stone Cards{} increase", 
				may.hyp(2, 'chips', '^^Chips').." gain by "..may.hyp(2, 'chips', '+^^#3#').." before scoring",
			},
            may.add_fusion_text('Cement Joker', 'Eternity Stone'), 
		}
	},
	sub_text = {
		{
			text = {'Art: zikir8'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	rarity = "may_ethereal",
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	pos = { x = 9, y = 3 },
	soul_pos = { x = 10, y = 3 }, 
	config = { extra = { EEchip = 1, EEchip_gain = 2, EEchip_gain2 = 0.5, } },
	loc_vars = function(self, info_queue, card)
		may.fuse_tip(info_queue, 'stones', { (G.GAME.may_stones_destroyed or 0) })
        info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_medusa
		return { vars = { card.ability.extra.EEchip, card.ability.extra.EEchip_gain, card.ability.extra.EEchip_gain2 } }
	end,
	cost = 350,
	attributes = {
		'eechips', 
		'generation', 
		'destroy_card', 
		'stone', 
		'scaling'
	}, 
	calculate = function(self, card, context)
		if context.setting_blind then 
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				local card2 = create_card('Spectral', G.consumeables, nil, nil, nil, nil, 'c_may_medusa', 'may_bismuth_joker')
			    card2:set_edition({negative = true}, false, false)
			    G.consumeables:emplace(card2)
			    card2:add_to_deck()
			return true end})) 
		end
        if context.after and not context.blueprint then 
            for k, v in pairs(G.hand.cards) do
                if SMODS.has_enhancement(v, 'm_stone') then 
                    SMODS.destroy_cards(v)
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "Echip",
                        scalar_value = "Echip_gain",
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
                        ref_value = "EEchip_gain",
                        scalar_value = "EEchip_gain2",
						scaling_message = {
                            colour = G.C.CHIPS, 
							message = localize('k_upgrade_ex')
						}
                    })
                end 
            end
		end
        if (context.joker_main or context.forcetrigger) and card.ability.extra.EEchip > 1 then
            return {
                ee_chips = card.ability.extra.EEchip, 
                card = card, 
            }
        end
	end
}

SMODS.Joker {
	key = 'kaleidoscope',
	loc_txt = {
		name = {'Kaleidoscope', '{C:inactive,s:0.5}Prism + Illusion{}'}, 
		text = {
			{
				may.hyp(2, 'mult', "^^#1#").." Mult", 
				may.pager(82),
				"Increases by "..may.hyp(2, 'mult', "+^^N").." Mult per played {C:dark_edition}Polychrome{} card", 
				"and {C:attention}Joker{} with an {C:dark_edition}Edition{} after scoring,", 
				"where {C:may_demiurgic}N{} is the {C:may_demiurgic}Level{} {C:mult}Mult{} of the played {C:purple}Poker Hand{} {X:dark_edition,C:white}^#2#{}", 
				may.pager(82),
				"After scoring, but before {C:green}scaling{} "..may.hyp(2, 'mult', "^^Mult")..", apply {C:dark_edition}Polychrome{}", 
				"to all played cards {C:mult}without{} an {C:dark_edition}Edition{} and a random {C:dark_edition}Edition{}", 
				"to a random {C:attention}Joker{} {C:mult}without{} an {C:dark_edition}Edition{}", 
				"{C:inactive}Negative excluded{}"
			},
			may.add_fusion_text('Achromatopsia', 'Spectra Enigmaticum'), 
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
	rarity = 'may_ethereal',
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 7, y = 5 },
	soul_pos = { x = 8, y = 5 },
	config = { extra = { ee_mult = 1, exp = 0.1, scale = 0 } },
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
		return { vars = { card.ability.extra.ee_mult, card.ability.extra.exp } }
	end,
	cost = 377,
	attributes = {
		'eemult', 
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
			
			if count ~= 0 and not context.blueprint then
				card.ability.extra.scale = (G.GAME.hands[context.scoring_name].l_mult ^ card.ability.extra.exp) * count
				SMODS.scale_card(card, {
					ref_table = card.ability.extra,
					ref_value = "ee_mult",
					scalar_value = "scale",
					scaling_message = {
						colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_ee_mult_bg, 
						text_colour = may.conf.legacy_formatting and G.C.WHITE or SMODS.Gradients.may_ee_mult,
						message = localize('k_upgrade_ex')
					}
				})
			end
		end 
		if (context.joker_main or context.forcetrigger) and card.ability.extra.ee_mult > 1 then
			return {
				ee_mult = card.ability.extra.ee_mult,
				card = card 
			}
		end
	end
}

SMODS.Joker {
	key = 'fortuitum_magica',
	loc_txt = {
		name = {'Fortuitum Magica', '{C:inactive,s:0.5}Fortuitum + Fairydust{}'}, 
		text = {
			{
				may.hyp(2, 'mult', "^^#1#").." Mult", 
				may.pager(80),
				"When a {C:dark_edition}Lucky Card{} is scored:",
				may.pager(80),
				"{C:green}#2# in #3#{} chance to give "..may.hyp(2, 'mult', "^^#4#").." Mult and {C:green}increase{}", 
				"unconditional "..may.hyp(2, 'mult', "^^Mult").." by "..may.hyp(2, 'mult', "+^^#5#"),
				may.pager(80), 
				"{C:green}#6# in #7#{} chance to give "..may.hyp(2, 'chips', "^^#8#").." Chips and {C:green}increase{}", 
				"unconditional "..may.hyp(2, 'mult', "^^Mult").." by "..may.hyp(2, 'mult', "+^^#5#"), 
				may.pager(80),
				"{C:green}Increase{} unconditional "..may.hyp(2, 'mult', "^^Mult").." by "..may.hyp(2, 'mult', "+^^#9#").." {C:inactive}(guaranteed){}", 
				may.pager(80),
				"After scoring, give played {C:purple}Poker Hand{}", 
				may.hyp(2, 'chips', "+^^#10#").." Chips per scoring {C:dark_edition}Lucky Card{}"
			}, 
			may.add_fusion_text('Cartomancer', 'Thesaurus Arcanum'), 
		}
	},
	sub_text = {
		{
			text = {'Idea: Pakins'}, 
			colours = {G.C.MONEY}
		}, 
	},
	rarity = 'may_ethereal',
	atlas = 'placeholder',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 0 },
	config = { extra = { ee_mult_g = 1, ee_mult_gain1 = 0.2, ee_mult_gain2 = 0.4, ee_mult = 6, ee_chips = 8, ee_chips_h = 0.4, odds1 = 2, odds2 = 4 } },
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
			card.ability.extra.ee_mult_g,
			normal1,
			odds1,
			card.ability.extra.ee_mult, 
			card.ability.extra.ee_mult_gain2, 
			normal2, 
			odds2, 
			card.ability.extra.ee_chips, 
			card.ability.extra.ee_mult_gain1, 
			card.ability.extra.ee_chips_h
		} }
	end,
	cost = 377,
	attributes = {
		'eemult', 
		'eechips', 
		'chance',
	}, 
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then 
			if SMODS.has_enhancement(context.other_card, 'm_lucky') then 
				local ret = { message_card = card }
				if SMODS.pseudorandom_probability(card, "may_fortuitum_magica", 1, card.ability.extra.odds1, "Fortuitum Magica") then
					ret['ee_mult'] = card.ability.extra.ee_mult
					SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "ee_mult_g",
                        scalar_value = "ee_mult_gain2",
						scaling_message = {
                            colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_ee_mult_bg, 
							message = localize('k_upgrade_ex')..' (Lucky!)'
						}
                    })
				end 
				if SMODS.pseudorandom_probability(card, "may_fortuitum_magica", 1, card.ability.extra.odds2, "Fortuitum Magica") then
					ret['ee_chips'] = card.ability.extra.ee_chips
					SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "ee_mult_g",
                        scalar_value = "ee_mult_gain2",
						scaling_message = {
                            colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_ee_mult_bg, 
							message = localize('k_upgrade_ex')..' (Lucky!)'
						}
                    })
				end 
				SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "ee_mult_g",
                    scalar_value = "ee_mult_gain1",
					scaling_message = {
                        colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_ee_mult_bg, 
						message = localize('k_upgrade_ex')
					}
                }) 
				return ret
			end
		end
		if (context.joker_main or context.forcetrigger) and card.ability.extra.ee_mult_g > 1 then
			return {
				ee_mult = card.ability.extra.ee_mult_g,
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
				may.hand_multchips(card, context.scoring_name, false, {2, 1 + card.ability.extra.ee_chips_h * num})
				may.ch()
			end
		end
	end
}