-- Enhancements

SMODS.Enhancement {
	key = 'jagged',
	loc_txt = {
		name = 'Jagged Card',
		text = {
			'{X:chips,C:white}X1.3{} Chips',
		}
	},
	pos = { x = 9, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = .5,
	discovered = true,
	atlas = 'enhancement',
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.main_scoring then
			return {
				x_chips = 1.3
			}
		end
	end
}

SMODS.Enhancement {
	key = 'magma',
	loc_txt = {
		name = 'Magma Card',
		text = { 
            {
			    '{X:mult,C:white}X1.4{} Mult',
            }, 
		}
	}, 
	sub_text = {
		{
			text = {'Art: HuyCorn'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 10, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = .5,
	discovered = true,
	atlas = 'enhancement',
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.main_scoring then
			return {
				x_mult = 1.4
			}
		end
	end
}

SMODS.Enhancement {
	key = 'grid',
	loc_txt = {
		name = 'Grid Card',
		text = {
			"{C:attention}Gains{} {C:mult}+3{} Mult when {C:attention}played{}",
			"{C:mult}Loses 1{} Mult when {C:mult}discarded{}",
			"{C:inactive}Currently {C:mult}+#1#{} {C:inactive}Mult{}"
		}
	},
	pos = { x = 11, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = .4,
	config = { grid_mult = 0 },
	discovered = true,
	atlas = 'enhancement',
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.grid_mult or 0 } }
	end,
	set_ability = function(self, card, initial, delay_sprites)
		card.ability.grid_mult = 0
	end,
	calculate = function(self, card, context)
		if context.discard and context.other_card == card then
			if card.ability.grid_mult ~= 0 then
				card.ability.grid_mult = card.ability.grid_mult - 1
				return {
					message = 'Downgraded!',
					colour = G.C.RED,
					card = card,
				}
			end
		end
		if context.before and context.cardarea == G.play then
			card.ability.grid_mult = card.ability.grid_mult + 3
			return {
				message = 'Upgraded!',
				colour = G.C.RED,
				card = card,
			}
		end
		if context.cardarea == G.play and context.main_scoring then
			return {
				mult = card.ability.grid_mult
			}
		end
	end
}

SMODS.Enhancement {
	key = 'super_mult',
	loc_txt = {
		name = 'Super Mult Card',
		text = {
            {
				may.hyp(1, 'mult', '^1.04')..' Mult',
    		}, 
		}
	},
	sub_text = {
		{
			text = {'Art: Superb Thing'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 1, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = .3,
	discovered = true,
	atlas = 'enhancement',
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.main_scoring then
			return {
				e_mult = 1.04
			}
		end
	end
}

SMODS.Enhancement {
	key = 'overgrown',
	loc_txt = {
		name = 'Overgrown Card',
		text = {
			{
				"Apply a random {C:dark_edition}Edition{}", 
				"to this card", 
				"when it is {C:attention}discarded{}",
				"then {C:mult}remove{} this {C:dark_edition}Enhancement{}",
			},
		}
	},
	sub_text = {
		{
			text = {'Art: HuyCorn'}, 
			colours = {G.C.PURPLE}
		}, 
		{
			text = {'Idea: obs'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 2, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = .3,
	discovered = true,
	atlas = 'enhancement',
	loc_vars = function(self, info_queue, card)
		return { vars = { (G.GAME.probabilities.normal or 1) } }
	end,
	calculate = function(self, card, context)
		if context.discard and context.other_card == card then
			card:set_edition(poll_edition('may_overgrown', nil, true, true), false, false)
			card:set_ability(G.P_CENTERS.c_base, true, nil)
		end
	end
}

SMODS.Enhancement {
	key = 'platinum',
	loc_txt = {
		name = 'Platinum Card',
		text = {
			"{C:money}+1{} Interest Cap at the", 
            "end of round",
            "if {C:attention}held in hand{}",
		}
	},
	pos = { x = 3, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = 0,
	discovered = true,
	atlas = 'enhancement',
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = { key = "may_interest_tutorial", set = "Other" }
	end,
	calculate = function(self, card, context)
		if context.playing_card_end_of_round and context.cardarea == G.hand then
			return {
				card = card, 
				message = '+1 Interest Cap', 
				colour = G.C.MONEY,
				func = function()
					may.ease_interest_cap(-1, 1)
				end 
			} 
		end
	end,
    in_pool = function(self, args)
        return G.GAME.may_endless_mode, { allow_duplicates = true }
    end
}

SMODS.Enhancement {
	key = 'scorched',
	loc_txt = {
		name = 'Scorched Card',
		text = { 
            {
				"{C:mult}Fixed{} {C:green}1 in 2{} to", 
			    "{C:planet}level up{} a {C:attention}random{}",
			    "{C:purple}Poker Hand{} when {C:mult}discarded{}",
            }, 
		}
	},
	sub_text = {
		{
			text = {'Art: HuyCorn'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 4, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = .1,
	discovered = true,
	atlas = 'enhancement',
	calculate = function(self, card, context)
		if context.discard and context.other_card == card and SMODS.pseudorandom_probability(card, "may_scorched", 1, 2, "Scorched", true) then
			local hand = may.rndhand()
			may.th(hand)
			level_up_hand(card, hand, nil, 1)
			may.ch()
		end
	end
}

SMODS.Enhancement {
	key = 'crystal',
	loc_txt = {
		name = 'Crystal Card',
		text = {
            {
			    '{C:money}+$4{} when scored',
				'{C:attention}Suitless{}, {C:attention}Rankless{}, {C:green}always{} scores', 
            }, 
		}
	},
	sub_text = {
		{
			text = {'Art: HuyCorn'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 5, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = .4,
	discovered = true,
    shatters = true,
	atlas = 'enhancement',
	replace_base_card = true, 
	no_rank = true, 
	no_suit = true,
	always_scores = true,
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.main_scoring then
			return {
				p_dollars = 4
			}
		end
	end, 
	draw = function(self, card, layer)
		if (layer == 'card' or layer == 'both') and card.sprite_facing == 'front' then
			card.children.center:draw_shader('voucher', nil, card.ARGS.send_to_shader)
		end
	end
}

SMODS.Enhancement {
	key = 'cardboard',
	loc_txt = {
		name = 'Cardboard Card',
		text = {
            {
			    "If {C:attention}held in hand{} after hand is played, give all other",
			    "{C:dark_edition}Cardboard Cards{} {C:attention}held in hand{}",
			    "{C:chips}+Chips{} equal to {X:green,C:white}X3{} their {C:attention}Nominal Chips{}"
            }, 
		}
	},
	sub_text = {
		{
			text = {'Art: HuyCorn'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 6, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = .3,
	discovered = true,
	loc_vars = function(self, info_queue, card)
		return { vars = { (G.GAME.probabilities.normal or 1) } }
	end, 
	atlas = 'enhancement',
	calculate = function(self, card, context)
		if context.after and context.cardarea == G.hand then
			for k, v in pairs(G.hand.cards) do
				if SMODS.has_enhancement(v, 'm_may_cardboard') and v ~= card then
					v.ability.perma_bonus = (v.ability.perma_bonus or 0) + (v:may_get_nominal_chips() * 3)
					card_eval_status_text(card, 'extra', nil, nil, nil, { message = {'Upgraded!'}, colour = G.C.CHIPS, delay = 0.45, sound = 'may_permabonus' })
				end
			end
		end
	end
}

SMODS.Enhancement {
	key = 'shadow',
	loc_txt = {
		name = 'Shadow Card',
		text = {
			{
			    "{C:attention}Before scoring{}, add {C:mult}+3{} Mult",
			    "to all cards {C:attention}held in hand{}",
			    "if played"
			}, 
		}
	},
	sub_text = {
		{
			text = {'Art: HuyCorn'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 7, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = 0,
	discovered = true,
	loc_vars = function(self, info_queue, card)
		return { vars = { (G.GAME.probabilities.normal or 1) } }
	end, 
	atlas = 'enhancement',
	calculate = function(self, card, context)
		if context.before then
			if #SMODS.find_card('j_may_corey') == 0 then 
				if card.area == G.play then
					for k, v in pairs(G.hand.cards) do
						v.ability.perma_mult = (v.ability.perma_mult or 0) + 3
						card_eval_status_text(v, 'extra', nil, nil, nil, { message = 'Upgraded!', colour = G.C.MULT, delay = 0.45, sound = 'may_permabonus' })
					end
				end 
			else
				if card.area == G.play or card.area == G.hand or card.area == G.deck then
					for k, v in pairs(G.hand.cards) do
						v.ability.perma_mult = (v.ability.perma_mult or 0) + 3
						card_eval_status_text(v, 'extra', nil, nil, nil, { message = 'Upgraded!', colour = G.C.MULT, delay = 0.45, sound = 'may_permabonus' })
					end
				end 
			end
		end
	end
}

SMODS.Enhancement {
	key = 'titanium',
	loc_txt = {
		name = 'Titanium Card',
		text = {
			"If {C:attention}held in hand{}, {X:chips,C:white}+X0.2{} Chips", 
			"per {C:attention}Titanium Card{} in played hand"
		}
	},
	pos = { x = 8, y = 0 },
	unlocked = true,
	replace_base_card = false,
	weight = .3,
	discovered = true,
	atlas = 'enhancement',
	calculate = function(self, card, context)
		if context.cardarea == G.hand and context.main_scoring then
			local num = 0
			for k, v in pairs(G.play.cards) do
				if SMODS.has_enhancement(v, 'm_may_titanium') then
					num = num + 1
				end
			end 
			if num > 0 then
				return {
					x_chips = 1 + (num * 0.2), 
                	card = card,
				}
			end
		end
	end, 
}

SMODS.Enhancement {
	key = 'geometric',
	loc_txt = {
		name = 'Geometric Card',
		text = {
            {
			    "Gives {X:mult,C:white}XMult{} equal to", 
				"{X:mult,C:white}#1#{}"
            },
		}
	}, 
	sub_text = {
		{
			text = {'Art: HuyCorn'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	pos = { x = 0, y = 0 },
	unlocked = true,
	weight = 0.25,
	discovered = true,
	atlas = 'enhancement',
	loc_vars = function(self, info_queue, card)
		return { vars = { '(played hand level ^ 0.1)' } }
	end,
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.main_scoring then
			return {
				x_mult = G.GAME.hands[context.scoring_name].level ^ 0.1
			}
		end
	end
}

SMODS.Enhancement {
	key = 'fortune',
	loc_txt = {
		name = 'Fortune Card',
		text = {
			'{C:money}+$5{} per held', 
            '{C:mult}non-{}{C:dark_edition}Negative{} {C:purple}Tarot Card{}', 
			'before scoring if {C:attention}card{} scores',
            '{C:inactive}Currently{} {C:money}+$#1#{}'
		}
	},
	pos = { x = 12, y = 0 },
	unlocked = true,
	weight = 0,
	discovered = true,
	atlas = 'enhancement',
    loc_vars = function(self, info_queue, card)
        local amount = 0
        if G.consumeables then 
			for k, v in pairs(G.consumeables.cards) do
                if v:gc().set == 'Tarot' and ((not v.edition) or (v.edition and v.edition.key ~= 'e_negative')) then 
                    amount = amount + v:getQty()
                end
            end
        end
        return { vars = { amount * 5 } }
    end, 
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.before and table_hasvalue(context.scoring_hand, card) then
            local amount = 0
			for k, v in pairs(G.consumeables.cards) do
                if v:gc().set == 'Tarot' and ((not v.edition) or (v.edition and v.edition.key ~= 'e_negative')) then 
                    amount = amount + v:getQty()
                end
            end
			return {
				p_dollars = amount * 5, 
                card = card,
			}
		end
	end, 
}