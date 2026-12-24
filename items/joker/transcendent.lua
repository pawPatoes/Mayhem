-- Transcendent Jokers

SMODS.Joker {
	key = 'as_ultimatum',
	loc_txt = {
		name = {'{C:dark_edition,s:1.2,E:may_transcendent_name}As Ultimatum{}', "{C:inactive,s:0.5}Acum Multiplexum + Kepler's Dream{}"},
		text = {
			"Played {C:attention}Aces{} give "..may.hyp(4, 'multchips', '#1#X').." Chips & Mult",
			"and are retriggered {C:attention}#2#{} times",
			may.pager(),
			"{C:planet}X{} is equal to played {C:purple}Poker Hand{} {C:planet}level{}",
			may.pager(),
			"{C:attention}After scoring{}, {C:green}increase{} {C:dark_edition}hyperoperator{} by the",
			"number of {C:attention}Aces{} in played hand",
			may.pager(),
			"When {C:attention}Blind{} is {C:attention}selected{},", 
			"turn all cards in full deck into {C:attention}Aces{}",
		}
	},
	config = { extra = { arrow = 4, repetitions = 11 } },
	rarity = "may_transcendent",
	atlas = 'joker1',
	blueprint_compat = false,
	demicoloncompat = false,
	immutable = true,
	endless = true,
	pos = { x = 0, y = 4 },
	soul_pos = { x = 1, y = 4 },
	cost = 5555,
    set_card_type_badge = may.transcendent_badge,
	attributes = {
		'ace', 
		'hypermult', 
		'hyperchips', 
		'retrigger', 
		'scaling'
	}, 
	loc_vars = function(self, info_queue, card)
        return { vars = { '{'..card.ability.extra.arrow..'}', card.ability.extra.repetitions } }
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
					hyper_mult = {math.ceil(card.ability.extra.arrow), G.GAME.hands[context.scoring_name].level},
					hyper_chips = {math.ceil(card.ability.extra.arrow), G.GAME.hands[context.scoring_name].level},
					card = card,
				}
			end
		end
		if context.setting_blind and not context.blueprint then
			G.E_MANAGER:add_event(Event({func = function()
                for _, card in ipairs(G.playing_cards) do
					assert(SMODS.change_base(card, nil, "Ace"))
				end
			return true end}))
			return {
				message = "ACVM",
				colour = G.C.DARK_EDITION,
			}
		end
		if context.after and not context.blueprint then
			local num = 0
			for k, v in pairs(G.play.cards) do
				if v:get_id() == 14 then
					num = num + 1
				end
			end
			if num ~= 0 then
				card.ability.extra.arrow = card.ability.extra.arrow + num
				return {
					message = 'Upgraded!',
					colour = G.C.DARK_EDITION,
					card = card,
					sound = 'may_hyperoperator',
				}
			end
		end
		if context.forcetrigger then
			G.E_MANAGER:add_event(Event({func = function()
                for _, card in ipairs(G.playing_cards) do
					assert(SMODS.change_base(card, nil, "Ace"))
				end
			return true end}))
			return {
				message = "ACVM",
				colour = G.C.DARK_EDITION,
			}
		end
	end
}

SMODS.Joker {
	key = 'rondo_discoteca',
	loc_txt = {
		name = {'{C:dark_edition,s:1.2,E:may_transcendent_name}Rondo Discoteca{}', "{C:inactive,s:0.5}Diskus Distruktum + Planet Ibiza{}"},
		text = {
			{
			    "{C:attention}+#1#{} {C:dark_edition}Score Operator{} level when {C:attention}obtained{}", 
			    may.pager(98),
			    "When {C:attention}Blind{} is {C:attention}selected{}, create {C:attention}#2#{} {C:dark_edition}Negative{} copies of {C:tarot}The Wheel of Fortune{}", 
			    may.pager(98),
			    "Using {C:tarot}The Wheel of Fortune{} applies random {C:dark_edition}Editions{} to all cards {C:attention}held in hand{}", 
			    may.pager(98),
			    may.hyp(4, 'chips', '+#3#').." Chips per card {C:attention}held in hand{} with an {C:dark_edition}Edition{}, where {C:attention}N{} is {C:dark_edition}Score Operator{}", 
			    "level and {C:attention}X{} is the number of held copies of {C:tarot}The Wheel of Fortune{}", 
				may.pager(98),
			    "{C:attention}After scoring{}, {C:green}increase{} {C:dark_edition}Score Operator{} level by the",
				"{C:attention}number{} of played cards with an {C:dark_edition}Edition{}", 
			    may.pager(98),
				"{C:inactive}#3# is currently #8#, will give "..may.hyp(4, 'chips', '#9#').." {C:inactive}Chips{}",
			},
		}
	},
	sub_text = {
		{
			text = {'Art: Pakins'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	config = { extra = { obtained = 2, wheels = 1120, mod = 4, req_wheels = 14, used_wheels = 0 } },
	rarity = "may_transcendent",
	atlas = 'joker2',
	blueprint_compat = false,
	demicoloncompat = false,
	immutable = true,
	endless = true,
	custom_soul_anim = 'diskus_spin_fast',
	pos = { x = 0, y = 5 },
	soul_pos = { x = 1, y = 5 },
	cost = 5e3,
    set_card_type_badge = may.transcendent_badge,
	attributes = {
		'generation', 
		'wheel', 
		'editions', 
		'hyperchips',
	}, 
	loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.c_wheel_of_fortune
        info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
        local amount = 0
        local op = SMODS.Scoring_Calculations[G.GAME.current_scoring_calculation_key or "multiply"].order
		if (G.GAME.current_scoring_calculation_key or '') == 'talisman_hyper' then
			op = G.GAME.hyper_operator or 2
		end
        if G.consumeables then 
            for k, v in pairs(G.consumeables.cards) do
                if v:gc().key == 'c_wheel_of_fortune' then 
                    amount = amount + v:getQty()
                end 
            end
        end
		local num = 0
		if G.hand then
			for k, v in pairs(G.hand.cards) do
				if v.edition and v.edition.key then
					num = num + amount
				end
			end
		end
        local normal, odds = SMODS.get_probability_vars(card, 1, 3, "Rondo Discoteca")
        return { vars = { 
			card.ability.extra.obtained,
			card.ability.extra.wheels,
			"{N + 1}X",
			normal,
			odds,
			card.ability.extra.mod,
			'EL PLACEHOLDER',
			"{"..(op + 1).."}"..amount,
			"{"..(op + 1).."}"..num,
			card.ability.extra.req_wheels,
			card.ability.extra.req_wheels - card.ability.extra.used_wheels
		} }
    end,
    add_to_deck = function(self, card, from_debuff)
		if not from_debuff then
			card:juice_up(0.3, 0.5)
			if SMODS.Scoring_Calculations[G.GAME.current_scoring_calculation_key or "multiply"].order + card.ability.extra.obtained > 2 and G.GAME.current_scoring_calculation_key ~= 'talisman_hyper' then 
                G.GAME.current_scoring_calculation_key = 'talisman_hyper'
                change_operator(card.ability.extra.obtained-2)
            else 
                change_operator(card.ability.extra.obtained)
            end
		end
	end,
	calculate = function(self, card, context)
        if context.setting_blind then
			G.E_MANAGER:add_event(Event({ func = function()
				card:juice_up(1, 1)
				local wheel = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_wheel_of_fortune', nil)
				wheel.no_variants = true
				wheel:setQty(card.ability.extra.wheels)
				wheel:add_to_deck()
				wheel:set_edition({negative = true}, false, false)
				G.consumeables:emplace(wheel)
            return true end}))
        end 
        if context.using_consumeable and context.consumeable:gc().key == 'c_wheel_of_fortune' then 
            if #G.hand.cards > 0 then 
                for k, v in pairs(G.hand.cards) do 
                    if not v.edition then
                        v:set_edition(poll_edition('may_planet_ibiza', nil, true, true), false, false)
                    end
                end
            end
			card.ability.extra.used_wheels = card.ability.extra.used_wheels + 1
        end 
        if context.joker_main or context.forcetrigger then
			local op = SMODS.Scoring_Calculations[G.GAME.current_scoring_calculation_key or "multiply"].order
		    if (G.GAME.current_scoring_calculation_key or '') == 'talisman_hyper' then
			    op = G.GAME.hyper_operator or 2
		    end 
			local amount = 0
			for k, v in pairs(G.consumeables.cards) do
                if v:gc().key == 'c_wheel_of_fortune' then 
                    amount = amount + v:getQty()
                end 
            end
			local num = 1
			for k, v in pairs(G.hand.cards) do
				if v.edition and v.edition.key then
					num = num + amount
				end
			end 
			if num > 1 then
			    return {
				    hyper_chips = {op, num},
				    card = card 
			    }
			end
		end
		if context.after and not context.blueprint then
			local num = 0
			for k, v in pairs(G.play.cards) do
				if v.edition then
					num = num + 1
				end
			end
			if num ~= 0 then
				G.E_MANAGER:add_event(Event({func = function()
                	change_operator(num)
            	return true end}))
				return {
					message = 'Upgraded!', 
					colour = G.C.DARK_EDITION 
				}
			end
		end
	end, 
	global_op = function(self, card)
		local op = SMODS.Scoring_Calculations[G.GAME.current_scoring_calculation_key or "multiply"].order
		if (G.GAME.current_scoring_calculation_key or '') == 'talisman_hyper' then
			op = G.GAME.hyper_operator or 2
    	end 
		return op + 1
	end
}

SMODS.Joker {
	key = 'zodium_calamitas',
	loc_txt = {
		name = {'{C:dark_edition,s:1.2,E:may_transcendent_name}Zodium Calamitas{}', "{C:inactive,s:0.5}Rock of Paramountcy + Astral Expunger{}"},
		text = {
			{
				may.hyp(4, 'chips', '#1##2#').." Chips, additional "..may.hyp(4, 'chips', '+#1##2#').." per held {C:planet}Planet Card{}",
				may.pager(),
                "When {C:attention}Blind{} is {C:attention}selected{},", 
				"create a {C:dark_edition}Negative{} copy of {C:spectral}Medusa{} and {C:planet}Hi'iaka{}",
				may.pager(),
                "After scoring, {C:mult}destroy{} all", 
				"{C:dark_edition}Stone Cards{} {C:attention}held in hand{} and gain", 
				may.hyp(4, 'chips', '+H#3#').." Chips per destroyed card",
				may.pager(), 
				"Played {C:dark_edition}Stone Cards{} increase", 
				may.hyp(4, 'chips', 'HChips').." gain by "..may.hyp(4, 'chips', '+H#4#').." before scoring",
				may.pager(),
				"{C:planet}Hi'iaka{} {C:green}no longer{} {C:mult}destroys{} cards", 
				"and gives this Joker's "..may.hyp(4, 'chips', 'HChips'), 
				may.pager(),
				"{C:attention}+#6#{} {C:dark_edition}hyperoperator{} every {C:attention}#7#{}", 
				"{C:dark_edition}Stone Cards{} {C:mult}destroyed{} by this Joker", 
				may.pager(), 
				"{C:inactive}Currently "..may.hyp(4, 'chips', '#9#').." {C:inactive}Chips{}"
			},
		}
	},
	rarity = "may_transcendent",
	atlas = 'placeholder',
	blueprint_compat = false,
	demicoloncompat = false,
	immutable = true,
	endless = true,
	pos = { x = 0, y = 0 },
	config = { extra = { arrow = 4, hyper_chips = 1, hyper_chips_gain = 1, hyper_chips_gain2 = 0.5, hyperop_decrease = -0.25, hyperop_increase = 1, stones = 2, destroyed = 0 } },
	attributes = {
		'hyperchips', 
		'generation', 
		'destroy_card', 
		'stone', 
		'scaling',
		'planet',
		'tarot'
	}, 
	loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_medusa
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_hiiaka
		local amount = 0
		if G.GAME.blind then
		    for k, v in pairs(G.consumeables.cards) do
			    if v:gc().set == 'Planet' then 
				    amount = amount + v:getQty()
			    end
		    end
		end
		return { vars = { 
			'{'..card.ability.extra.arrow..'}',
			card.ability.extra.hyper_chips,
			card.ability.extra.hyper_chips_gain,
			card.ability.extra.hyper_chips_gain2, 
			tostring(-math.abs(card.ability.extra.hyperop_decrease)),
			card.ability.extra.hyperop_increase,
			card.ability.extra.stones, 
			card.ability.extra.max, 
			'{'..card.ability.extra.arrow..'}'..(card.ability.extra.hyper_chips * (amount + 1)),
		} }
	end,
	cost = 5e3,
    set_card_type_badge = may.transcendent_badge,
	calculate = function(self, card, context)
		if context.setting_blind then 
			card.ability.extra.increased = 0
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
					card.ability.extra.destroyed = card.ability.extra.destroyed + 1
                    SMODS.destroy_cards(v)
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "hyper_chips",
                        scalar_value = "hyper_chips_gain",
						scaling_message = {
                            colour = G.C.CHIPS, 
							message = localize('k_upgrade_ex')
						}
                    })
					if card.ability.extra.destroyed >= card.ability.extra.stones then 
						card.ability.extra.destroyed = card.ability.extra.destroyed - card.ability.extra.stones
						SMODS.scale_card(card, {
							ref_table = card.ability.extra,
							ref_value = "arrow",
							scalar_value = "hyperop_increase",
                        	scaling_message = {
                            	colour = G.C.DARK_EDITION, 
								message = localize('k_upgrade_ex'), 
								sound = 'may_hyperoperator'
							}
						})
					end
                end 
            end 
        end
		if context.before and not context.blueprint then
			for k, v in pairs(G.play.cards) do
                if SMODS.has_enhancement(v, 'm_stone') then
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "hyper_chips_gain",
                        scalar_value = "hyper_chips_gain2",
						scaling_message = {
                            colour = G.C.CHIPS, 
							message = localize('k_upgrade_ex')
						}
                    })
                end 
            end
		end
        if context.joker_main or context.forcetrigger then
			local amount = 0
			for k, v in pairs(G.consumeables.cards) do
				if v:gc().set == 'Planet' then 
					amount = amount + v:getQty()
				end
			end
			if card.ability.extra.hyper_chips * (amount + 1) > 1 then
				return {
					hyper_chips = {card.ability.extra.arrow, card.ability.extra.hyper_chips * (amount + 1)}, 
					card = card, 
				}
			end
        end
		if context.using_consumeable then 
			if context.consumeable:gc().key == 'c_may_hiiaka' then
                may.hand_multchips_all(context.consumeable, nil, false, {card.ability.extra.arrow, card.ability.extra.hyper_chips})
			end
        end
	end
}

SMODS.Joker {
	key = 'fastigium_spectralis',
	loc_txt = {
		name = {'{C:dark_edition,s:1.2,E:may_transcendent_name}Fastigium Spectralis{}', "{C:inactive,s:0.5}Chromatyx Galactica + Multiversum Abstractum{}"},
		text = {
			{
				"{C:may_col_huge_operator_alt,E:2,s:1.2}X{} {E:2,s:1.2}={} {C:dark_edition,E:2,s:1.2}#7#{}",
				may.pager(80),
				may.hyp(4, 'multchips', '#1##2#').." Chips & Mult when a {C:dark_edition}Lucky Card{} is scored",
				may.pager(80),
				"Before scoring, {C:mult}remove{} {C:dark_edition}Editions{} from played cards and", 
				"increase "..may.hyp(4, 'multchips', '#3#').." by "..may.hyp(4, 'multchips', '+H#4#').." per affected card", 
				may.pager(80),
				"{C:attention}After scoring{}, in order:", 
				may.pager(80), 
				"Apply {C:dark_edition}Polychrome{} to all played {C:dark_edition}Lucky Cards{} and", 
				"increase {C:may_col_huge_operator_alt}X{} by {C:attention}#5#{} per affected card",
				may.pager(80), 
				"Each {C:attention}Joker{} with an {C:dark_edition}Edition{} gives "..may.hyp(4, 'chips', '#1#N').." Chips to all {C:purple}Poker Hands{},", 
				"where {C:may_demiurgic}N{} is the {C:may_demiurgic}Level{} {C:mult}Mult{} of the {C:purple}Poker Hand{} you played", 
				may.pager(80),
				"Apply a random {C:dark_edition}Edition{} to a random {C:attention}Joker{} {C:mult}without{} an {C:dark_edition}Edition{}", 
				"{C:inactive}Negative excluded{}", 
				may.pager(80),
				"Create {C:attention}#6#{} {C:dark_edition}Negative{} copies of {C:tarot}The Magician{}", 
			},
		}
	},
	rarity = "may_transcendent",
	atlas = 'placeholder',
	blueprint_compat = false,
	demicoloncompat = false,
	immutable = true,
	endless = true,
	misc_badge = {
		colour = SMODS.Gradients.may_col_opalescent,
		text_colour = G.C.WHITE,
		text = {
			'Sly25 Winner',
			'Pakins'
		}
	}, 
	pos = { x = 0, y = 0 },
	config = { extra = { x = 4, hyper_chipsmult = 7, hyper_chipsmult_gain = 1, x_gain = 1, magics = 7, scale = 0 } },
	attributes = {
		'hyperchips', 
		'hypermult',
		'generation', 
		'scaling',
	}, 
	loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		info_queue[#info_queue + 1] = G.P_CENTERS.e_polychrome
		info_queue[#info_queue + 1] = G.P_CENTERS.c_magician
		may.tut_tip(info_queue, 'level_multchips')
		
		return { vars = { 
			'{X}',
			card.ability.extra.hyper_chipsmult,
			'HChips & Mult', 
			card.ability.extra.hyper_chipsmult_gain,
			card.ability.extra.x_gain, 
			card.ability.extra.magics, 
			card.ability.extra.x, 
		} }
	end,
	cost = 7777,
    set_card_type_badge = may.transcendent_badge,
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then 
			if SMODS.has_enhancement(context.other_card, 'm_lucky') then 
				return {
					hyper_chips = {card.ability.extra.x, card.ability.extra.hyper_chipsmult},
					hyper_mult = {card.ability.extra.x, card.ability.extra.hyper_chipsmult},
					card = context.other_card
				}
			end
		end
		if context.before then 
			card.ability.extra.scale = 0 
			for k, v in pairs(context.full_hand) do
				if v.edition then 
					card.ability.extra.scale = card.ability.extra.scale + card.ability.extra.hyper_chipsmult_gain
					G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
						v:set_edition()
						v:juice_up(0.3, 0.5)
						play_sound('tarot1')
					return true end})) 
				end 
			end
			if card.ability.extra.scale > 0 then 
				SMODS.scale_card(card, {
					ref_table = card.ability.extra,
					ref_value = "hyper_chipsmult",
					scalar_value = "scale",
					scaling_message = {
						colour = may.conf.legacy_formatting and G.C.PURPLE or SMODS.Gradients.may_col_huge_operator_alt, 
						text_colour = may.conf.legacy_formatting and G.C.WHITE or SMODS.Gradients.may_hyper_chipsmult,
						message = localize('k_upgrade_ex')
					}
				})
			end
		end 
		if context.after then 
			card.ability.extra.scale = 0
			for k, v in pairs(context.full_hand) do 
				if SMODS.has_enhancement(v, 'm_lucky') then 
					card.ability.extra.scale = card.ability.extra.scale + card.ability.extra.x_gain
					G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
						v:set_edition('e_polychrome')
						v:juice_up(0.3, 0.5)
						play_sound('tarot1')
					return true end})) 
				end
			end
			if card.ability.extra.scale > 0 then 
				SMODS.scale_card(card, {
					ref_table = card.ability.extra,
					ref_value = "x",
					scalar_value = "scale",
					scaling_message = {
						colour = G.C.DARK_EDITION,
						message = localize('k_upgrade_ex'), 
						sound = 'may_hyperoperator'
					}
				})
			end 
			
			local pool = {}
			local success 
			for k, v in pairs(G.jokers.cards) do 
				if v.edition then
					may.hand_multchips_all(v, nil, nil, {card.ability.extra.x, G.GAME.hands[context.scoring_name].l_mult}, {card.ability.extra.x, G.GAME.hands[context.scoring_name].l_mult})
					success = true 
				else
					table.insert(pool, v)
				end
			end 
			if success then 
				may.ch()
			end 
			
			if #pool ~= 0 then 
				local joker = pseudorandom_element(pool, pseudoseed('may_fastigium_spectralis'))
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
					joker:set_edition(SMODS.poll_edition({ guaranteed = true, no_negative = true }))
					joker:juice_up(0.3, 0.5)
					play_sound('tarot1')
				return true end})) 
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

--[[SMODS.Joker {
	key = 'mr_nacho_ascended',
	loc_txt = {
		name = '{C:may_opalescent,E:may_transcendent_name}Mr. Nacho{}, the {C:money,E:may_transcendent_name}Eternal{}',
		text = {
			{
				"{X:money,C:white}+X#1#${} per owned {C:attention}Food Joker{}",
				"{C:inactive}Excludes self, currently X#2#${}", 
				may.pager(45), 
				"{C:inactive,s:0.7,E:1}You look uneasy. Am I scaring you?{}", 
			}, 
			{
				"{C:inactive,E:1}Art by HuyCorn{}"
			}
		}, 
	},
	config = { extra = { x_dollars = 0.15 } },
	rarity = 'may_transcendent',
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = false,
	immutable = true,
	discovered = true, 
	pos = { x = 9, y = 0 },
	soul_pos = { x = 10, y = 0 },
	cost = 1e7,
	set_card_type_badge = may.transcendent_badge,
	attributes = {
		'food', 
		'economy', 
		'joker'
	}, 
	loc_vars = function(self, info_queue, card)
		local amount = 0
		for k, v in pairs((G.jokers or { cards = {} }).cards) do
			if v:may_is_pool('Food') and v ~= card then
				amount = amount + 1
			end
		end
		return { vars = { card.ability.extra.x_dollars, 1 + (card.ability.extra.x_dollars * amount) } }
	end,
	calculate = function(self, card, context)
		if context.joker_main or context.forcetrigger then
			local amount = 0
			for k, v in pairs(G.jokers.cards) do
			    if v:may_is_pool('Food') and v ~= card then
				    amount = amount + 1
			    end
		    end
			if amount > 0 then
				return {
					x_dollars = 1 + (card.ability.extra.x_dollars * amount), 
					card = card
				}
			end
		end
	end
}]] 