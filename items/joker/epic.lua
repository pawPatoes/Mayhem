-- Epic jokers

SMODS.Joker {
	key = 'poker',
	loc_txt = {
		name = 'POKER',
		text = {
			{
				"{C:green}Scoring{} {C:attention}cards{} give {X:attention,C:white}X#1#{} Blind Size {C:attention}before scoring{}",
				may.pager(),
                "Played {C:hearts}Hearts{} give {C:mult}+#2#{} Mult", 
                "Played {C:diamonds}Diamonds{} give {C:money}+$#3#{}", 
                "Played {C:clubs}Clubs{} give {X:chips,C:white}X#4#{} Chips", 
                "Played {C:spades}Spades{} give {C:chips}+#5#{} Chips", 
				may.pager(),
                may.hyp(1, 'mult', '^#6#').." Mult if played hand contains {C:attention}all suits{} above", 
				may.pager(),
                "{C:planet}Level up{} a {C:green}random{} {C:purple}Poker Hand{} by {C:attention}#7#{}", 
                "when a {C:attention}consumable{} is {C:attention}used{}", 
                "{C:green}Additional{} {C:planet}+#8#{} levels if used consumable", 
                "is a {C:planet}Planet Card{}", 
				may.pager(), 
				"{C:inactive}Hand level-ups are silent{}"
			},
		}
	},
	sub_text = {
		{
			text = {'Music: Rolling Sky'}, 
			colours = {G.C.CHIPS}
		}, 
		{
			text = {'Thematic Idea: Rolling Sky'}, 
			colours = {G.C.FILTER}
		}, 
	},
	config = { extra = { x_blind_size = 0.95, mult = 25, p_dollars = 3, x_chips = 1.75, hand_chips = 100, e_mult = 1.2, levels = 0.5, add_levels = 0.25 } },
	pos = { x = 7, y = 8 },
	cost = 18,
	rarity = may.epic_key,
	unlocked = true,
	discovered = true,
	blueprint_compat = true,
	demicoloncompat = true,
	atlas = 'joker2',
	attributes = {
		'xblindsize', 
		'suit', 
		'hearts', 
		'diamonds', 
		'clubs', 
		'spades', 
		'mult', 
		'economy', 
		'x_chips', 
		'chips', 
		'emult', 
		'planet',
	}, 
	loc_vars = function(self, info_queue, card)
        return {vars = { card.ability.extra.x_blind_size, card.ability.extra.mult, card.ability.extra.p_dollars, card.ability.extra.x_chips, card.ability.extra.hand_chips, card.ability.extra.e_mult, card.ability.extra.levels, card.ability.extra.add_levels }}
    end,
    calculate = function(self, card, context)
		if (context.individual and context.cardarea == G.play) or (context.individual and context.cardarea == G.play and context.blueprint) then
			if context.other_card:is_suit('Diamonds') then
				return {
					p_dollars = card.ability.extra.p_dollars,
					card = card,
				}
			elseif context.other_card:is_suit('Hearts') then 
                return {
                    mult = card.ability.extra.mult, 
                    card = card
                }
            elseif context.other_card:is_suit('Spades') then 
                return {
                    chips = card.ability.extra.hand_chips, 
                    card = card
                }
            elseif context.other_card:is_suit('Clubs') then 
                return {
                    x_chips = card.ability.extra.x_chips, 
                    card = card
                }
            end
		end
        if context.before and context.cardarea == G.jokers then 
            if context.scoring_hand then 
                for k, v in pairs(context.scoring_hand) do
                    G.E_MANAGER:add_event(Event({trigger = "after", delay = 0.2, func = function()
                        G.GAME.blind.chips = G.GAME.blind.chips * card.ability.extra.x_blind_size
                        G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
                        play_sound('may_blind_size')
                        v:juice_up(0.3, 0.5)
                        card:juice_up(0.3, 0.5)
                    return true end})) 
                end 
            end
        end
        if context.joker_main then 
            local found = { heart = false, spade = false, diamond = false, club = false }
            local found_all = false
            for k, v in pairs(G.play.cards) do
                if v:is_suit('Hearts') then 
                    found.heart = true
                elseif v:is_suit('Spades') then
                    found.spade = true 
                elseif v:is_suit('Diamonds') then 
                    found.diamond = true
                elseif v:is_suit('Clubs') then
                    found.club = true 
                end
            end
            if found.heart and found.spade and found.diamond and found.club then 
                return {
                    e_mult = card.ability.extra.e_mult,
                    card = card
                }
            end
        end
        if context.using_consumeable then 
            level_up_hand(card, may.rndhand(), true, card.ability.extra.levels + (context.consumeable:gc().set == 'Planet' and card.ability.extra.add_levels or 0))
        end
		if context.forcetrigger then
			return {
                e_mult = card.ability.extra.e_mult,
                card = card
            }
		end
	end
}

SMODS.Joker {
	key = 'daredevil',
	loc_txt = {
		name = 'Daredevil',
		text = {
			{
				"When {C:attention}Blind{} is selected, set",
				"{C:dark_edition}Score Operator{} to {C:may_prismatic}G{}", 
				"{X:may_col_huge_operator_alt,C:white}#1#{} Blind Size", 
				may.pager(),
				"{C:inactive}G = #2#, currently #3# Blind Size{}"
			},
			may.add_fusion_text('Omniversal Catalyst', 'Party Time')
		}
	},
	config = { extra = { blindmult = 5 } },
	pos = { x = 1, y = 7 },
	cost = 14,
	rarity = may.epic_key,
	unlocked = true,
    endless = true,
	discovered = true,
	blueprint_compat = false,
	demicoloncompat = false,
	atlas = 'joker1',
	attributes = {
		'hands', 
		'chance', 
		'xblindsize'
	}, 
	loc_vars = function(self, info_queue, card)
		may.tut_tip(info_queue, 'global_op')
        return { vars = { '{G}(10 ^ ((G + 1) X 15))', may.global_op(), '{'..may.global_op()..'}'..(10 ^ ((may.global_op() + 1) * 15)) } }
    end,
    calculate = function(self, card, context)
		if context.setting_blind then
			G.GAME.blind.chips = to_big(G.GAME.blind.chips):arrow(may.global_op(), 10 ^ (may.global_op() * 15))
			if may.get_score_operator() ~= may.global_op() then
				may.change_operator(may.global_op() - may.get_score_operator())
			end
		end
	end,
    in_pool = function(self, args)
        return G.GAME.may_endless_mode, { allow_duplicates = false }
    end
}

SMODS.Joker {
	key = 'cacophonous',
	loc_txt = {
		name = 'Cacophonous',
		text = {
			"{X:mult,C:white}+X#1#{} Mult per owned {C:attention}Joker{}",
			"{C:attention}Increases{} by {X:mult,C:white}+X#2#{} when a {C:attention}Joker{} is {C:money}bought{}",
			"{C:inactive}Currently X#3# Mult{}"
		}
	},
	config = { extra = { Xmult = 0.3, Xmult_gain = 0.1, } },
	rarity = may.epic_key,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 3, y = 6 },
	cost = 12,
	attributes = {
		'xmult', 
		'scaling', 
		'joker'
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.Xmult, card.ability.extra.Xmult_gain, G.jokers and ((#(G.jokers.cards or {})*card.ability.extra.Xmult) + 1) or 0 } }
	end,
	calculate = function(self, card, context) 
		if context.joker_main and (card.ability.extra.Xmult * #G.jokers.cards) + 1 > 1 then
			return {
				Xmult_mod = ((card.ability.extra.Xmult * #G.jokers.cards) + 1),
				message = "X"..((card.ability.extra.Xmult * #G.jokers.cards) + 1).." Mult",
				card = card,
				colour = G.C.RED,		
			}
		end
		if (context.buying_card and context.card.ability.set == 'Joker' and context.card ~= card) or context.forcetrigger then
			SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "Xmult",
                scalar_value = "Xmult_gain",
				scaling_message = {
                    colour = G.C.MULT, 
					message = localize('k_upgrade_ex')
				}
             })
		end
	end
}

SMODS.Joker {
	key = '3d_joker',
	loc_txt = {
		name = '3D Joker',
		text = {
			"Played {C:attention}3s{} give", 
			may.hyp(1, 'mult', '^#1#').." Mult when scored",
		}
	},
	config = { extra = { Emult = 1.13 } },
	rarity = may.epic_key,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	pos = { x = 4, y = 7 },
	cost = 12,
	attributes = {
		'emult', 
		'three'
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.Emult } }
	end,
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then
			if context.other_card:get_id() == 3 then
				return {
					e_mult = card.ability.extra.Emult,
					message_card = card
				}
			end
		end
		if context.forcetrigger then
			return {
				e_mult = card.ability.extra.Emult,
				message_card = card	
			}
		end
	end
}

SMODS.Joker {
	key = 'schematicum',
	loc_txt = {
		name = 'Schematicum',
		text = {
			{
				"{C:attention}Retrigger{} adjacent copies of", 
				"{C:attention}Blueprint{} and {C:attention}Brainstorm #1#{} time",
			},
		}
	},
	sub_text = {
		{
			text = {'Art: FirstTry'}, 
			colours = {G.C.PURPLE}
		}, 
	},  
	config = { extra = { retrigger = 1 } },
	pos = { x = 6, y = 1 },
	cost = 15,
	rarity = may.epic_key,
	atlas = 'joker2',
	blueprint_compat = false,
	demicoloncompat = false,
	attributes = {
		'retrigger'
	}, 
    loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.j_blueprint
		info_queue[#info_queue + 1] = G.P_CENTERS.j_brainstorm
		return { vars = { card.ability.extra.retrigger } }
    end,
    calculate = function(self, card, context)
		if context.retrigger_joker_check and not context.retrigger_joker then
			local left 
			local right
			for i = 1, #G.jokers.cards do 
				if G.jokers.cards[i] == card then
					if G.jokers.cards[i + 1] then
						right = G.jokers.cards[i + 1]
					end
				    if G.jokers.cards[i - 1] then
						left = G.jokers.cards[i - 1]
					end
				end
			end
			if context.other_card and context.other_card.gc and (context.other_card:gc().key == 'j_blueprint' or context.other_card:gc().key == 'j_brainstorm') then
				if context.other_card == right or context.other_card == left then
				    return {
					    repetitions = card.ability.extra.retrigger,
					    message = localize('k_again_ex'),
					    card = card
				    }
				end
			end
		end
	end
}

SMODS.Joker {
	key = 'kratos_verde',
	loc_txt = {
		name = 'Kratos Verde',
		text = {
			{
				"Played {C:attention}cards{} give {X:chips,C:white}+X#1#{} Chips",
				"when scored per {C:attention}condition{} below that is {C:green}satisfied{}:",
				may.pager(),
				"Card has {C:dark_edition}Lime Seal{}, {C:dark_edition}Radioactive Edition{},",
				"{C:clubs}Clubs{} suit, {C:dark_edition}Super Mult{} / {C:dark_edition}Grid{} / {C:dark_edition}Overgrown{} Enhancement",
				may.pager(),
				"{C:inactive}Base of X1{}",
				may.pager(),
				"{C:inactive,E:1,s:0.7}kratos verde{}"
			},
		}
	},
	sub_text = {
		{
			text = {'Idea: roland_shelby'}, 
			colours = {G.C.MONEY}
		}, 
	}, 
	config = { extra = { x_chips = 0.25 } },
	rarity = may.epic_key,
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	misc_badge = {
		colour = SMODS.Gradients.may_col_opalescent,
		text_colour = G.C.WHITE,
		text = {
			'Sly25 Winner',
			'roland_shelby'
		}
	},
	pos = { x = 8, y = 6 },
	cost = 12,
	attributes = {
		'xchips', 
		'enhancements', 
		'editions', 
		'seals', 
		'clubs', 
	}, 
	loc_vars = function(self, info_queue, card)
		for k, v in pairs({'e_may_radioactive', 'm_may_super_mult', 'm_may_grid', 'm_may_overgrown'}) do
			info_queue[#info_queue + 1] = G.P_CENTERS[v]
		end
		info_queue[#info_queue + 1] = SMODS.Seals['may_lime_seal']
		return { vars = { card.ability.extra.x_chips } }
	end,
	calculate = function(self, card, context) 
		if context.individual and context.cardarea == G.play then
			local num = 0
			if SMODS.has_enhancement(context.other_card, 'm_may_super_mult') or SMODS.has_enhancement(context.other_card, 'm_may_overgrown') or SMODS.has_enhancement(context.other_card, 'm_may_grid') then
				num = num + 1
			end
			if (context.other_card.seal or '') == 'may_lime_seal' then
				num = num + 1
			end
			if context.other_card.edition and context.other_card.edition.key == 'e_may_radioactive' then
				num = num + 1
			end
			if context.other_card:is_suit('Clubs') then
				num = num + 1
			end
			if num ~= 0 then
				return {
					x_chips = 1 + (card.ability.extra.x_chips * num),
					message_card = card
				}
			end
		end
	end
}

SMODS.Joker {
	key = 'voucher_joker',
	loc_txt = {
		name = 'Voucher Joker',
		text = {
            {
			    "{C:attention}+#1#{} Voucher Slot in shop",
            },
		}
	},
	sub_text = {
		{
			text = {'Idea: obs'}, 
			colours = {G.C.MONEY}
		}, 
	}, 
	config = { extra = { slots = 1 } },
	rarity = may.epic_key,
	atlas = 'joker1',
	pos = { x = 3, y = 15 },
	blueprint_compat = false,
	demicoloncompat = false,
	cost = 9,
	attributes = {
		'passive', 
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.slots } }
	end,
	add_to_deck = function(self, card, from_debuff)
		if not from_debuff then
			SMODS.change_voucher_limit(card.ability.extra.slots)
		end
	end,
	remove_from_deck = function(self, card, from_debuff)
		SMODS.change_voucher_limit(-card.ability.extra.slots)
	end,
}

SMODS.Joker {
	key = 'jerrys_bait_shop',
	loc_txt = {
		name = 'Jerry\'s Bait Shop',
		text = {
            {
			    "{X:chips,C:white}X#1#{} Chips", 
				may.pager(),
				"Earn {C:money}$#2#{} when {C:attention}skipping{} a {C:attention}Booster Pack{},", 
				"then {C:green}increase{} the amount by {C:money}+$#3#{} {C:inactive}(max $#4#){}", 
				may.pager(),
				"If {C:money}money{} gain is equal to {C:money}$#4#{},", 
				"increase {X:chips,C:white}XChips{} by {X:chips,C:white}+X#5#{}", 
				"when {C:attention}opening{} a {C:attention}Booster Pack{}",
            }, 
		}
	},
	sub_text = {
		{
			text = {'Art: obs'}, 
			colours = {G.C.PURPLE}
		}, 
		{
			text = {'Idea: obs'}, 
			colours = {G.C.MONEY}
		}, 
	},
	config = { extra = { x_chips = 1.25, p_dollars = 0.25, p_dollars_gain = 0.25, max_p_dollars = 15, x_chips_gain = 0.05 } },
	rarity = may.epic_key,
	atlas = 'joker1',
	pos = { x = 0, y = 10 },
	blueprint_compat = true,
	demicoloncompat = true,
	cost = 12,
	mayday_2026 = true,
	attributes = {
		'xchips',
		'economy', 
		'scaling'
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.x_chips, card.ability.extra.p_dollars, card.ability.extra.p_dollars_gain, card.ability.extra.max_p_dollars, card.ability.extra.x_chips_gain } }
	end,
	calculate = function(self, card, context)
		if context.skipping_booster and context.cardarea == G.jokers then
			local gain = card.ability.extra.p_dollars
			if card.ability.extra.p_dollars < card.ability.extra.max_p_dollars then 
				SMODS.scale_card(card, {
					ref_table = card.ability.extra,
                	ref_value = "p_dollars",
                	scalar_value = "p_dollars_gain",
					scaling_message = {
                    	colour = G.C.MONEY, 
						message = localize('k_upgrade_ex')
					}
            	})
			end
			return {
				p_dollars = gain, 
				card = card
			}
		end
		if context.joker_main then 
			return {
				x_chips = card.ability.extra.x_chips, 
				card = card
			}
		end 
		if context.open_booster and card.ability.extra.p_dollars >= card.ability.extra.max_p_dollars then
			SMODS.scale_card(card, {
				ref_table = card.ability.extra,
            	ref_value = "x_chips",
                scalar_value = "x_chips_gain",
				scaling_message = {
                	colour = G.C.CHIPS, 
					message = localize('k_upgrade_ex')
				}
        	})
		end 
	end 
}

SMODS.Joker {
	key = 'achromatopsia',
	loc_txt = {
		name = 'Achromatopsia',
		text = {
			{
				"At the end of {C:attention}shop{}, {C:mult}remove{} the", 
				"{C:dark_edition}Edition{} of a random {C:attention}Joker{} and", 
				"give all {C:purple}Poker Hands{} {X:mult,C:white}X#1#{} Mult, if possible"
			},
			may.add_fusion_text('Kaleidoscope', 'Spectra Enigmaticum'), 
		}
	},
	rarity = may.epic_key,
	atlas = 'placeholder',
	blueprint_compat = true,
	demicoloncompat = true,
	pos = { x = 3, y = 0 },
	config = { extra = { x_mult = 1.35 } },
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.x_mult } }
	end,
	cost = 10,
	attributes = {
		'modify_card',
	}, 
	calculate = function(self, card, context)
		if context.ending_shop then
			local pool = {}
			for k, v in pairs(G.jokers.cards) do 
				if v.edition then 
					table.insert(pool, v)
				end
			end
			if #pool ~= 0 then 
				local target = pseudorandom_element(pool, pseudoseed('achromatopsia'))
				G.E_MANAGER:add_event(Event({func = function()
					target:juice_up(0.3, 0.5)
					if target ~= card then 
						card:juice_up(0.3, 0.5)
					end
					target:set_edition()
					play_sound('tarot1', 1, 0.7)
				return true end})) 
				may.hand_multchips_all(card, nil, false, nil, {0, card.ability.extra.x_mult})
				may.ch()
			end
		end
	end
}