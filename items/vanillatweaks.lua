-- Changes to Vanilla content

-- Add rarity badge to Soul and change formatting

SMODS.Consumable:take_ownership('c_soul', {
	misc_badge = may_rare_badge, 
	loc_txt = {
		name = 'The Soul', 
		text = {
			"Create a {C:attention}random{}", 
			"{X:legendary,C:white}Legendary{} {C:attention}Joker{}", 
			"{C:inactive}(Requires room){}"
		}
	}
})

SMODS.Tag:take_ownership('tag_orbital', {
	show_ring_display = true,
}, true)

-- Buff Spectral Packs
	
SMODS.Booster:take_ownership('p_spectral_normal_1', {
	weight = 1.2,
	config = {extra = 3, choose = 1}
})

SMODS.Booster:take_ownership('p_spectral_normal_2', {
	weight = 1.2,
	config = {extra = 3, choose = 1}
})

SMODS.Booster:take_ownership('p_spectral_jumbo_1', {
	weight = .8,
	config = {extra = 5, choose = 1}
})

SMODS.Booster:take_ownership('p_spectral_mega_1', {
	weight = .6,
	config = {extra = 5, choose = 2}
})

-- Spectral Reworks

SMODS.Consumable:take_ownership('c_ankh', {
	loc_txt = {
		name = "Ankh", 
		text = {
			"Create {C:attention}#1#{} duplicates of", 
			"a selected {C:mult}non-{}{C:dark_edition}hidden{} {C:attention}Consumable{}", 
			"{C:inactive}Certain Consumables excluded, requires room{}", 
		}
	}, 
	config = { extra = { copies = 2 } }, 
	may_no_ankh = true,
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.copies } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.consumeables.highlighted) do
			if v ~= card and v:gc().key ~= 'c_ankh' and v:gc().key ~= 'c_aeon' and v.ability.consumeable and not v:gc().hidden and not v:gc().no_doe and not v:gc().may_no_ankh then
				return #G.consumeables.highlighted <= 2 and (G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit + ( card.area == G.consumeables and 1 or 0 ))
			end
		end 
		return false 
	end,
	use = function(self, card)
		local other 
		for k, v in pairs(G.consumeables.highlighted) do
			if v ~= card then 
				other = v
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
			if #G.consumeables.cards < G.consumeables.config.card_limit then
				local card2 = copy_card(other, nil, nil, nil, nil)
				card:juice_up(0.3, 0.5)
				card2:add_to_deck()
				card2:setQty(card.ability.extra.copies)
				G.consumeables:emplace(card2)
				play_sound('timpani')
			end 
		return true end})) 
	end
})

SMODS.Consumable:take_ownership('c_hex', {
	loc_txt = {
		name = "Hex", 
		text = {
			"Select a {C:mult}non-{}{C:dark_edition}Fusion{} {C:attention}Joker{} and", 
			"up to {C:attention}#1#{} playing cards",
			may.pager(50),
			"If the {C:attention}Joker{} has an {C:dark_edition}Edition{}, {C:mult}remove{} it,", 
			"{C:green}apply{} it to selected {C:attention}playing cards{} and", 
			"apply {C:enhanced}Perishable{} to the {C:attention}Joker{}", 
			may.pager(50),
			"{C:inactive}Negative excluded{}"
		}
	}, 
	config = { extra = { cards = 4 } }, 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
		return { vars = { card.ability.extra.cards } }
	end,
	can_use = function(self, card)
		local selected = 0 
		for k, v in pairs(G.hand.highlighted) do
			if v ~= card then 
				selected = selected + 1
				if selected > card.ability.extra.cards then 
					return false
				end
			end
		end
		return 
			selected <= card.ability.extra.cards and 
			selected > 0 and 
			#G.jokers.highlighted == 1 and
			not G.jokers.highlighted[1]:may_is_fusion() and 
			G.jokers.highlighted[1].edition and 
			G.jokers.highlighted[1].edition.key ~= 'e_negative'
	end,
	use = function(self, card)
		local edition = G.jokers.highlighted[1].edition.key
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
			G.jokers.highlighted[1]:set_edition()
			G.jokers.highlighted[1]:juice_up(0.3, 0.5)
			card:juice_up(0.3, 0.5)
			play_sound('tarot1')
		return true end})) 
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
			G.jokers.highlighted[1]:add_sticker('perishable', true)
			G.jokers.highlighted[1]:juice_up(0.3, 0.5)
			card:juice_up(0.3, 0.5)
			play_sound('tarot1')
		return true end})) 
		for k, v in pairs(G.hand.highlighted) do 
			local percent = 0.85 + (k-0.999)/(#G.hand.highlighted-0.998)*0.3
			if v ~= card then
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
					v:set_edition(edition)
					v:juice_up(0.3, 0.5)
					card:juice_up(0.3, 0.5)
					play_sound('tarot1', percent)
				return true end})) 
			end
		end
	end
})

SMODS.Joker:take_ownership('j_invisible', {
	loc_txt = {
		name = "Invisible Joker", 
		text = {
			"After {C:attention}#1# rounds{},", 
			"{C:money}sell{} {C:attention}this Joker{} to {C:green}duplicate{}",
			"another {C:attention}random{} {C:mult}non-{}{C:dark_edition}Fusion{} {C:attention}Joker{}", 
			"{C:inactive}(Currently {C:attention}#2#{C:inactive}/#1#){}", 
			"{C:inactive}Removes Negative Edition from copy{}"
		}
	}, 
	config = { extra = { invis_rounds = 0, total_rounds = 2 } },
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.total_rounds, card.ability.extra.invis_rounds } }
	end, 
	calculate = function(self, card, context)
		if context.selling_self and (card.ability.extra.invis_rounds >= card.ability.extra.total_rounds) and not context.blueprint then
			local jokers = {}
			for k, v in pairs(G.jokers.cards) do
				if v:gc().key ~= 'j_invisible' and not v:may_is_fusion() and not (v:gc().rarity == 'may_opalescent') then
					table.insert(jokers, v)
				end
			end
			if #jokers > 0 then
				if #G.jokers.cards <= G.jokers.config.card_limit then
					local chosen_joker = pseudorandom_element(jokers, 'may_invisible_joker')
					local copied_joker = copy_card(chosen_joker, nil, nil, nil, chosen_joker.edition and chosen_joker.edition.negative)
					copied_joker:add_to_deck()
					G.jokers:emplace(copied_joker)
					return { message = localize('k_duplicated_ex') }
				else
					return { message = localize('k_no_room_ex') }
				end
			else
				return { message = localize('k_no_other_jokers') }
			end
		end
		if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
			card.ability.extra.invis_rounds = card.ability.extra.invis_rounds + 1
			if card.ability.extra.invis_rounds == card.ability.extra.total_rounds then
				local eval = function(card) return not card.REMOVED end
				juice_card_until(card, eval, true)
			end
			return {
				message = (card.ability.extra.invis_rounds < card.ability.extra.total_rounds) and (card.ability.extra.invis_rounds .. '/' .. card.ability.extra.total_rounds) or localize('k_active_ex'),
			}
		end
	end
})

-- Turn Black Hole into a Spectral Planet
SMODS.Consumable:take_ownership('c_black_hole', {
	attributes = {
		'spectral_planet'
	},
	cost = 6,
	soul_rate = may.spectral_planet_rate,
	loc_txt = {
		name = "Black Hole", 
		text = {
			"{C:planet}Level up{} {C:attention}all{} {C:purple}Poker Hands{}", 
			"by {C:attention}#1#{}"
		}, 
	},
	config = { extra = { level = 1 } }, 
	show_ring_display = true,
	set_card_type_badge = function(self, card, badges)
		badges[1] = create_badge('Spectral Planet', get_type_colour(self or card.config, card), nil, 1.2)
	end,
	loc_vars = function(self, info_queue, card)
		return {vars = { card.ability.extra.level } }
	end, 
	use = function(self, card)
		may.level_up_all_hands(card, false, card.ability.extra.level)
	end
})

-- Add fusion notices to vanilla jokers
SMODS.Joker:take_ownership('j_marble', {
	loc_txt = {
		name = "Marble Joker", 
		text = {
			{
				"Adds one", 
				"{C:dark_edition}Stone Card{}", 
				"to the deck", 
				"when {C:attention}Blind{} is",
				"selected"
		 }, 
			may.add_fusion_text('Granite Joker', 'Bedrock Joker', 'At least {C:attention}10{} {C:dark_edition}Stone Cards{} in deck')
		}, 
	},
	loc_vars = function(self, info_queue, card)
		if G.GAME and G.GAME.blind then 
			local count = 0
			for k, v in pairs(G.playing_cards) do
				if SMODS.has_enhancement(v, 'm_stone') then
					count = count + 1
				end
			end
			may.fuse_tip(info_queue, 'bedrock', { count }) 
		end
		info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
	end
})

SMODS.Joker:take_ownership('j_stone', {
	loc_txt = {
		name = "Stone Joker", 
		text = {
			{
				"Gives {C:chips}+#1#{} Chips for", 
				"each {C:dark_edition}Stone Card{}", 
				"in your {C:attention}full deck{}", 
				"{C:inactive}(Currently{} {C:chips}+#2#{} {C:inactive}Chips){}"
		 }, 
			may.add_fusion_text('Bedrock Joker', 'Bismuth Joker', 'At least {C:attention}120{} {C:dark_edition}Stone Cards{} {C:mult}destroyed{}')
		}, 
	},
	loc_vars = function(self, info_queue, card)
		may.fuse_tip(info_queue, 'stones', { (G.GAME.may_stones_destroyed or 0) })
		info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
		local amount = 0
		for k, v in pairs(G.playing_cards or {}) do
			if SMODS.has_enhancement(v, 'm_stone') then
				amount = amount + 1
			end
		end
		return { card.ability.extra or self.config.chips or 25, (card.ability.extra or self.config.chips or 25) * amount }
	end
})

SMODS.Joker:take_ownership('j_satellite', {
	rarity = may.epic_key
})

SMODS.Joker:take_ownership('j_constellation', {
	rarity = 3,
	endless = true, 
	in_pool = function(self, args)
        return G.GAME.may_endless_mode, { allow_duplicates = false }
    end
})

SMODS.Joker:take_ownership('j_ring_master', {
	rarity = 3, 
	endless = true, 
	in_pool = function(self, args)
		return G.GAME.may_endless_mode, { allow_duplicates = false }
	end
})

SMODS.Joker:take_ownership('j_lucky_cat', {
	loc_txt = {
		name = "Lucky Cat",
        text = {
			{
            	"This Joker gains {X:mult,C:white}+X#1#{} Mult",
            	"every time a {C:dark_edition}Lucky Card{}",
            	"{C:green}successfully{} triggers",
            	"{C:inactive}Currently{} {X:mult,C:white}X#2#{} {C:inactive}Mult{}",
			}, 
			may.add_fusion_text('High Roller', 'Fortuitum')
        }, 
	} 
})

SMODS.Joker:take_ownership('j_cartomancer', {
	loc_txt = {
		name = "Cartomancer",
        text = {
			{
                "Create a {C:tarot}Tarot Card{}",
                "when {C:attention}Blind{} is selected",
                "{C:inactive}Requires room{}",
            },
			may.add_fusion_text('Fortuitum Magica', 'Thesaurus Arcanum')
        }, 
	} 
})

-- Rework High Priestess and The Fool 
SMODS.Consumable:take_ownership('c_high_priestess', {
	config = { extra = { cards = 2 } },
	loc_txt = {
		name = 'The High Priestess', 
		text = {
			"Create {C:attention}#1#{} random {C:attention}Consumables{},", 
			"each one being either a", 
			"{C:tarot}Tarot{}, {C:planet}Planet{} or {C:spectral}Spectral{} Card", 
			"{C:inactive}No duplicate sets, requires room{}"
		}
	}, 
	loc_vars = function(self, info_queue, card) 
		return { vars = { card.ability.extra.cards } }
	end, 
	can_use = function(self, card)
		return may.canuse() and G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit
	end, 
	immutable = true,
	use = function(self, card, copier)
		local sets = {'Tarot', 'Planet', 'Spectral'}
		local choice1 = pseudorandom_element(sets, pseudoseed('may_high_priestess'))
		local to_delete
		for k, v in pairs(sets) do
			if v == choice1 then 
				to_delete = k
			end
		end
		table.remove(sets, to_delete)
		local choice2 = pseudorandom_element(sets, pseudoseed('may_high_priestess'))
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
			if G.consumeables.config.card_limit > #G.consumeables.cards then 
				local card2 = create_card(choice1, G.consumeables, nil, nil, nil, nil, nil, 'may_high_priestess')
				G.consumeables:emplace(card2)
				card2:add_to_deck()
				play_sound('timpani')
				card:juice_up(0.3, 0.5)
			end
		return true end}))
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
			if G.consumeables.config.card_limit > #G.consumeables.cards then
				local card2 = create_card(choice2, G.consumeables, nil, nil, nil, nil, nil, 'may_high_priestess')
				G.consumeables:emplace(card2)
				card2:add_to_deck()
				play_sound('timpani')
				card:juice_up(0.3, 0.5)
			end
		return true end}))
	end,
})

SMODS.Consumable:take_ownership('c_fool', {
	config = { extra = { cards = 1 } }, 
	loc_txt = {
		name = 'The Fool', 
		text = {
			"Create #1# {C:attention}copy{} of", 
			"the {C:attention}last{} {C:tarot}Tarot Card{}", 
			"{C:attention}used{} this run", 
			"{C:inactive}(The Fool excluded, requires room){}"
		}
	}, 
	loc_vars = function(self, info_queue, card)
		local fool_c = G.GAME.last_tarot and G.P_CENTERS[G.GAME.last_tarot] or nil
		local last_tarot = fool_c and localize { type = 'name_text', key = fool_c.key, set = fool_c.set } or localize('k_none')
		local colour = (not fool_c or fool_c.name == 'The Fool') and G.C.RED or G.C.GREEN
		if fool_c and fool_c.name ~= 'The Fool' then
			info_queue[#info_queue + 1] = fool_c
		end
		local main_end = {
			{
				n = G.UIT.C,
				config = { align = "bm", padding = 0.02 },
				nodes = {
					{
						n = G.UIT.C,
						config = { align = "m", colour = colour, r = 0.05, padding = 0.05 },
						nodes = {
							{ n = G.UIT.T, config = { text = ' ' .. last_tarot .. ' ', colour = G.C.UI.TEXT_LIGHT, scale = 0.3, shadow = true } },
						}
					}
				}
			}
		}
		return { vars = { card.ability.extra.cards or 1 }, main_end = main_end }
	end, 
	use = function(self, card, copier)
		for i = 1, math.min(card.ability.extra.cards, G.consumeables.config.card_limit - #G.consumeables.cards) do
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
				if G.consumeables.config.card_limit > #G.consumeables.cards then
					play_sound('timpani')
					SMODS.add_card({ key = G.GAME.last_tarot })
					card:juice_up(0.3, 0.5)
				end
			return true end}))
		end
		delay(0.6)
	end,
	can_use = function(self, card)
		return may.canuse() and (G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit + ( card.area == G.consumeables and 1 or 0 )) and (G.GAME.last_tarot or 'c_fool') ~= 'c_fool'
	end,
})

-- Choose new defaults for vanilla consumables and change their collection display size

if #SMODS.find_mod('Troubadour') == 0 then
	SMODS.ObjectTypes.Tarot.collection_rows = {7, 7, 7}
	SMODS.ObjectTypes.Planet.collection_rows = {8, 8, 8}
	SMODS.ObjectTypes.Spectral.collection_rows = {6, 7, 6}
end

SMODS.ObjectTypes.Planet.default = 'c_may_dysnomia'
SMODS.ObjectTypes.Tarot.default = 'c_fool'
SMODS.ObjectTypes.Spectral.default = 'c_may_aeon'

-- Buff The Lovers

SMODS.Consumable:take_ownership('c_lovers', {
	config = { max_highlighted = 2, mod_conv = 'm_wild' }, 
	loc_txt = {
		name = 'The Lovers', 
		text = {
			"Enhances {C:attention}#1#{}", 
			"selected cards to", 
			"{C:attention}Wild Cards{}"
		}
	}, 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
		return { vars = { self.config.max_highlighted } }
	end
})

-- Make Hiker use Mayhem permabonus sound

SMODS.Joker:take_ownership('j_hiker', {
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then
			context.other_card.ability.perma_bonus = (context.other_card.ability.perma_bonus or 0) + card.ability.extra
			return {
				message = localize('k_upgrade_ex'),
				colour = G.C.CHIPS, 
				sound = 'may_permabonus'
			}
		end
	end
})

-- Perkeo unable to duplicate hidden and special consumables

SMODS.Joker:take_ownership('j_perkeo', {
	calculate = function(self, card, context)
		if context.ending_shop then
			if G.consumeables.cards[1] then
				local available
				for i = 1, #G.consumeables.cards do
					if not (G.consumeables.cards[i]:gc().hidden or G.consumeables.cards[i]:gc().no_doe or G.consumeables.cards[i]:gc().no_perkeo) then
						available = true
						break
					end
				end
				if available then
					G.E_MANAGER:add_event(Event({func = function() 
						local total, checked, center = 0, 0, nil
						for i = 1, #G.consumeables.cards do
							if not (G.consumeables.cards[i]:gc().hidden or G.consumeables.cards[i]:gc().no_doe or G.consumeables.cards[i]:gc().no_perkeo) then
								total = total + (G.consumeables.cards[i]:getQty())
							end
						end
						local poll = pseudorandom(pseudoseed('perkeo'))*total
						for i = 1, #G.consumeables.cards do
							checked = checked + (G.consumeables.cards[i]:getQty())
							if checked >= poll then
								center = G.consumeables.cards[i]
								break
							end
						end
						if center then
							local card = copy_card(center, nil)
							card:setQty(1)
							card:setInfinite(false)
							card:set_edition({negative = true}, true)
							card:add_to_deck()
							G.consumeables:emplace(card) 
						end
					return true end}))
					card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_duplicated_ex')})
					return {calculated = true}
				else
					return {
						message = localize('k_nope_ex'), 
						colour = G.C.RED
					}
				end
			else
				return {
					message = localize('k_nope_ex'), 
					colour = G.C.RED
				}
			end 
		end
	end
})

-- Make the following discovered and unlocked by default for the intro
may.intro_unlocks = {'b_blue', 'b_green', 'b_black', 'b_yellow'}

for k, v in pairs(may.intro_unlocks) do
	SMODS.Back:take_ownership(v, {
		discovered = true, 
		unlocked = true,
	}, true)
end