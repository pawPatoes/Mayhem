-- Mythic Jokers

SMODS.Joker {
	key = 'wizard_university',
	loc_txt = {
		name = {'Wizard University', "{C:inactive,s:0.5}Mana Orb + Hierarchy{}"},
		text = {
			{
				"Before scoring, add",
				"random {C:dark_edition}Editions{} to all cards {C:attention}held in hand{}",
				"with an {C:dark_edition}Enhancement{} or {C:dark_edition}Seal{}",
				may.pager(),
				"Played {C:attention}cards{} with {C:dark_edition}Editions{} give "..may.hyp(1, 'chips', '^#1#').." Chips", 
				"when scored"
			},
            may.add_fusion_text('Aurora Rave', 'Planet Ibiza'), 
		}
	},
	sub_text = {
		{
			text = {'Art: XZ0204'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	rarity = "may_mythic",
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	pos = { x = 7, y = 3 },
	soul_pos = { x = 8, y = 3 },
	config = { extra = { Echip = 1.25 } },
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.Echip } }
	end,
	cost = 100,
	attributes = {
		'editions', 
		'enhancements', 
		'seals',
		'echips'
	}, 
	calculate = function(self, card, context)
		if context.before and context.cardarea == G.jokers and not context.blueprint then
			local found
			for k, v in ipairs(G.hand.cards) do
				if v.config.center ~= G.P_CENTERS.c_base and not v.edition then
					v:set_edition(poll_edition('may_wizard_university', nil, true, true), false, false)
					found = true
				end
			end
			if found then
				return {
					card = card,
					message = "Editions!",
					colour = G.C.DARK_EDITION
				}
			end
		end
		if context.individual and context.cardarea == G.play then
			if context.other_card.edition then
				return {
					e_chips = card.ability.extra.Echip,
					card = context.other_card,
				} 
			end
		end
		if context.forcetrigger then
			return {
				e_chips = card.ability.extra.Echip,
				card = card,
			}
		end
	end
}

SMODS.Joker {
	key = 'diskus',
	loc_txt = {
		name = {'Diskus', '{C:inactive,s:0.5}man + Wheel of Eternity{}'},
		text = {
			{
				"When {C:attention}Blind{} is {C:attention}selected{},",
				"create {C:attention}#1#{} {C:dark_edition}Negative{} copies of {C:purple}The Wheel of Fortune{}",
				"with {C:mult}0{} {C:money}sell value{}", 
				may.pager(),
				may.hyp(1, 'mult', '+^#2#').." Mult per {C:attention}Joker{} with an {C:dark_edition}Edition{}",
				may.pager(), 
				"{C:inactive}Currently "..may.hyp(1, 'mult', '^#3#').." {C:inactive}Mult{}"
			},
			may.add_fusion_text('Collectionist', 'Diskus Kollectum'),
		},	
	},
	rarity = 'may_mythic',
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	custom_soul_anim = 'diskus_spin',
	pos = { x = 0, y = 0 },
	soul_pos = { x = 1, y = 0 },
	cost = 141,
	config = { extra = { blindcards = 14, Emult = 0.36 } },
	attributes = {
		'wheel',
		'generation', 
		'emult', 
		'editions', 
		'joker', 
	}, 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.c_wheel_of_fortune
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		local num = 1
		if G.jokers then
			for k, v in pairs(G.jokers.cards) do
				if v.edition and v.edition.key then
					num = num + card.ability.extra.Emult
				end
			end
		end
		return { vars = { card.ability.extra.blindcards, card.ability.extra.Emult, num } }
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
		if context.joker_main or context.forcetrigger then
			local num = 1
			for k, v in pairs(G.jokers.cards) do
				if v.edition and v.edition.key then
					num = num + card.ability.extra.Emult
				end
			end 
			if num > 1 then
			    return {
				    e_mult = num,
				    card = card 
			    }
			end
		end
	end
}

SMODS.Joker {
	key = 'bedrock_joker',
	loc_txt = {
		name = {'Bedrock Joker', "{C:inactive,s:0.5}Marble Joker + Granite Joker{}"},
		text = {
			{
				may.hyp(1, 'chips', '^#1#').." Chips",
				may.pager(),
                "When {C:attention}Blind{} is {C:attention}selected{},", 
				"create a {C:dark_edition}Negative{} copy of {C:spectral}Medusa{}",
				may.pager(),
                "After scoring, {C:mult}destroy{} all", 
				"{C:dark_edition}Stone Cards{} {C:attention}held in hand{} and gain", 
				may.hyp(1, 'chips', '+^#2#').." Chips per destroyed card",
			},
            may.add_fusion_text('Stone Joker', 'Bismuth Joker'), 
		}
	},
	sub_text = {
		{
			text = {'Art: Sertinho'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	rarity = "may_mythic",
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	pos = { x = 7, y = 4 },
	soul_pos = { x = 8, y = 4 },
	config = { extra = { Echip = 1, Echip_gain = 0.25, } },
	attributes = {
		'echips', 
		'generation', 
		'destroy_card', 
		'stone', 
		'scaling'
	}, 
	loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_medusa
		return { vars = { card.ability.extra.Echip, tostring(card.ability.extra.Echip_gain) } }
	end,
	cost = 100,
	calculate = function(self, card, context)
		if context.setting_blind then 
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				local card2 = create_card('Spectral', G.consumeables, nil, nil, nil, nil, 'c_may_medusa', 'may_bedrock_joker')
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
        if (context.joker_main or context.forcetrigger) and card.ability.extra.Echip > 1 then
            return {
                e_chips = card.ability.extra.Echip, 
                card = card, 
            }
        end
	end
}

SMODS.Joker {
	key = 'prism',
	loc_txt = {
		name = {'Prism', '{C:inactive,s:0.5}Spectrum + Refraction{}'}, 
		text = {
			{
				may.hyp(1, 'mult', "^#1#").." Mult", 
				may.pager(82),
				"Increases by "..may.hyp(1, 'mult', "+^#2#").." Mult per played {C:dark_edition}Polychrome{} card", 
				"and {C:attention}Joker{} with an {C:dark_edition}Edition{} after scoring", 
				may.pager(82),
				"After scoring, but before {C:green}scaling{} "..may.hyp(1, 'mult', "^Mult")..", apply {C:dark_edition}Polychrome{}", 
				"to all played cards {C:mult}without{} an {C:dark_edition}Edition{} and a random {C:dark_edition}Edition{}", 
				"to a random {C:attention}Joker{} {C:mult}without{} an {C:dark_edition}Edition{}", 
				"{C:inactive}Negative excluded{}"
			},
			may.add_fusion_text('Illusion', 'Kaleidoscope'), 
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
	rarity = 'may_mythic',
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 7, y = 0 },
	soul_pos = { x = 8, y = 0 },
	config = { extra = { e_mult = 1, e_mult_gain = 0.05, scale = 0 } },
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
		return { vars = { card.ability.extra.e_mult, card.ability.extra.e_mult_gain } }
	end,
	cost = 177,
	attributes = {
		'emult', 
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
				card.ability.extra.scale = card.ability.extra.e_mult_gain * count
				SMODS.scale_card(card, {
					ref_table = card.ability.extra,
					ref_value = "e_mult",
					scalar_value = "scale",
					scaling_message = {
						colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_e_mult, 
						message = localize('k_upgrade_ex')
					}
				})
			end
		end
		if (context.joker_main or context.forcetrigger) and card.ability.extra.e_mult > 1 then
			return {
				e_mult = card.ability.extra.e_mult,
				card = card 
			}
		end
	end
}

SMODS.Joker {
	key = 'fortuitum',
	loc_txt = {
		name = {'Fortuitum', '{C:inactive,s:0.5}High Roller + Lucky Cat{}'}, 
		text = {
			{
				may.hyp(1, 'mult', "^#1#").." Mult", 
				may.pager(70),
				"When a {C:dark_edition}Lucky Card{} is scored:",
				may.pager(70),
				"{C:green}#2# in #3#{} chance to give "..may.hyp(1, 'mult', "^#4#").." Mult and {C:green}increase{}", 
				"unconditional "..may.hyp(1, 'mult', "^Mult").." by "..may.hyp(1, 'mult', "+^#5#"),
				may.pager(70), 
				"{C:green}#6# in #7#{} chance to give "..may.hyp(1, 'chips', "^#8#").." Chips and {C:green}increase{}", 
				"unconditional "..may.hyp(1, 'mult', "^Mult").." by "..may.hyp(1, 'mult', "+^#5#"), 
				may.pager(70),
				"{C:green}Increase{} unconditional "..may.hyp(1, 'mult', "^Mult").." by "..may.hyp(1, 'mult', "+^#9#").." {C:inactive}(guaranteed){}", 
			}, 
			may.add_fusion_text('Fairydust', 'Fortuitum Magica'), 
		}
	},
	sub_text = {
		{
			text = {'Idea: Pakins'}, 
			colours = {G.C.MONEY}
		}, 
	},
	rarity = 'may_mythic',
	atlas = 'placeholder',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 0 },
	config = { extra = { e_mult_g = 1, e_mult_gain1 = 0.05, e_mult_gain2 = 0.1, e_mult = 1.5, e_chips = 2, odds1 = 2, odds2 = 4 } },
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
		local normal1, odds1 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds1, "Fortuitum")
		local normal2, odds2 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds2, "Fortuitum")
		return { vars = { 
			card.ability.extra.e_mult_g,
			normal1,
			odds1,
			card.ability.extra.e_mult, 
			card.ability.extra.e_mult_gain2, 
			normal2, 
			odds2, 
			card.ability.extra.e_chips, 
			card.ability.extra.e_mult_gain1
		} }
	end,
	cost = 177,
	attributes = {
		'emult', 
		'echips', 
		'chance',
	}, 
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then 
			if SMODS.has_enhancement(context.other_card, 'm_lucky') then 
				local ret = { message_card = card }
				if SMODS.pseudorandom_probability(card, "may_fortuitum", 1, card.ability.extra.odds1, "Fortuitum") then
					ret['e_mult'] = card.ability.extra.e_mult
					SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "e_mult_g",
                        scalar_value = "e_mult_gain2",
						scaling_message = {
                            colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_e_mult, 
							message = localize('k_upgrade_ex')..' (Lucky!)'
						}
                    })
				end 
				if SMODS.pseudorandom_probability(card, "may_fortuitum", 1, card.ability.extra.odds2, "Fortuitum") then
					ret['e_chips'] = card.ability.extra.e_chips
					SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "e_mult_g",
                        scalar_value = "e_mult_gain2",
						scaling_message = {
                            colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_e_mult, 
							message = localize('k_upgrade_ex')..' (Lucky!)'
						}
                    })
				end 
				SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "e_mult_g",
                    scalar_value = "e_mult_gain1",
					scaling_message = {
                        colour = may.conf.legacy_formatting and G.C.MULT or SMODS.Gradients.may_e_mult, 
						message = localize('k_upgrade_ex')
					}
                }) 
				return ret
			end
		end
		if (context.joker_main or context.forcetrigger) and card.ability.extra.e_mult_g > 1 then
			return {
				e_mult = card.ability.extra.e_mult_g,
				card = card 
			}
		end
	end
}