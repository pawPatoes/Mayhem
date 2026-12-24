-- Uncommon Jokers

SMODS.Joker {
	key = 'double_edged_sword',
	loc_txt = {
		name = 'Double-Edged Sword',
		text = {
			"{X:attention,C:white}X#1#{} Blind Size",
			"{C:money}+$#2#{} at the end of round"
		}
	},
	config = { extra = { size = 1.4, dollars = 8 } },
	rarity = 2,
	atlas = 'joker1',
	pos = { x = 4, y = 4 },
	blueprint_compat = false,
	demicoloncompat = true,
	cost = 4,
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.size, card.ability.extra.dollars } }
	end,
	attributes = {
		'xblindsze', 
		'passive', 
		'economy'
	}, 
	calc_dollar_bonus = function(self, card)
		return card.ability.extra.dollars
	end,
	calculate = function(self, card, context)
		if context.forcetrigger then
			return {
				dollars = card.abilityt.extra.dollars,
				card = card,
			}
		end
		if context.setting_blind then
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
				G.GAME.blind.chips = to_big(G.GAME.blind.chips):mul(card.ability.extra.size)
				G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
			return true end}))
		end
	end
}

SMODS.Joker {
	key = 'thumb',
	loc_txt = {
		name = 'Thumb',
		text = {
            {
			    "{C:money}+$#1#{} for every played {C:attention}card{}",
			    "{C:attention}less{} than current {C:purple}Card Selection Limit{}",
			    "{C:inactive}Max of +$#2#{}",
            }, 
		}
	},
	sub_text = {
		{
			text = {'Art: Goobert_Joke'}, 
			colours = {G.C.PURPLE}
		}, 
		{
			text = {'Idea: Goobert_Joke'}, 
			colours = {G.C.MONEY}
		}, 
	}, 
	config = { extra = { dollars = 1 } },
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollars, card.ability.extra.dollars * 25 } }
	end,
	rarity = 2,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 3, y = 17 },
	cost = 5,
	attributes = {
		'economy'
	}, 
	calculate = function(self, card, context)
		if context.joker_main or context.forcetrigger and not (G.hand.config.highlighted_limit == #G.play.cards) then
			return {
				dollars = math.min((G.hand.config.highlighted_limit - #context.scoring_hand) * card.ability.extra.dollars, card.ability.extra.dollars * 25), 
				card = card,
			}
		end
	end
}

SMODS.Joker {
	key = 'paper_shredder',
	loc_txt = {
		name = 'Paper Shredder',
		text = {
			"After hand is played,",
			"{C:mult}destroy{} a random {C:attention}card{}",
			"held in hand"
		}
	},
	rarity = 2,
	atlas = 'joker1',
	pos = { x = 1, y = 3 },
	cost = 5,
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	attributes = {
		'destroy_card'
	}, 
	calculate = function(self, card, context)
		if ((context.after and context.cardarea == G.jokers) or context.forcetrigger) and #G.hand.cards > 0 then
			card2 = pseudorandom_element(G.hand.cards, pseudoseed("paper_shredder_selection"))
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
				play_sound('generic1')
				card:juice_up(0.3, 0.5)
				card2.highlighted = true
			return true end}))
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				card:juice_up(0.3, 0.5)
				card2:start_dissolve(nil, true)
			return true end}))
		end
	end
}

SMODS.Joker {
	key = 'nebula',
	loc_txt = {
		name = 'Nebula',
		text = {
			{
				"{C:attention}Gives{} {X:green,C:white}X#1#{} the {C:planet}level{}",
				"of played {C:purple}Poker Hand{} as {C:mult}+Mult{}",
			},
			may.add_fusion_text('Omniversal Catalyst', 'Cosmos')
		}
	},
	config = { extra = { mul = 3 } },
	pos = { x = 0, y = 3 },
	cost = 5,
	rarity = 2,
	unlocked = true,
	demicoloncompat = true,
	discovered = true,
	blueprint_compat = true,
	atlas = 'joker1',
	attributes = {
		'mult', 
		'space'
	}, 
    loc_vars = function(self, info_queue, card)
        return {vars = { card.ability.extra.mul } }
    end,
    calculate = function(self, card, context)
		if context.joker_main or context.forcetrigger then
			return {
				colour = G.C.MULT,
				mult = G.GAME.hands[context.scoring_name].level * card.ability.extra.mul,
				card = card,			
			}
		end
	end
}

SMODS.Joker {
	key = 'mana_orb',
	loc_txt = {
		name = 'Mana Orb',
		text = {
			{
				"{C:green}#1# in #2#{} chance to",
				"apply {C:attention}random{} {C:dark_edition}Enhancements{} to",
				"all {C:attention}played cards before scoring{}", 
                "{C:inactive}Doesn't override existing Enhancements{}"
			},
			may.add_fusion_text('Hierarchy', 'Wizard University') 
		}
	},
	rarity = 2,
	atlas = 'joker1',
	blueprint_compat = false,
	demicoloncompat = true,
	pos = { x = 3, y = 2 },
	config = { extra = { odds = 3 } },
	loc_vars = function(self, info_queue, card)
		local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Mana Orb")
		return { vars = { normal, odds } }
	end,
	cost = 4,
	attributes = {
		'chance', 
		'modify_card', 
		'enhancements'
	}, 
	calculate = function(self, card, context)
		if context.before and context.cardarea == G.jokers and SMODS.pseudorandom_probability(card, "may_mana_orb", 1, card.ability.extra.odds, "Mana Orb") then
			for k, v in ipairs(context.scoring_hand) do
				if SMODS.has_enhancement(v, 'c_base') then
					G.E_MANAGER:add_event(Event({func = function()
						v:juice_up(0.3, 0.5)
						v:set_ability(G.P_CENTERS[SMODS.poll_enhancement({ guaranteed = true, no_replace = true })], nil, true)
						play_sound('tarot1', 1, 0.7)
					return true end})) 
				end
			end
			return {
				card = card,
				message = "Enhancements!",
				sound = 'holo1', 
				colour = G.C.DARK_EDITION
			}
		end
		if context.forcetrigger then
			for k, v in ipairs(context.scoring_hand) do
				if SMODS.has_enhancement(v, 'c_base') then
					G.E_MANAGER:add_event(Event({func = function()
						v:juice_up(0.3, 0.5)
						v:set_ability(G.P_CENTERS[SMODS.poll_enhancement({ guaranteed = true, no_replace = true })], nil, true)
						play_sound('tarot1', 1, 0.7)
					return true end})) 
				end
			end
			return {
				card = card,
				message = "Enhancements...",
				sound = 'holo1',
				colour = G.C.DARK_EDITION
			}
		end
	end
}

SMODS.Joker {
	key = 'kids_drawing',
	loc_txt = {
		name = "Kid's Drawing",
		text = {
			"When {C:attention}Blind{} is {C:attention}selected{},",
			"this Joker creates {C:attention}#1#{} random {C:attention}playing cards{}",
			"and shuffles them into your {C:attention}deck{}",
			"{C:inactive}(May have an Enhancement, Seal and/or Edition){}"
		}
	},
	config = { extra = { amount = 4 } },
	rarity = 2,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 0, y = 2 },
	cost = 4,
	attributes = {
		'generation', 
		'enhancements', 
		'editions', 
		'seals'
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.amount } }
	end,
	calculate = function(self, card, context)
		if (context.setting_blind and context.cardarea == G.jokers) or (context.setting_blind and context.cardarea == G.jokers and context.blueprint) then
			local created_cards = {}
			for i = 1, card.ability.extra.amount, 1 do
				local card = create_playing_card(nil, G.play, nil, i == 1, {G.C.IMPORTANT})
				table.insert(created_cards, card)
			end
			delay(0.5)
			may.randomise(created_cards)
			delay(0.5)
			for k, v in ipairs(created_cards) do
				G.E_MANAGER:add_event(Event({delay = 0.2, timer = 'REAL', func = function()
					play_sound('card1')
					v:add_to_deck()
					G.play:remove_card(v)
					G.deck:emplace(v)
				return true end}))
			end
		end
		if context.forcetrigger then
			local created_cards = {}
			for i = 1, card.ability.extra.amount, 1 do
				local card = create_playing_card(nil, G.pack_cards, nil, i == 1, {G.C.IMPORTANT})
				table.insert(created_cards, card)
			end
			delay(0.5)
			may.randomise(created_cards)
			delay(0.5)
			for k, v in ipairs(created_cards) do
				G.E_MANAGER:add_event(Event({delay = 0.2, timer = 'REAL', func = function()
					play_sound('card1')
					v:add_to_deck()
					G.pack_cards:remove_card(v)
					G.deck:emplace(v)
				return true end}))
			end
		end
	end
}

--[[SMODS.Joker {
	key = 'navigation',
	loc_txt = {
		name = {"Navigation", "{C:dark_edition,s:0.6}N Joker{}"},
		text = {
			"When Blind is {C:attention}skipped{}",
			"this Joker creates {C:attention}3{} {C:dark_edition}Negative Sly Jokers{}",
			"and {C:mult}self destructs{}",
			"{C:mult}Self destructs{} in {C:attention}#1# rounds{}"
		}
	},
	rarity = 2,
	atlas = 'joker1',
	n_joker = true,
	pools = { N = true },
	pos = { x = 2, y = 9 },
	blueprint_compat = true,
	demicoloncompat = true,
    immutable = true, 
	cost = 6,
	config = { extra = { rounds = 3 } },
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS['j_sly']
		return { vars = { card.ability.extra.rounds } }
	end,
	calculate = function(self, card, context)
		if context.skip_blind and context.cardarea == G.jokers then
			for i=1, 3, 1 do
				local card2 = create_card('Joker', G.jokers, nil, nil, nil, nil, 'j_sly', 'may_n')
				G.jokers:emplace(card2)
				card2:add_to_deck()
				card2:set_edition({negative = true}, false, false)
			end
			G.E_MANAGER:add_event(Event({func = function()
				self = card
				play_sound('tarot1')
				self:juice_up(0.3, 0.4)
				self.states.drag.is = true
				self.children.center.pinch.x = true
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, blockable = false, func = function()
					G.jokers:remove_card(self)
					self:remove()
					self = nil
					return true end})) 
			return true end}))
		end
		if context.end_of_round and context.cardarea == G.jokers then
			card.ability.extra.rounds = card.ability.extra.rounds - 1
			if card.ability.extra.rounds < 1 then
				G.E_MANAGER:add_event(Event({func = function()
					self = card
                    play_sound('tarot1')
					self:juice_up(0.3, 0.4)
					self.states.drag.is = true
					self.children.center.pinch.x = true
					G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, blockable = false, func = function()
						G.jokers:remove_card(self)
						self:remove()
						self = nil
					return true end})) 
				return true end}))
			end
			return {
				message = card.ability.extra.rounds.." rounds left",
				card = card
			}
		end
		if context.forcetrigger then
			for i=1, 3, 1 do
				local card2 = create_card('Joker', G.jokers, nil, nil, nil, nil, 'j_sly', 'may_n')
				G.jokers:emplace(card2)
				card2:add_to_deck()
				card2:set_edition({negative = true}, false, false)
			end
			G.E_MANAGER:add_event(Event({func = function()
				self = card
				play_sound('tarot1')
				self:juice_up(0.3, 0.4)
				self.states.drag.is = true
				self.children.center.pinch.x = true
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, blockable = false, func = function()
					G.jokers:remove_card(self)
					self:remove()
					self = nil
					return true end})) 
			return true end}))
		end
	end
}]] 

SMODS.Joker {
	key = 'wheel_of_eternity',
	loc_txt = {
		name = 'Wheel of Eternity',
		text = {
			{
				"{C:green}#1# in #2#{} chance to create", 
                "a {C:attention}copy{} of {C:tarot}The Wheel of Fortune{}", 
                "when {C:tarot}The Wheel of Fortune{} is {C:attention}used{}",
                "{C:inactive}(Does not require room){}"
			},
			may.add_fusion_text('man', 'Diskus'),
		}
	},
	sub_text = {
		{
			text = {'Idea: obs'}, 
			colours = {G.C.MONEY}
		}, 
	}, 
	rarity = 2,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 2, y = 5 },
	cost = 8,
	config = { extra = { odds = 2, } },
	attributes = {
		'wheel', 
		'chance', 
		'generation', 
		'tarot'
	}, 
	loc_vars = function(self, info_queue, card)
        local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Wheel of Eternity")
		info_queue[#info_queue + 1] = G.P_CENTERS.c_wheel_of_fortune
		return { vars = { normal, odds } }
	end,
	calculate = function(self, card, context)
		if context.using_consumeable and context.consumeable and context.consumeable:gc().key == 'c_wheel_of_fortune' then
            if SMODS.pseudorandom_probability(card, "may_wheel_of_eternity", 1, card.ability.extra.odds, "Wheel of Eternity") then 
                G.E_MANAGER:add_event(Event({ func = function()
				    card:juice_up(0.5, 0.5)
				    local wheel = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_wheel_of_fortune', nil)
				    G.consumeables:emplace(wheel)
				    wheel:add_to_deck()
                    play_sound('timpani')
			    return true end}))
            end 
        end
		if context.forcetrigger then
			G.E_MANAGER:add_event(Event({ func = function()
				card:juice_up(0.5, 0.5)
				local wheel = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_wheel_of_fortune', nil)
				G.consumeables:emplace(wheel)
				wheel:add_to_deck()
                play_sound('timpani')
			return true end}))
		end
	end
}

SMODS.Joker {
	key = 'zodiac',
	loc_txt = {
		name = 'Zodiac',
		text = {
            {
			    "{C:green}#1# in #2#{} chance to", 
                "{C:planet}level up{} {C:attention}most played{}", 
                "{C:purple}Poker Hand{} by {C:attention}#3#{}", 
                "when a {C:tarot}Tarot Card{} is {C:attention}used{}", 
                "{C:inactive}Most played Poker Hand: #4#{}", 
				"{C:inactive}Level-ups are silent{}"
            },
            may.add_fusion_text('World Destroyer', 'Astral Expunger'), 
		}
	},
	sub_text = {
		{
			text = {'Art: s_n_i_p_e_r.'}, 
			colours = {G.C.PURPLE}
		}, 
	}, 
	config = { extra = { odds = 3, level = 1 } },
	loc_vars = function(self, info_queue, card)
        local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Zodiac")
		return { vars = { normal, odds, card.ability.extra.level, may.favhand() } }
	end,
	rarity = 2,
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 6, y = 0 },
	cost = 5,
	attributes = {
		'chance', 
		'tarot'
	}, 
	show_ring_display = true,
	calculate = function(self, card, context)
		if (context.using_consumeable and context.consumeable:gc().set == 'Tarot' and SMODS.pseudorandom_probability(card, "may_zodiac", 1, card.ability.extra.odds, "Zodiac")) or context.forcetrigger then 
            may.th(may.favhand())
            level_up_hand(card, may.favhand(), true, card.ability.extra.level)
            may.ch()
        end
	end
}

SMODS.Joker {
	key = 'cement_joker',
	loc_txt = {
		name = 'Cement Joker',
		text = {
			{
			    "{C:planet}Hi'iaka{} {C:green}no longer{}", 
                "{C:mult}destroys{} cards when used", 
				may.pager(),
                "{C:green}#1# in #2#{} chance to create", 
                "a {C:attention}copy{} of {C:planet}Hi'iaka{}", 
                "when {C:attention}Blind{} is {C:attention}selected{}",
				may.pager(),
                "{C:inactive}(Requires room){}"
			},
			may.add_fusion_text('Bismuth Joker', 'Eternity Stone'),
		}
	},
	sub_text = {
		{
			text = {'Art: s_n_i_p_e_r.'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	config = { extra = { odds = 3 } },
	rarity = 2,
	atlas = 'joker2',
	pos = { x = 5, y = 4 },
	blueprint_compat = false,
	demicoloncompat = true,
	cost = 4,
	attributes = {
		'stone', 
		'chance', 
		'generation'
	}, 
	loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.c_may_hiiaka
        local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Cement Joker")
		return { vars = { normal, odds } }
	end,
	calculate = function(self, card, context)
		if (context.setting_blind and SMODS.pseudorandom_probability(card, "may_cement_joker", 1, card.ability.extra.odds, "Cement Joker")) or context.forcetrigger then
            if G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit then
			    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
				    play_sound('timpani')
				    local card2 = create_card('Planet', G.consumeables, nil, nil, nil, nil, 'c_may_deimos', 'may_cement_joker')
				    card2:add_to_deck()
				    G.consumeables:emplace(card2)
				    card2:juice_up(0.3, 0.5)
			    return true end}))
                return {
                    message = "+Hi'iaka", 
                    colour = G.C.SECONDARY_SET.Planet,
                    card = card,
                }
            end
		end
	end
}

SMODS.Joker {
	key = 'granite_joker',
	loc_txt = {
		name = 'Granite Joker',
		text = {
            {
                "When a {C:dark_edition}Stone Card{} is", 
                "{C:mult}destroyed{}, all {C:attention}other{}", 
                "{C:dark_edition}Stone Cards{} in full deck", 
                "gain {X:chips,C:white}+X#1#{} Chips"
            }, 
            may.add_fusion_text('Marble Joker', 'Bedrock Joker'),
		}
	}, 
	sub_text = {
		{
			text = {'Art: s_n_i_p_e_r.'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	config = { extra = { x_chips = 0.2 } },
	rarity = 2,
	atlas = 'joker2',
	pos = { x = 4, y = 5 },
	blueprint_compat = false,
	demicoloncompat = true,
	cost = 4,
	attributes = {
		'stone', 
		'modify_card', 
		'xchips'
	}, 
	loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
		return { vars = { card.ability.extra.x_chips } }
	end,
	calculate = function(self, card, context)
		if context.remove_playing_cards and context.cardarea == G.jokers then 
            local amount = 0
            for k, v in pairs(context.removed) do 
                if SMODS.has_enhancement(v, 'm_stone') then
                    amount = amount + 1
                end 
            end 
            if amount > 0 then 
                for k, v in pairs(G.playing_cards) do
                    if SMODS.has_enhancement(v, 'm_stone') and not table_hasvalue(context.removed, v) then 
                        v.ability.perma_x_chips = (v.ability.perma_x_chips or 0) + (card.ability.extra.x_chips * amount)
                        if v.area ~= G.discard and v.area ~= G.deck then
                            card_eval_status_text(v, 'extra', nil, nil, nil, { message = {'Upgraded!'}, colour = G.C.CHIPS, delay = 0.45, sound = 'may_permabonus'})
                        end 
                    end 
                end 
                return {
                    message = '+X'..(card.ability.extra.x_chips * amount)..' Chips', 
                    colour = G.C.CHIPS, 
                    card = card, 
                }
            end
        end
	end
}

SMODS.Joker {
	key = 'free_sample',
	loc_txt = {
		name = 'Free Sample',
		text = {
			"When {C:attention}Boss Blind{} is defeated,",
			"redeem a {C:green}random{} {C:green}Voucher{}",
			"{C:mult}Self destructs{}"
		}
	},
	rarity = 2,
	atlas = 'joker1',
	pos = { x = 3, y = 0 },
	blueprint_compat = false,
	demicoloncompat = true,
	cost = 4,
	attributes = {
		'food', 
	}, 
	calculate = function(self, card, context)
		if context.end_of_round and context.cardarea == G.jokers and not (context.individual and context.cardarea == G.play) and G.GAME.blind.boss and not card.gone then
			delay(0.5)
			may.voucher()
			G.E_MANAGER:add_event(Event({func = function()
				self = card
				play_sound('tarot1')
				self:juice_up(0.3, 0.4)
				self.states.drag.is = true
				self.children.center.pinch.x = true
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, blockable = false, func = function()
					G.jokers:remove_card(self)
					self:remove()
					self = nil
				return true end})) 
			return true end}))
		end
		if context.forcetrigger then
			delay(0.5)
			may.voucher()
			G.E_MANAGER:add_event(Event({func = function()
				self = card
				play_sound('tarot1')
				self:juice_up(0.3, 0.4)
				self.states.drag.is = true
				self.children.center.pinch.x = true
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, blockable = false, func = function()
					G.jokers:remove_card(self)
					self:remove()
					self = nil
				return true end})) 
			return true end}))
		end
	end
}

SMODS.Joker {
	key = 'gemstone',
	loc_txt = {
    	name = 'Gemstone',
    	text = {
			"{C:dark_edition}Glass Cards{} give {X:chips,C:white}X#1#{} Chips",
			"when scored"
		}
	},
	config = { extra = { Xchips = 1.35 } },
	rarity = 2,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 4, y = 0 },
	cost = 5,
	attributes = {
		'xchips'
	}, 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
		return { vars = { card.ability.extra.Xchips } }
	end,
	calculate = function(self, card, context)
		if (context.individual and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, 'm_glass')) or context.forcetrigger then
			return {
				x_chips = card.ability.extra.Xchips,
				message_card = context.other_card,
			}
		end
	end
}

SMODS.Joker {
	key = 'spectrum',
	loc_txt = {
		name = 'Spectrum',
		text = {
			{
				"After scoring, each scoring card", 
				"{C:mult}without{} an {C:dark_edition}Edition{} has a {C:green}#1# in #2#{}", 
				"chance to gain {C:dark_edition}Polychrome Edition{}"
			},
			may.add_fusion_text('Refraction', 'Prism'), 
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
	rarity = 2,
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = false,
	pos = { x = 7, y = 1 },
	config = { extra = { odds = 7 } },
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
		local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Spectrum")
		return { vars = { normal, odds } }
	end,
	cost = 7,
	attributes = {
		'chance', 
		'modify_card',
	}, 
	calculate = function(self, card, context)
		if context.after then
			for k, v in ipairs(context.scoring_hand) do
				if not v.edition and SMODS.pseudorandom_probability(card, "may_spectrum", 1, card.ability.extra.odds, "Spectrum") then
					G.E_MANAGER:add_event(Event({func = function()
						v:juice_up(0.3, 0.5)
						card:juice_up(0.3, 0.5)
						v:set_edition('e_polychrome')
						play_sound('tarot1', 1, 0.7)
					return true end})) 
				end
			end
		end
	end
}

SMODS.Joker {
	key = 'refraction',
	loc_txt = {
		name = 'Refraction',
		text = {
			{
				"When {C:attention}Boss Blind{} is defeated, apply", 
				"a random {C:dark_edition}Edition{} to a random {C:attention}Joker{}", 
				"{C:mult}without{} an {C:dark_edition}Edition{}", 
				"{C:inactive}Negative excluded{}"
			},
			may.add_fusion_text('Spectrum', 'Prism'), 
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
	rarity = 2,
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 8, y = 1 },
	misc_badge = {
		colour = SMODS.Gradients.may_col_opalescent,
		text_colour = G.C.WHITE,
		text = {
			'Sly25 Winner',
			'Pakins'
		}
	},
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
		local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Spectrum")
		return { vars = { normal, odds } }
	end,
	cost = 6,
	calculate = function(self, card, context)
		if (context.end_of_round and context.game_over == false and context.main_eval and context.beat_boss) or context.forcetrigger then
			local pool = {}
			for k, v in pairs(G.jokers.cards) do 
				if not v.edition then 
					table.insert(pool, v)
				end
			end
			if #pool ~= 0 then 
				local target = pseudorandom_element(pool, pseudoseed('may_refraction'))
				G.E_MANAGER:add_event(Event({func = function()
					target:juice_up(0.3, 0.5)
					card:juice_up(0.3, 0.5)
					target:set_edition(SMODS.poll_edition({guaranteed = true, no_negative = true}))
					play_sound('tarot1', 1, 0.7)
				return true end})) 
			end
		end 
	end
}

SMODS.Joker {
	key = 'fairydust',
	loc_txt = {
		name = 'Fairydust',
		text = {
			{
				"After scoring, each scoring {C:dark_edition}Lucky Card{}", 
				"has a {C:green}#1# in #2#{} chance to", 
				"give played {C:purple}Poker Hand{} {X:chips,C:white}X#3#{} Chips"
			},
			may.add_fusion_text('Fortuitum', 'Stella Prismatica'), 
		}
	},
	rarity = 2,
	atlas = 'placeholder',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 1, y = 0 },
	config = { extra = { odds = 4, x_chips = 1.15 } },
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
		local normal, odds = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "Fairydust")
		return { vars = { normal, odds, card.ability.extra.x_chips } }
	end,
	cost = 8,
	attributes = {
		'chance', 
	}, 
	calculate = function(self, card, context)
		if context.after then
			local success
			for k, v in ipairs(context.scoring_hand) do
				if SMODS.has_enhancement(v, 'm_lucky') and SMODS.pseudorandom_probability(card, "may_fairydust", 1, card.ability.extra.odds, "Fairydust") then
					may.hand_multchips(v, context.scoring_name, false, {0, card.ability.extra.x_chips})
					success = success 
				end
			end
			if success then 
				may.ch()
			end
		end
		if context.forcetrigger then 
			may.hand_multchips(v, context.scoring_name, false, {0, card.ability.extra.x_chips})
			may.ch()
		end
	end
}

SMODS.Joker {
	key = 'christmas_tres',
	loc_txt = {
		name = 'Christmas Tree',
		text = {
			{
				"{C:money}Sell{} this {C:attention}Joker{} to randomly", 
				"create between {C:attention}#1#{} to {C:attention}#2#{} {C:mult,E:1}Presents{}", 
				"{C:inactive}Requires room{}"
			}, 
		}
	},
	rarity = 2,
	atlas = 'placeholder',
	blueprint_compat = false,
	demicoloncompat = true,
	pos = { x = 1, y = 0 },
	config = { extra = { min = 2, max = 4 } },
	christmas_2026 = true,
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_present
		return { vars = { card.ability.extra.min, card.ability.extra.max } }
	end,
	cost = 5,
	attributes = {
		'generation', 
	}, 
	calculate = function(self, card, context)
		if context.selling_self or context.forcetrigger then
			local num = pseudorandom(pseudoseed('may_christmas_tree'), card.ability.extra.min, card.ability.extra.max)
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				local card2 = SMODS.add_card({ key = 'c_may_present' })
				card2:setQty(math.min(num, G.consumeables.config.card_limit - #G.consumeables.cards))
				card2:juice_up(0.3, 0.5) 
				play_sound('may_sleigh')
			return true end}))
		end
	end
}