-- CardSleeves cross-mod

SMODS.Atlas {
	key = "sleeve",
	path = "cm/CardSleeves/sleeve.png",
	px = 73,
	py = 95
}

CardSleeves.Sleeve {
	key = 'orange_sleeve',
	atlas = 'sleeve',
	pos = { x = 1, y = 4 },
	loc_vars = function(self)
		local key
		if self.get_current_deck_key() == "b_may_orange_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key }
	end,
	apply = function(self, sleeve)
		if self.get_current_deck_key() == "b_may_orange_deck" then 
			G.hand:change_max_highlight(1, true)
		else
			G.GAME.starting_params.hand_size = G.GAME.starting_params.hand_size + 1
		end
	end
}

CardSleeves.Sleeve {
	key = 'purple_sleeve',
	atlas = 'sleeve',
	pos =  { x = 4, y = 0 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_purple_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		if self.get_current_deck_key() == "b_may_purple_deck" then
			G.GAME.modifiers.booster_size_mod = (G.GAME.modifiers.booster_size_mod or 0) + 1
		end 
	end, 
	calculate = function(self, sleeve, context)
		if self.get_current_deck_key() ~= "b_may_purple_deck" then
			if context.open_booster and G.GAME.pack_choices + 1 <= G.GAME.pack_size then
				G.GAME.pack_choices = G.GAME.pack_choices + 1
			end
		end
	end
}

CardSleeves.Sleeve {
	key = 'pink_sleeve',
	atlas = 'sleeve',
	pos =  { x = 3, y = 1 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_pink_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		if  self.get_current_deck_key() ~= "b_may_pink_deck" then 
			G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling * self.config.blind_size
		end 
	end,
	calculate = function(self, sleeve, context)
		if context.setting_blind and G.GAME.blind.boss and self.get_current_deck_key() == "b_may_pink_deck" then
			G.E_MANAGER:add_event(Event({func = function()
				G.GAME.blind.chips = G.GAME.blind.chips:arrow(1, card.ability.extra.size)
				G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
				G.hand_text_area.blind_chips:juice_up()
				play_sound('may_blind_size')
				delay(0.4)
			return true end}))
		end
	end
}


CardSleeves.Sleeve {
	key = 'lime_sleeve',
	atlas = 'sleeve',
	pos =  { x = 2, y = 0 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_lime_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		SMODS.change_voucher_limit(1)
	end,
	calculate = function(self, sleeve, context)
		if context.end_of_round and context.game_over == false and context.main_eval and context.beat_boss and self.get_current_deck_key() == "b_may_lime_deck" then
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				play_sound('tarot1')
				add_tag(Tag('tag_voucher'))
			return true end})) 
		end
	end
}

CardSleeves.Sleeve {
	key = 'brown_sleeve',
	atlas = 'sleeve',
	pos =  { x = 0, y = 1 },	
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_brown_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = { '{G}' } }
	end,
	calculate = function(self, back, context)
		if context.individual and context.cardarea == G.play then 
			if not SMODS.has_no_rank(context.other_card) and context.other_card.base.nominal ~= 0 then 
				return {
					mult = context.other_card.base.nominal * 0.2, 
					message_card = context.other_card, 
					cars = context.other_card
				}
			end
		end
		if context.final_scoring_step and self.get_current_deck_key() == "b_may_brown_deck" then
			local amount = 0
			for k, v in pairs(context.scoring_hand) do 
				if not SMODS.has_no_rank(v) then 
					amount = amount + v:may_get_nominal_chips()
				end 
			end
			if amount > 0 then 
				return {
					hyper_mult = {may.global_op(), amount ^ 0.3}
				}
			end 
		end 
	end,
}

CardSleeves.Sleeve {
	key = 'gray_sleeve',
	atlas = 'sleeve',
	pos =  { x = 3, y = 0 },	
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_gray_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		G.E_MANAGER:add_event(Event({func = function()
			for k, v in ipairs(G.playing_cards) do
				v:set_seal(SMODS.poll_seal({ guaranteed = true, type_key = "gray_deck" }), true, false)
			end
		return true end}))
	end,
	calculate = function(self, sleeve, context)
		if context.setting_blind and self.get_current_deck_key() == "b_may_gray_deck" then
			for k, v in ipairs(G.playing_cards) do
				if not v.seal then
					v:set_seal(SMODS.poll_seal({ guaranteed = true, type_key = "gray_sleeve" }), true, false)
				end
			end
		end
	end
}

CardSleeves.Sleeve {
	key = 'turqoise_sleeve',
	atlas = 'sleeve',
	pos =  { x = 2, y = 4 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_turqoise_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		G.E_MANAGER:add_event(Event({func = function()
			G.GAME.discount_percent = 25
			for k, v in pairs(G.I.CARD) do
				if v.set_cost then v:set_cost() end
			end
		return true end}))
	end,
	calculate = function(self, sleeve, context)
		if context.buying_card and self.get_current_deck_key() == "b_may_turqoise_deck" then
			if pseudorandom('may_turqoise_sleeve_alt') < 1 / 5 then
				ease_dollars(context.card.cost)
			end
		end
	end
}

CardSleeves.Sleeve {
	key = 'blurple_sleeve',
	atlas = 'sleeve',
	pos =  { x = 1, y = 0 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_blurple_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		if self.get_current_deck_key() ~= "b_may_blurple_deck" then
			G.E_MANAGER:add_event(Event({func = function()
				local card2 = create_card('Joker', G.jokers, nil, 3, false, nil, nil, 'blurple_sleeve')
				G.jokers:emplace(card2)
				card2:add_to_deck()
				play_sound('holo1')
			return true end}))
		else
			G.E_MANAGER:add_event(Event({func = function()
				local card2 = create_card('Joker', G.jokers, true, 4, false, nil, nil, 'blurple_sleeve')
				G.jokers:emplace(card2)
				card2:add_to_deck()
				play_sound('holo1')
			return true end}))
		end
	end
}

CardSleeves.Sleeve {
	key = 'monochrome_sleeve',
	atlas = 'sleeve',
	pos =  { x = 4, y = 2 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_monochrome_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		if self.get_current_deck_key() ~= "b_may_monochrome_deck" then
			G.E_MANAGER:add_event(Event({func = function()
				local card2 = create_card('Joker', G.jokers, nil, 0.8, nil, true, nil, 'monochrome_deck')
				card2:set_edition({negative = true}, false, false)
				G.jokers:emplace(card2)
				card2:add_to_deck()
				for i=1, 4, 1 do
					local copy = copy_card(card2, nil)
					G.jokers:emplace(copy)
					copy:add_to_deck()
					copy:set_edition({negative = true}, false, false)
				end
				play_sound('holo1')
			return true end}))
		end
	end,
	calculate = function(self, sleeve, context)
		if context.setting_blind and G.GAME.blind.boss and self.get_current_deck_key() == "b_may_monochrome_deck" then
			G.E_MANAGER:add_event(Event({func = function()
				local card2 = create_card('Joker', G.jokers, nil, 0.8, nil, true, nil, 'monochrome_deck')
				card2:set_edition({negative = true}, false, false)
				G.jokers:emplace(card2)
				card2:add_to_deck()
				play_sound('holo1')
			return true end}))
		end
	end
}

CardSleeves.Sleeve {
	key = 'rainbow_sleeve',
	atlas = 'sleeve',
	pos =  { x = 2, y = 1 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_rainbow_deck" then
			key = self.key .. "_alt"
			self.config = { extra_discard_bonus = 1 }
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		if self.get_current_deck_key() ~= "b_may_rainbow_deck" then
			G.GAME.starting_params.hand_size = 8 + 1
			G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling*0.9
			G.GAME.starting_params.discards = G.GAME.starting_params.discards + 1
			G.GAME.starting_params.hands = G.GAME.starting_params.hands + 1
			G.E_MANAGER:add_event(Event({func = function()
				local card2 = create_card('Joker', G.jokers, nil, 3, false, nil, nil, 'rainbow_deck')
				G.jokers:emplace(card2)
				card2:add_to_deck()
				play_sound('holo1')
			return true end}))
		else
			CardSleeves.Sleeve.apply(self, sleeve)
			G.E_MANAGER:add_event(Event({func = function()
				G.GAME.discount_percent = 25
				for k, v in pairs(G.I.CARD) do
					if v.set_cost then v:set_cost() end
				end
			return true end}))
			G.GAME.playing_card_multiplier = 10
			G.E_MANAGER:add_event(Event({func = function()
				for k, v in ipairs(G.playing_cards) do
					v:set_seal(SMODS.poll_seal({ guaranteed = true, type_key = "gray_deck" }), true, false)
				end
			return true end}))
		end
	end,
	calculate = function(self, sleeve, context)
		if context.open_booster and self.get_current_deck_key() == "b_may_rainbow_deck" and G.GAME.pack_choices + 1 <= G.GAME.pack_size  then
			G.GAME.pack_choices = G.GAME.pack_choices + 1
		end
	end
}

--[[CardSleeves.Sleeve {
	key = 'centurion_sleeve',
	atlas = 'sleeve',
	pos =  { x = 0, y = 0 },
    config = { vouchers}
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_centurion_deck" then
			key = self.key .. "_alt"
			self.config = { extra_discard_bonus = 1 }
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		if self.get_current_deck_key() ~= "b_may_rainbow_deck" then
			G.GAME.starting_params.hand_size = 8 + 1
			G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling*0.9
			G.GAME.starting_params.discards = G.GAME.starting_params.discards + 1
			G.GAME.starting_params.hands = G.GAME.starting_params.hands + 1
			G.E_MANAGER:add_event(Event({func = function()
				local card2 = create_card('Joker', G.jokers, nil, 3, false, nil, nil, 'rainbow_deck')
				G.jokers:emplace(card2)
				card2:add_to_deck()
				play_sound('holo1')
			return true end}))
		else
			CardSleeves.Sleeve.apply(self, sleeve)
			G.E_MANAGER:add_event(Event({func = function()
				G.GAME.discount_percent = 25
				for k, v in pairs(G.I.CARD) do
					if v.set_cost then v:set_cost() end
				end
			return true end}))
			G.GAME.playing_card_multiplier = 10
			G.E_MANAGER:add_event(Event({func = function()
				for k, v in ipairs(G.playing_cards) do
					v:set_seal(SMODS.poll_seal({ guaranteed = true, type_key = "gray_deck" }), true, false)
				end
			return true end}))
		end
	end,
	calculate = function(self, sleeve, context)
		if context.open_booster and self.get_current_deck_key() == "b_may_rainbow_deck" and G.GAME.pack_choices + 1 <= G.GAME.pack_size  then
			G.GAME.pack_choices = G.GAME.pack_choices + 1
		end
	end
}]]

CardSleeves.Sleeve {
	key = 'aaaa_sleeve',
	atlas = 'sleeve',
	pos =  { x = 1, y = 3 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_aaaa_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		if self.get_current_deck_key() ~= "b_may_aaaa_deck" then
			G.E_MANAGER:add_event(Event({func = function()
				for k, v in ipairs(G.playing_cards) do
					assert(SMODS.change_base(v, nil, 'Ace'))
				end
			return true end}))
			G.E_MANAGER:add_event(Event({func = function()
				local card2 = create_card('Joker', G.jokers, nil, nil, nil, nil, 'j_may_aaaa', 'may_aaaa_sleeve')
				G.jokers:emplace(card2)
				card2:add_to_deck()
				play_sound('holo1')
			return true end}))
		else
			G.E_MANAGER:add_event(Event({func = function()
				for k, v in ipairs(G.playing_cards) do
					assert(SMODS.change_base(v, nil, self.config.rank))
				end
			return true end}))
			G.E_MANAGER:add_event(Event({func = function()
				local card2 = create_card('Joker', G.jokers, nil, nil, nil, nil, 'j_may_acum', 'may_aaaa_sleeve')
				G.jokers:emplace(card2)
				card2:add_to_deck()
				play_sound('holo1')
				play_sound('may_transcendent_joker')
			return true end}))
		end
	end,
}
    
CardSleeves.Sleeve {
	key = 'unstable_sleeve',
	atlas = 'sleeve',
	pos =  { x = 0, y = 4 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_unstable_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	apply = function(self, sleeve)
		if self.get_current_deck_key() ~= "b_may_unstable_deck" then
			G.E_MANAGER:add_event(Event({func = function()
				local card2 = create_card('Joker', G.jokers, nil, nil, nil, nil, 'j_may_universal_collapse', 'may_unstable_sleeve')
				G.jokers:emplace(card2)
				card2:add_to_deck()
				play_sound("may_thunder"..math.random(1,2))
			return true end}))
		else
			G.GAME.may_unstable_sleeve_alt = true
		end
	end,
}

CardSleeves.Sleeve {
	key = 'power_sleeve',
	atlas = 'sleeve',
	pos =  { x = 1, y = 1 },
	loc_vars = function(self)
		local key, vars
		if self.get_current_deck_key() == "b_may_power_deck" then
			key = self.key .. "_alt"
		else
			key = self.key
		end
		return { key = key, vars = vars }
	end,
	calculate = function(self, back, context)
		if context.after and pseudorandom('may_power_sleeve') < G.GAME.probabilities.normal / 10 and self.get_current_deck_key() ~= "b_may_power_deck" then
			change_operator(1)
		end
		if context.setting_blind and G.GAME.blind.boss and self.get_current_deck_key() == "b_may_power_deck" then
			change_operator(1)
		end
	end
}