-- Editions

SMODS.Edition {
	key = "shimmering",
	loc_txt = {
		name = "Shimmering",
		label = "Shimmering",
		text = {
			"{C:chips}+10{} Chips and {C:mult}+15{} Mult"
		}
	},
	shader = 'shimmering',
	discovered = true,
	badge_colour = HEX('ffc9ff'),
	sound = { sound = "may_e_shimmering", per = 1, vol = 0.9 },
	unlocked = true,
	config = { mult = 15, chips = 10 },
	in_shop = true,
	weight = 10,
	extra_cost = 4,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			return {
				chips = self.config.chips,
				mult = self.config.mult
			}
		end
	end
}

SMODS.Edition {
	key = "magenta",
	loc_txt = {
		name = "Magenta",
		label = "Magenta",
		text = {
			may.hyp(1, 'score', '^1.05').." Score",
		}
	},
	sub_text = {
		{
			text = {'Shader: Superb Thing'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	shader = 'magenta',
	discovered = true,
	badge_colour = HEX('9649cc'),
	sound = { sound = "may_e_magenta", per = 1, vol = 0.9 },
	unlocked = true,
	config = { e_score = 1.05 },
	in_shop = true,
	weight = 6,
	extra_cost = 5,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.after and (context.cardarea == G.play or context.cardarea == G.consumeables or context.cardarea == G.jokers) then
			G.E_MANAGER:add_event(Event({func = function() 
				G.GAME.chips = to_big(G.GAME.chips):arrow(1, 1.05)
				G.HUD:get_UIE_by_ID('chip_UI_count'):juice_up(0.4, 0.4)
			return true end}))
			card_eval_status_text(card, 'jokers', nil, percent, nil, {message = "^"..self.config.e_score.." Score", colour =  G.C.EDITION, edition = true})
		end
	end, 
	in_pool = function(self, args)
		return G.GAME.may_endless_mode, { allow_duplicates = true }
	end
}

SMODS.Edition {
	key = "laminated",
	loc_txt = {
		name = "Laminated",
		label = "Laminated",
		text = {
			"{C:chips}+10{} Chips and {C:mult}+3{} Mult",
			"per {C:dark_edition}Laminated{} card in card area",
			"{C:inactive}Currently{} {C:chips}+#2#{} {C:inactive}Chips and{} {C:mult}+#1#{} {C:inactive}Mult{}",
		}
	},
	shader = 'laminated',
	discovered = true,
	badge_colour = HEX('ffc9ff'),
	sound = { sound = "may_e_laminated", per = 1, vol = 0.9 },
	unlocked = true,
	config = { mult = 3, chips = 10 },
	in_shop = true,
	weight = 25,
	extra_cost = 3,
	apply_to_float = true,
	loc_vars = function(self, info_queue, card)
		local amount = 0
		if G.GAME.blind and card.area then
			for k, v in ipairs(card.area.cards) do
				if v.edition and v.edition.key == 'e_may_laminated' then
					amount = amount + 1
				end
			end
		end
		if Engulf and card and card.gc then
			if Engulf.table_contains(Engulf.AllowedSets, card:gc().set) or Engulf.table_contains(Engulf.AllowedKeys, card:gc().key) and not Engulf.table_contains(Engulf.CardBlacklist, card:gc().key) then 
				info_queue[#info_queue + 1] = { key = "may_enf_laminated", set = "Other" } 
			end
		end
		return { vars = { self.config.mult * amount, self.config.chips * amount }, }
	end,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			local count = 0
			for k, v in pairs(card.area.cards) do
				if v.edition and v.edition.key == 'e_may_laminated' then
					count = count + 1
				end
			end
			return {
				chips = self.config.chips * count,
				mult = self.config.mult * count
			}
		end
	end
}

SMODS.Edition {
	key = "alloy",
	loc_txt = {
		name = "Alloy",
		label = "Alloy",
		text = {
			"{X:mult,C:white}+X0.15{} Mult per {C:attention}Steel Card{}",
			"in full deck",
			may.pager(60),
			"{C:money}+$0.5{} per {C:attention}Gold Card{}",
			"in full deck",
			may.pager(60),
			"{C:inactive}Currently{} {X:mult,C:white}X#1#{} {C:inactive}Mult and{} {C:money}+$#2#{}",
			" ", 
			"{X:purple,C:white,E:1}Endless{}"
		}
	},
	sub_text = {
		{
			text = {'Shader: Superb Thing'}, 
			colours = {G.C.PURPLE}
		}, 
	}, 
	shader = 'alloy',
	discovered = true,
	badge_colour = HEX('cccccc'),
	sound = { sound = "may_e_alloy", per = 1, vol = 0.9 },
	unlocked = true,
	config = { x_mult = 0.15, p_dollars = 0.5 },
	in_shop = true,
	weight = 5,
	extra_cost = 10,
	apply_to_float = true,
	loc_vars = function(self, info_queue, card)
		local steel = 0
		local gold = 0
		if G.GAME.blind then
			for k, v in ipairs(G.playing_cards) do
				if SMODS.has_enhancement(v, 'm_steel') then
					steel = steel + 1
				elseif SMODS.has_enhancement(v, 'm_gold') then
					gold = gold + 1
				end
			end
		end
		return { vars = { 1 + (self.config.x_mult * steel), gold * self.config.p_dollars }, }
	end,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			local steel = 0
			local gold = 0
			for k, v in ipairs(G.playing_cards) do
				if SMODS.has_enhancement(v, 'm_steel') then
					steel = steel + 1
				elseif SMODS.has_enhancement(v, 'm_gold') then
					gold = gold + 1
				end
			end
			return {
				x_mult = 1 + (self.config.x_mult * steel), 
				p_dollars = gold * self.config.p_dollars
			}
		end
	end, 
    in_pool = function(self, args)
        return G.GAME.may_endless_mode, { allow_duplicates = true }
    end
}

SMODS.Edition {
	key = "amber",
	loc_txt = {
		name = "Amber",
		label = "Amber",
		text = {
			"{C:chips}+75{} Chips and {C:mult}-5{} Mult"
		}
	},
	shader = 'amber',
	discovered = true,
	badge_colour = HEX('854711'),
	sound = { sound = "may_e_amber", per = 1, vol = 1 },
	unlocked = true,
	config = { mult = -5, chips = 75 },
	in_shop = true,
	weight = 10,
	extra_cost = 4,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			return {
				chips = self.config.chips,
				mult = self.config.mult,
			}
		end
	end
}

SMODS.Edition {
	key = "goldfoil",
	loc_txt = {
		name = "Goldfoil",
		label = "Goldfoil",
		text = {
			"{C:money}+$5{}", 
		}
	},
	shader = 'goldfoil',
	discovered = true,
	badge_colour = HEX('ffd561'),
	sound = { sound = "may_e_goldfoil", per = 1, vol = 0.9 },
	unlocked = true,
	config = { p_dollars = 5 },
	in_shop = true,
	weight = 8,
	extra_cost = 6,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			return {
				dollars = 5
			}
		end
	end
}

SMODS.Edition {
	key = "neon",
	loc_txt = {
		name = "Neon",
		label = "Neon",
		text = {
			"{C:money}+$0.2{} per {C:attention}owned card{}",
			"with an {C:dark_edition}Edition{}",
			"{C:inactive}Currently{} {C:money}+$#1#{}",
		}
	},
	sub_text = {
		{
			text = {'Shader: Superb Thing'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	shader = 'neon',
	discovered = true,
	badge_colour = HEX('000000'),
	sound = { sound = "may_e_neon", per = 1, vol = 0.9 },
	unlocked = true,
	in_shop = true,
	weight = 5,
	extra_cost = 9,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) or (context.using_consumeable and context.consumeable == card) then
			local amount = 0
			for k, v in ipairs(G.jokers.cards) do
				if v.edition then
					amount = amount + 1
				end
			end
			for k, v in ipairs(G.consumeables.cards) do
				if v.edition then
					amount = amount + 1
				end
			end
			for k, v in ipairs(G.playing_cards) do
				if v.edition then
					amount = amount + 1
				end
			end
			return {
				dollars = (amount or 0) * 0.2
			}
		end
	end,
	loc_vars = function(self, info_queue, card)
		local amount = 0
		if G.GAME.blind then
			for k, v in ipairs(G.jokers.cards) do
				if v.edition then
					amount = amount + 1
				end
			end
			for k, v in ipairs(G.consumeables.cards) do
				if v.edition then
					amount = amount + 1
				end
			end
			for k, v in ipairs(G.playing_cards) do
				if v.edition then
					amount = amount + 1
				end
			end
		end
		return { vars = { (amount or 0) * 0.2 }, }
	end
}

SMODS.Edition {
	key = "dichromatic",
	loc_txt = {
		name = "Dichromatic",
		label = "Dichromatic",
		text = {
			"{X:chips,C:white}X0.2{} Chips",
			may.hyp(1, 'mult', '^1.3').." Mult",
			" ", 
			"{X:purple,C:white,E:1}Endless{}"
		}
	},
	sub_text = {
		{
			text = {'Shader: Superb Thing'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	shader = 'dichromatic',
	discovered = true,
	badge_colour = HEX('ff0000'),
	sound = { sound = "may_e_dichromatic", per = 1, vol = 1 },
	unlocked = true,
	config = { e_mult = 1.4, x_chips = 0.2 },
	in_shop = true,
	weight = 6,
	extra_cost = 7,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			return {
				x_chips = 0.2,
				e_mult = 1.3,
			}
		end
	end, 
	in_pool = function(self, args)
		return G.GAME.may_endless_mode, { allow_duplicates = true }
	end
}

SMODS.Edition {
	key = "inverted",
	loc_txt = {
		name = "Inverted",
		label = "Inverted",
		text = {
			"{C:money}+0.03{} Interest",
			" ", 
			"{X:purple,C:white,E:1}Endless{}"
		}
	},
	sub_text = {
		{
			text = {'Shader: Superb Thing'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	shader = 'inverted',
	discovered = true,
	badge_colour = HEX('555555'),
	sound = { sound = "may_e_inverted", per = 1, vol = 0.9 },
	unlocked = true,
	in_shop = true,
	weight = 4,
	extra_cost = 8,
	apply_to_float = true,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = "may_interest_tutorial", set = "Other" }
		if Engulf and card and card.gc then
			if Engulf.table_contains(Engulf.AllowedSets, card:gc().set) or Engulf.table_contains(Engulf.AllowedKeys, card:gc().key) and not Engulf.table_contains(Engulf.CardBlacklist, card:gc().key) then 
				info_queue[#info_queue + 1] = { key = "may_enf_inverted", set = "Other" } 
			end 
		end
		return {}
    end,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			return {
				message = '+0.03 Interest',
				colour = G.C.EDITION, 
				func = function()
					may.ease_interest(-1, 0.03) 
				end
			}
		end
	end, 
	in_pool = function(self, args)
		return G.GAME.may_endless_mode, { allow_duplicates = true }
	end 
}


SMODS.Edition {
	key = "radioactive",
	loc_txt = {
		name = "Radioactive",
		label = "Radioactive",
		text = {
			"{C:attention}Retrigger{} this card",
			" ", 
			"{X:purple,C:white,E:1}Endless{}"
		}
	},
	shader = 'radioactive',
	discovered = true,
	badge_colour = HEX('82e66e'),
	sound = { sound = "may_e_radioactive", per = 1, vol = 2 },
	unlocked = true,
	config = { repetitions = 1 },
	in_shop = true,
	weight = 1,
	extra_cost = 12,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.other_card == card and ((context.repetition and context.cardarea == G.play) or (context.retrigger_joker_check and not context.retrigger_joker)) and not context.using_consumeable then
			return {
				message = 'Again!',
				repetitions = (card and card.edition and card.edition.repetitions or self.config.repetitions),
				card = card,
			}
		end
	end, 
	in_pool = function(self, args)
		return G.GAME.may_endless_mode, { allow_duplicates = true }
	end 
}

SMODS.Edition {
	key = "hypnotic",
	loc_txt = {
		name = "Hypnotic",
		label = "Hypnotic",
		text = {
			"{C:mult,X:gray}=(Chips^1.3){} Mult",
		}
	},
	sub_text = {
		{
			text = {'Shader: Oiiman'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	shader = 'hypnotic',
	discovered = true,
	badge_colour = SMODS.Gradients.may_col_big_operator,
	sound = { sound = "may_e_hypnotic", per = 1, vol = 0.9 },
	unlocked = true,
	in_shop = true,
	weight = 1,
	extra_cost = 10,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			return {
				eq_mult = to_big(hand_chips):arrow(1, 1.3)
			}
		end
	end, 
	in_pool = function(self, args)
		return G.GAME.may_endless_mode, { allow_duplicates = true }
	end
}

SMODS.Edition {
	key = "vignette",
	loc_txt = {
		name = "Vignette",
		label = "Vignette",
		text = {
			"{C:purple}+5{} Chips & Mult",
			"{X:purple,C:white}X1.2{} Chips & Mult",
		}
	},
	sub_text = {
		{
			text = {'Shader: fokuto'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	shader = 'vignette',
	discovered = true,
	badge_colour = HEX('aaaaaa'),
	config = { mult = 5, chips = 5, x_mult = 1.2, x_chips = 1.2 },
	sound = { sound = "may_e_vignette", per = 1, vol = 0.9 },
	unlocked = true,
	in_shop = true,
	weight = 6,
	extra_cost = 5,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			return {
				chips = 5, 
				mult = 5,
				x_chips = 1.2, 
				x_mult = 1.2,
			}
		end
	end, 
}

SMODS.Edition{
	key = "print",
	loc_txt = {
		name = "Print",
		label = "Print",
		text = {
			"Card is {X:money,C:white}80%{} cheaper"
		}
	},
	shader = 'print',
	discovered = true,
	badge_colour = HEX('aaaaaa'),
	sound = { sound = "may_e_print", per = 1, vol = 0.9 },
	unlocked = true,
	in_shop = true,
	weight = 3,
	extra_cost = 0,
	apply_to_float = true,
}

SMODS.Edition{
	key = "metallic",
	loc_txt = {
		name = "Metallic",
		label = "Metallic",
		text = {
			"{C:mult}Destroying{} this card in any way",
			"has a {C:mult}fixed{} {C:green}50%{} chance",
			"of {C:green}success{}",
		}
	},
	sub_text = {
		{
			text = {'Shader: Oiiman'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	shader = 'metallic',
	discovered = true,
	badge_colour = HEX('aaaaaa'),
	sound = { sound = "may_e_metallic", per = 1, vol = 0.7 },
	unlocked = true,
	in_shop = true,
	weight = 1,
	extra_cost = 11,
	apply_to_float = true,
}

SMODS.Edition{
	key = "nostalgic",
	loc_txt = {
		name = "Nostalgic",
		label = "Nostalgic",
		text = {
            "{X:chips,C:white}X1.3{} Chips and {C:money}+$2{}"
		}
	},
	shader = 'nostalgic',
	discovered = true,
	badge_colour = HEX('d1a54d'),
	sound = { sound = "may_e_nostalgic", per = 1, vol = 0.9 },
	unlocked = true,
	in_shop = true,
	weight = 5,
	extra_cost = 8,
	apply_to_float = true,
	config = { x_chips = 1.3, p_dollars = 2 },
    calculate = function(self, card, context)
        if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			return {
				x_chips = self.config.x_chips,
				p_dollars = self.config.p_dollars
			}
		end
    end
}

SMODS.Edition {
	key = "twilight",
	loc_txt = {
		name = "Twilight",
		label = "Twilight",
		text = {
			"{C:purple}+#1#{} Chips & Mult", 
			may.pager(60),
			"Scales up {C:dark_edition}exponentially{} and {C:green}globally{}", 
			"when any card with {C:dark_edition}Twilight Edition{}", 
			"is triggered", 
			may.pager(60),
			"Does {C:mult}not{} {C:green}scale{}", 
			"when triggered by {C:attention}playing cards{}", 
		}
	},
	sub_text = {
		{
			text = {'Shader: Oiiman'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	shader = 'twilight',
	discovered = true,
	badge_colour = HEX('880000'),
	sound = { sound = "may_e_twilight", per = 1, vol = 1 },
	unlocked = true,
	loc_vars = function(self, info_queue, card)
		if Engulf and card and card.gc then
			if Engulf.table_contains(Engulf.AllowedSets, card:gc().set) or Engulf.table_contains(Engulf.AllowedKeys, card:gc().key) and not Engulf.table_contains(Engulf.CardBlacklist, card:gc().key) then
				info_queue[#info_queue + 1] = { key = "may_enf_twilight", set = "Other" } 
			end
		end
		return { vars = { G.GAME.may_twilight_amount or 5 } }
	end,
	calculate = function(self, card, context)
		if context.pre_joker then
			local previous = G.GAME.may_twilight_amount or 5
			G.GAME.may_twilight_amount = math.min(1e300, ((G.GAME.may_twilight_amount or 5) ^ 1.05))
			return {
				mult = previous,
				chips = previous,
			}
		end
		if context.main_scoring and context.cardarea == G.play then 
			return {
				mult = (G.GAME.may_twilight_amount or 5),
				chips = (G.GAME.may_twilight_amount or 5),
			}
		end
	end,
	in_shop = true,
	weight = 6,
	extra_cost = 5,
	apply_to_float = true,
} 

SMODS.Edition {
	key = "cosmic",
	loc_txt = {
		name = "Cosmic",
		label = "Cosmic",
		text = {
			"{C:planet}Level up{} played {C:purple}Poker Hand{}",
			"before scoring",
			"On {C:attention}playing cards{}, effect is", 
			"{C:green}triggered{} if the card is {C:attention}played{}"
		}
	},
	shader = 'cosmic',
	discovered = true,
	badge_colour = HEX('117b9c'),
	sound = { sound = "may_e_cosmic", per = 1, vol = 0.9 },
	unlocked = true,
    loc_vars = function(self, info_queue, card)
		if Engulf and card and card.gc then
			if Engulf.table_contains(Engulf.AllowedSets, card:gc().set) or Engulf.table_contains(Engulf.AllowedKeys, card:gc().key) and not Engulf.table_contains(Engulf.CardBlacklist, card:gc().key) then 
				info_queue[#info_queue + 1] = { key = "may_enf_cosmic", set = "Other" } 
			end
		end
        return {}
    end, 
	calculate = function(self, card, context)
		if context.before and (context.cardarea == G.play or context.cardarea == G.jokers) then
			level_up_hand(card, context.scoring_name, nil, 1)
		end
	end,
	in_shop = true,
	weight = 5,
	extra_cost = 7,
	apply_to_float = true,
	in_pool = function(self, args)
        return G.GAME.may_endless_mode, { allow_duplicates = true }
    end
}

SMODS.Edition {
	key = "light",
	loc_txt = {
		name = "Light",
		label = "Light",
		text = {
			"{C:purple}+150{} Chips & Mult",
			"{X:purple,C:white}X15{} Chips & Mult",
			may.hyp(1, 'multchips', '^1.5').." Chips & Mult",
			"{C:attention}Retrigger{} this card", 
			" ", 
			"{X:purple,C:white,E:1}Endless{}"
		}
	},
	sub_text = {
		{
			text = {'Shader: Oiiman'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	shader = 'light',
	discovered = true,
	badge_colour = HEX('dddd11'),
	sound = { sound = "may_e_light", per = 1, vol = 0.9 },
	unlocked = true,
	config = { mult = 150, chips = 150, x_mult = 15, x_chips = 15, e_mult = 1.5, e_chips = 1.5, repetitions = 1 },
	in_shop = true,
	weight = 0.25,
	extra_cost = 45,
	apply_to_float = true,
	calculate = function(self, card, context)
		if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
			return {
				chips = self.config.chips,
				mult = self.config.mult,
				x_chips = self.config.x_chips,
				x_mult = self.config.x_mult,
				e_chips = self.config.e_chips,
				e_mult = self.config.e_mult,
			}
		end
		if context.other_card == card and ((context.repetition and context.cardarea == G.play) or (context.retrigger_joker_check and not context.retrigger_joker)) and not context.using_consumeable then
			return {
				message = 'Again!',
				repetitions = (card and card.edition and card.edition.repetitions or self.config.repetitions),
				card = card,
			}
		end
	end, 
	in_pool = function(self, args)
		return G.GAME.may_endless_mode, { allow_duplicates = true }
	end 
}