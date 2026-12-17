-- Upside Down Consumables

AllowBulkUse('upside_down_planets')

-- Upside Down Tarots

SMODS.Consumable {
	key = 'fool_upsd',
	set = 'upside_down_tarots',
	name = 'ThT FooF',
	loc_txt = {
		name = 'ThT FooF',
		text = {
			{
				"{C:mult}Destroy{} all owned {C:attention}copies{} of most",
				"{C:attention}recently used{} {C:tarot}Tarot Card{}",
				may.pager(),
				"{C:money}+$#1#{} per {C:mult}destroyed{} {C:attention}card{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 9, y = 5 },
	config = { extra = { dollars = 10 } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_fool',
	loc_vars = function(self, info_queue, card)
		local fool_c = G.GAME.last_tarot and G.P_CENTERS[G.GAME.last_tarot] or nil
        local last_tarot = fool_c and localize { type = 'name_text', key = fool_c.key, set = fool_c.set } or localize('k_none')
        local colour = not fool_c and G.C.RED or G.C.SECONDARY_SET.upside_down_tarots
        if fool_c then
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
		return { vars = { card.ability.extra.dollars } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.consumeables.cards) do
			if v:gc().key == G.GAME.last_tarot then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		for k, v in pairs(G.consumeables.cards) do
			if v:gc().key == G.GAME.last_tarot then
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function()
					v:start_dissolve()
					v = nil
					card:juice_up()
					play_sound('timpani')
				return true end}))
                ease_dollars(card.ability.extra.dollars) 
			end
		end
	end,
}

SMODS.Consumable {
	key = 'magician_upsd',
	set = 'upside_down_tarots',
	name = 'ThT MagiigaM',
	loc_txt = {
		name = 'ThT MagiigaM',
		text = {
			{
				"{C:mult}Remove{} {C:attention}Lucky{} {C:dark_edition}Enhancement{} from",
				"all cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}Affected{} cards gain {C:money}+$#1#{}"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 8, y = 5 },
	config = { extra = { bonus = 3, target_enhancement = 'm_lucky' } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_magician',
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS[target_enhancement]
		return { vars = { card.ability.extra.bonus } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				table.insert(targets, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 - (i - 0.999) / (#targets - 0.998) * 0.3
			targets[i]:set_ability(G.P_CENTERS.c_base, nil, true)
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function() 
				play_sound('may_permabonus', percent)
				targets[i]:juice_up(0.3, 0.3)
				targets[i].ability.perma_p_dollars = (targets[i].ability.perma_p_dollars or 0) + card.ability.extra.bonus
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'high_priestess_upsd',
	set = 'upside_down_tarots',
	name = 'ThT HiiH PrieseirP',
	loc_txt = {
		name = 'ThT HiiH PrieseirP',
		text = {
			{
				"{C:mult}Destroy{} all held {C:mult}non-{}{C:dark_edition}Negative{}", 
				"{C:tarot}Tarot{}, {C:planet}Planet{} and {C:spectral}Spectral{} Cards", 
				may.pager(),
				"{C:money}+$#1#{} per {C:tarot}Tarot Card{}", 
				may.pager(),
				"{C:planet}Level up{} all {C:purple}Poker Hands{} by {C:attention}#2#{} per {C:planet}Planet Card{}", 
				may.pager(),
				"Create {C:attention}#3# Tag{} per {C:spectral}Spectral Card{}", 
				may.pager(),
				"{C:inactive}Currently +$#4#, +#5# levels, #6# Tags{}"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 7, y = 5 },
	atlas = 'upside_down',
    config = { extra = { dollars = 6, levels = 0.5, tags = 1 } }, 
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_high_priestess', 
	show_ring_display = true,
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		local tarot, planet, spectral = 0, 0, 0
		if G.consumeables and G.consumeables.cards then
			for k, v in pairs(G.consumeables.cards) do
				if not v.edition or v.edition.key ~= 'e_negative' then 
					if v:gc().set == 'Tarot' then 
						tarot = tarot + v:getQty()
					elseif v:gc().set == 'Planet' then 
						planet = planet + v:getQty() 
					elseif v:gc().set == 'Spectral' then 
						spectral = spectral + v:getQty()
					end
				end
			end
		end
		return { vars = { 
			card.ability.extra.dollars,
			card.ability.extra.levels,
			card.ability.extra.tags, 
			card.ability.extra.dollars * tarot,
			card.ability.extra.levels * planet,
			card.ability.extra.tags * spectral
		} }
	end,
	can_use = function(self, card)
		if G.consumeables and G.consumeables.cards then
			for k, v in pairs(G.consumeables.cards) do
				if v:gc().set == 'Tarot' or v:gc().set == 'Planet' or v:gc().set == 'Spectral' and (not v.edition or v.edition.key ~= 'e_negative') then 
					return may.canuse()
				end
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local tarot, planet, spectral = 0, 0, 0
		for k, v in pairs(G.consumeables.cards) do
			if not v.edition or v.edition.key ~= 'e_negative' then 
				if v:gc().set == 'Tarot' then 
					tarot = tarot + v:getQty()
					G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
						card:juice_up(0.3, 0.5)
						v:juice_up(0.3, 0.5)
						SMODS.destroy_cards({v})
						play_sound('card3')
					return true end})) 
				elseif v:gc().set == 'Planet' then 
					planet = planet + v:getQty() 
					G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
						card:juice_up(0.3, 0.5)
						v:juice_up(0.3, 0.5)
						SMODS.destroy_cards({v})
						play_sound('card3')
					return true end}))
				elseif v:gc().set == 'Spectral' then 
					spectral = spectral + v:getQty()
					G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
						card:juice_up(0.3, 0.5)
						v:juice_up(0.3, 0.5)
						SMODS.destroy_cards({v})
						play_sound('card3')
					return true end}))
				end
			end
		end
		if tarot > 0 then
			G.E_MANAGER:add_event(Event({func = function()
				card:juice_up(0.3, 0.5)
				play_sound('timpani')
			return true end}))
			ease_dollars(card.ability.extra.dollars * tarot)
		end
		if planet > 0 then
			may.level_up_all_hands(card, nil, false, card.ability.extra.levels * planet)
		end
		if spectral > 0 then 
			for i = 1, card.ability.extra.tags * spectral do
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
					card:juice_up(0.3, 0.5)
					play_sound('tarot1')
					add_tag(Tag(get_next_tag_key("may_high_priestess_upsd")))
				return true end})) 
			end
		end
	end,
}

SMODS.Consumable {
	key = 'empress_upsd',
	set = 'upside_down_tarots',
	name = 'ThT EmprpmE',
	loc_txt = {
		name = 'ThT EmprpmE',
		text = {
			{
				"{C:mult}Remove{} {C:attention}Mult{} {C:dark_edition}Enhancement{} from",
				"all cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}Affected{} cards gain {X:chips,C:white}+X#1#{} Chips"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 6, y = 5 },
	config = { extra = { bonus = 0.3, target_enhancement = 'm_mult' } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_empress', 
	loc_vars = function(self, info_queue, card) 
		info_queue[#info_queue + 1] = G.P_CENTERS[target_enhancement]
		return { vars = { card.ability.extra.bonus } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				table.insert(targets, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 - (i - 0.999) / (#targets - 0.998) * 0.3
			targets[i]:set_ability(G.P_CENTERS.c_base, nil, true)
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function() 
				play_sound('may_permabonus', percent)
				targets[i]:juice_up(0.3, 0.3)
				targets[i].ability.perma_x_chips = (targets[i].ability.perma_x_chips or 0) + card.ability.extra.bonus
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'emperor_upsd',
	set = 'upside_down_tarots',
	name = 'ThT EmpepmE',
	loc_txt = {
		name = 'ThT EmpepmE',
		text = {
			{
				"{C:mult}Destroy{} all owned {C:tarot}Tarot Cards{}",
				"and create {C:attention}random{} {C:planet}Planet{}",
				"{C:dark_edition}CCDs{} {C:attention}in their place{}",
				"which are shuffled into your deck",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 5, y = 5 },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_emperor', 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = { key = "may_ccd_tutorial", set = "Other" }
		return { vars = {} }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.consumeables.cards) do
			if v:gc().set == 'Tarot' then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local count = 0
		for k, v in pairs(G.consumeables.cards) do
			if v:gc().set == 'Tarot' then
				count = count + v:getQty()
				G.E_MANAGER:add_event(Event({trigger = 'before', delay = 0.1, func = function()
					v:juice_up()
					v:start_dissolve()
					v = nil
					card:juice_up()
					play_sound('timpani')
				return true end}))
			end
		end
		for i=1, count, 1 do
			local new = create_playing_card(nil, G.play, nil, i ~= 1, {G.C.SECONDARY_SET.Planet})
			G.E_MANAGER:add_event(Event({trigger = 'before', delay = 0.1, func = function()
				new:juice_up()
				play_sound('card1')
				play_sound('tarot1')
			return true end}))
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for k, v in pairs(G.play.cards) do
			local percent = 1.15 - (k - 0.999) / (#G.play.cards - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				v:flip()
				play_sound('card1', percent)
				v:juice_up(0.3, 0.3)
			return true end}))
		end
		for k, v in pairs(G.play.cards) do
			v:set_ability(may.random_consumable('may_emperor_upsd', nil, nil, G.P_CENTER_POOLS.Planet, true), nil, true)
		end
		for k, v in pairs(G.play.cards) do
			local percent = 0.85 + (k - 0.999) / (#G.play.cards - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.25, func = function() 
				v:flip()
				play_sound('card1', percent)
				v:juice_up(0.3, 0.3)
			return true end}))
		end
		for k, v in pairs(G.play.cards) do
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.25, func = function()
				v:add_to_deck()
				G.play:remove_card(v)
				G.deck:emplace(v)
				play_sound('card1')
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'heirophant_upsd',
	set = 'upside_down_tarots',
	name = 'ThT HierooreiH',
	loc_txt = {
		name = 'ThT HierooreiH',
		text = {
			{
				"{C:mult}Remove{} {C:attention}Bonus{} {C:dark_edition}Enhancement{} from",
				"all cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}Affected{} cards gain {X:mult,C:white}+X#1#{} Mult"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 4, y = 5 },
	config = { extra = { bonus = 0.3, target_enhancement = 'm_bonus' } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_heirophant', 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS[target_enhancement]
		return { vars = { card.ability.extra.bonus } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				table.insert(targets, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 - (i - 0.999) / (#targets - 0.998) * 0.3
			targets[i]:set_ability(G.P_CENTERS.c_base, nil, true)
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function() 
				play_sound('may_permabonus', percent)
				targets[i]:juice_up(0.3, 0.3)
				targets[i].ability.perma_x_mult = (targets[i].ability.perma_x_mult or 0) + card.ability.extra.bonus
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'lovers_upsd',
	set = 'upside_down_tarots',
	name = 'ThT LovvoL',
	loc_txt = {
		name = 'ThT LovvoL',
		text = {
			{
				"{C:mult}Remove{} {C:attention}Wild{} {C:dark_edition}Enhancement{} from",
				"all cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}Affected{} cards gain {X:mult,C:white}+X#1#{} {C:attention}held in hand{} Mult"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 3, y = 5 },
	config = { extra = { bonus = 0.6, target_enhancement = 'm_wild' } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_lovers', 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS[target_enhancement]
		return { vars = { card.ability.extra.bonus } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				table.insert(targets, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 - (i - 0.999) / (#targets - 0.998) * 0.3
			targets[i]:set_ability(G.P_CENTERS.c_base, nil, true)
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function() 
				play_sound('may_permabonus', percent)
				targets[i]:juice_up(0.3, 0.3)
				targets[i].ability.perma_h_x_mult = (targets[i].ability.perma_h_x_mult or 0) + card.ability.extra.bonus
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'chariot_upsd',
	set = 'upside_down_tarots',
	name = 'ThT CharahC',
	loc_txt = {
		name = 'ThT CharahC',
		text = {
			{
				"{C:mult}Remove{} {C:attention}Steel{} {C:dark_edition}Enhancement{} from",
				"all cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}Affected{} cards gain {C:mult}+#1#{} Mult"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 2, y = 5 },
	config = { extra = { bonus = 10, target_enhancement = 'm_steel' } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_chariot', 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS[target_enhancement]
		return { vars = { card.ability.extra.bonus } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				table.insert(targets, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 - (i - 0.999) / (#targets - 0.998) * 0.3
			targets[i]:set_ability(G.P_CENTERS.c_base, nil, true)
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function() 
				play_sound('may_permabonus', percent)
				targets[i]:juice_up(0.3, 0.3)
				targets[i].ability.perma_mult = (targets[i].ability.perma_mult or 0) + card.ability.extra.bonus
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'justice_upsd',
	set = 'upside_down_tarots',
	name = 'JustsuJ',
	loc_txt = {
		name = 'JustsuJ',
		text = {
			{
				"{C:mult}Remove{} {C:attention}Glass{} {C:dark_edition}Enhancement{} from",
				"all cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}Affected{} cards gain {C:chips}+#1#{} Chips"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 1, y = 5 },
	config = { extra = { bonus = 65, target_enhancement = 'm_glass' } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_justice', 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS[target_enhancement]
		return { vars = { card.ability.extra.bonus } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				table.insert(targets, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 - (i - 0.999) / (#targets - 0.998) * 0.3
			targets[i]:set_ability(G.P_CENTERS.c_base, nil, true)
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function() 
				play_sound('may_permabonus', percent)
				targets[i]:juice_up(0.3, 0.3)
				targets[i].ability.perma_bonus = (targets[i].ability.perma_bonus or 0) + card.ability.extra.bonus
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'hermit_upsd',
	set = 'upside_down_tarots',
	name = 'ThT HerreH',
	loc_txt = {
		name = 'ThT HerreH',
		text = {
			{
				"{X:money,C:white}X#1#${}",
				"{C:money}+#2#{} Interest",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 0, y = 5 },
	config = { extra = { x_dollars = 0.5, interest = 2 } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_hermit', 
	loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = "may_interest_tutorial", set = "Other" }
		return { vars = { card.ability.extra.x_dollars, card.ability.extra.interest } }
	end,
	can_use = function(self, card)
		return may.canuse()
	end,
	use = function(self, card, area, copier)
		may.hypermoney(0, 0.5, false)
		may.ease_interest(-1, card.ability.extra.interest)
	end,
}

SMODS.Consumable {
	key = 'wheel_of_fortune_upsd',
	set = 'upside_down_tarots',
	name = 'ThT WhehW OO FortroF',
	loc_txt = {
		name = 'ThT WhehW OO FortroF',
		text = {
			{
				"{C:mult}Remove{} the {C:dark_edition}Edition{} of a",
				"random {C:attention}Joker{}",
				"{C:money}+#1#{} Interest Cap"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 9, y = 4 },
	config = { extra = { interest_cap = 20 } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_wheel_of_fortune', 
	loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = "may_interest_tutorial", set = "Other" }
		return { vars = { card.ability.extra.interest_cap } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.jokers.cards) do
			if v.edition then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.jokers.cards) do
			if v.edition then
				table.insert(targets, v)
			end
		end
		local joker = pseudorandom_element(targets, pseudoseed('may_wheel_of_fortune_upsd'))
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('timpani')
			joker:juice_up(0.3, 0.5)
			joker:set_edition(nil)
		return true end}))
		may.ease_interest_cap(-1, card.ability.extra.interest_cap)
	end,
}

SMODS.Consumable {
	key = 'strength_upsd',
	set = 'upside_down_tarots',
	name = 'StrertS',
	loc_txt = {
		name = 'StrertS',
		text = {
			{
				"{C:attention}Randomize ranks{} of all selected {C:attention}cards{}",
				may.pager(),
				"{C:attention}Most played{} {C:purple}Poker Hand{} gains {C:mult}+#1#{} Mult",
				"{C:attention}per{} selected {C:attention}card{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 8, y = 4 },
	config = { extra = { bonus = 10 } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_strength', 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS[target_enhancement]
		return { vars = { card.ability.extra.bonus } }
	end,
	can_use = function(self, card)
		return may.canuse() and #G.hand.highlighted ~= 0
	end,
	use = function(self, card, area, copier)
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #G.hand.highlighted, 1 do
			local percent = 1.15 - (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				G.hand.highlighted[i]:flip()
				play_sound('card1', percent)
				G.hand.highlighted[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #G.hand.highlighted, 1 do
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				local suit_prefix = string.sub(G.hand.highlighted[i].base.suit, 1, 1)..'_'
				local rank_suffix = math.random(2, 14)
				if rank_suffix < 10 then rank_suffix = tostring(rank_suffix)
					elseif rank_suffix == 10 then rank_suffix = 'T'
					elseif rank_suffix == 11 then rank_suffix = 'J'
					elseif rank_suffix == 12 then rank_suffix = 'Q'
					elseif rank_suffix == 13 then rank_suffix = 'K'
					elseif rank_suffix == 14 then rank_suffix = 'A'
				end
				G.hand.highlighted[i]:set_base(G.P_CARDS[suit_prefix..rank_suffix])
			return true end}))
		end
		for i=1, #G.hand.highlighted, 1 do
			local percent = 0.85 + (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				G.hand.highlighted[i]:flip()
				play_sound('card1', percent)
				G.hand.highlighted[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		may.hand_mod_multchips(may.favhand(), 'mult', -1, #G.hand.highlighted * card.ability.extra.bonus, false, card)
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
			G.hand:unhighlight_all() 
		return true end}))
	end,
}

SMODS.Consumable {
	key = 'hanged_man_upsd',
	set = 'upside_down_tarots',
	name = 'HannaH MaM',
	loc_txt = {
		name = 'HannaH MaM',
		text = {
			{
				"{C:attention}Duplicate{} all selected {C:attention}playing cards{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 7, y = 4 },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_hanged_man', 
	can_use = function(self, card)
		return may.canuse() and #G.hand.highlighted ~= 0
	end,
	use = function(self, card, area, copier)
		for k, v in pairs(G.hand.highlighted) do
			G.playing_card = (G.playing_card and G.playing_card + 1) or 1
			local _card = copy_card(v, nil, nil, G.playing_card)
			_card:add_to_deck()
			G.deck.config.card_limit = G.deck.config.card_limit + 1
			table.insert(G.playing_cards, _card)
			G.hand:emplace(_card)
			play_sound('card1')
		end
		playing_card_joker_effects(new_cards)
	end,
}

SMODS.Consumable {
	key = 'death_upsd',
	set = 'upside_down_tarots',
	name = 'DeaeD',
	loc_txt = {
		name = 'DeaeD',
		text = {
			{
				"{C:attention}Randomize{} all {C:attention}suit and rank{} matching instances of a",
				"selected {C:attention}playing card{} from full deck",
				may.pager(),
				"{C:money}+$#1#{}",
				may.pager(),
				"{C:inactive}Selected card must not be rankless and/or suitless{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 6, y = 4 },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	config = { extra = { dollars = 10 } },
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_death', 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollars } }
	end,
	can_use = function(self, card)
		return may.canuse() and #G.hand.highlighted == 1 and not (G.hand.highlighted[1]:norank() or G.hand.highlighted[1]:nosuit())
	end,
	use = function(self, card, area, copier)
		local target = G.hand.highlighted[1]
		for k, v in pairs(G.playing_cards) do
			if v:get_id() == target:get_id() and v:is_suit(target.base.suit) then
				may.randomise({v}, not table_hasvalue(G.hand.cards, v))
			end
		end
		ease_dollars(card.ability.extra.dollars)
	end,
}

SMODS.Consumable {
	key = 'temperance_upsd',
	set = 'upside_down_tarots',
	name = 'TempepmeT',
	loc_txt = {
		name = 'TempepmeT',
		text = {
			{
				"{C:mult}Decrease{} {C:money}Interest Cap{} by", 
				"the {C:money}sell value{} of a random {C:attention}Joker{},", 
				"then earn the {C:money}sell value{} of", 
				"all held {C:attention}Consumables{} {X:green,C:white}X#1#{} as {C:money}money{}",
				"{C:inactive}Currently{} {C:money}+$#2#{}"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 5, y = 4 },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	config = { extra = { mul = 3 } },
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_temperance', 
	can_use = function(self, card)
		return may.canuse() and #G.jokers.cards >= 1 and #G.consumeables.cards >= 1
	end,
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = { key = "may_interest_tutorial", set = "Other" }
		local val = 0
		if G.consumeables then
			for k, v in pairs(G.consumeables.cards) do
				val = val + v.sell_cost
			end
		end 
		return { vars = { card.ability.extra.mul, val * card.ability.extra.mul } }
	end, 
	use = function(self, card, area, copier)
		local joker = pseudorandom_element(G.jokers.cards, pseudoseed('c_may_temperance_upsd'))
		local val = 0
		for k, v in pairs(G.consumeables.cards) do
			val = val + v.sell_cost
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot2')
			joker:juice_up(0.3, 0.5)
		return true end}))
		may.ease_interest_cap(-1, joker.sell_cost)
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('timpani')
			card:juice_up(0.3, 0.5)
		return true end}))
		ease_dollars(val * card.ability.extra.mul)
	end,
}

SMODS.Consumable {
	key = 'devil_upsd',
	set = 'upside_down_tarots',
	name = 'DeveD',
	loc_txt = {
		name = 'DeveD',
		text = {
			{
				"{C:mult}Remove{} {C:attention}Gold{} {C:dark_edition}Enhancement{} from",
				"all cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}Affected{} cards gain {X:chips,C:white}+X0.3{} {C:attention}held in hand{} Chips"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 4, y = 4 },
	config = { extra = { bonus = 0.3, target_enhancement = 'm_gold' } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_devil', 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS[target_enhancement]
		return { vars = { card.ability.extra.bonus } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				table.insert(targets, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 - (i - 0.999) / (#targets - 0.998) * 0.3
			targets[i]:set_ability(G.P_CENTERS.c_base, nil, true)
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function() 
				play_sound('may_permabonus', percent)
				targets[i]:juice_up(0.3, 0.3)
				targets[i].ability.perma_h_x_chips = (targets[i].ability.perma_h_x_chips or 0) + card.ability.extra.bonus
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'tower_upsd',
	set = 'upside_down_tarots',
	name = 'TowoT',
	loc_txt = {
		name = 'TowoT',
		text = {
			{
				"{C:mult}Remove{} {C:attention}Stone{} {C:dark_edition}Enhancement{} from",
				"all cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}Affected{} cards gain {C:money}+#1#{} {C:attention}held in hand{} dollars"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 3, y = 4 },
	config = { extra = { bonus = 5, target_enhancement = 'm_stone' } },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_tower', 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS[target_enhancement]
		return { vars = { card.ability.extra.bonus } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.hand.cards) do
			if SMODS.has_enhancement(v, card.ability.extra.target_enhancement) then
				table.insert(targets, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 - (i - 0.999) / (#targets - 0.998) * 0.3
			targets[i]:set_ability(G.P_CENTERS.c_base, nil, true)
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function() 
				play_sound('may_permabonus', percent)
				targets[i]:juice_up(0.3, 0.3)
				targets[i].ability.perma_h_dollars = (targets[i].ability.perma_h_dollars or 0) + card.ability.extra.bonus
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'star_upsd',
	set = 'upside_down_tarots',
	name = 'SttS',
	loc_txt = {
		name = 'SttS',
		text = {
			{
				"{C:attention}Randomize{} the {C:attention}suit{} of all",
				"{C:diamonds}Diamond{} cards {C:attention}held in hand{}",
				may.pager(),
				"Convert all other {C:attention}cards{} held in hand into {C:clubs}Clubs{}"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 2, y = 4 },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	config = { extra = { target_suit = 'Diamonds', conv_suit = 'Clubs' } },
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_star', 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollars } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if v:is_suit(card.ability.extra.target_suit) then
				return may.canuse()
			end
		end
	end,
	use = function(self, card, area, copier)
		local targets = {}
		local other = {}
		for k, v in pairs(G.hand.cards) do
			if v:is_suit(card.ability.extra.target_suit) then
				table.insert(targets, v)
			else
				table.insert(other, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:change_suit(pseudorandom_element(G.P_CARDS, pseudoseed('may_star_upsd'))['suit'])
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #other, 1 do
			local percent = 1.15 - (i - 0.999) / (#other - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				other[i]:flip()
				play_sound('card1', percent)
				other[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #other, 1 do
			local percent = 0.85 + (i - 0.999) / (#other - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
				other[i]:change_suit(card.ability.extra.conv_suit)
				other[i]:flip()
				play_sound('card1', percent)
				other[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'moon_upsd',
	set = 'upside_down_tarots',
	name = 'MooM',
	loc_txt = {
		name = 'MooM',
		text = {
			{
				"{C:attention}Randomize{} the {C:attention}suit{} of all",
				"{C:clubs}Club{} cards {C:attention}held in hand{}",
				may.pager(),
				"Convert all other {C:attention}cards{} held in hand into {C:hearts}Hearts{}"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 1, y = 4 },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	config = { extra = { target_suit = 'Clubs', conv_suit = 'Hearts' } },
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_moon', 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollars } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if v:is_suit(card.ability.extra.target_suit) then
				return may.canuse()
			end
		end
	end,
	use = function(self, card, area, copier)
		local targets = {}
		local other = {}
		for k, v in pairs(G.hand.cards) do
			if v:is_suit(card.ability.extra.target_suit) then
				table.insert(targets, v)
			else
				table.insert(other, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:change_suit(pseudorandom_element(G.P_CARDS, pseudoseed('may_star_upsd'))['suit'])
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #other, 1 do
			local percent = 1.15 - (i - 0.999) / (#other - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				other[i]:flip()
				play_sound('card1', percent)
				other[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #other, 1 do
			local percent = 0.85 + (i - 0.999) / (#other - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
				other[i]:change_suit(card.ability.extra.conv_suit)
				other[i]:flip()
				play_sound('card1', percent)
				other[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'sun_upsd',
	set = 'upside_down_tarots',
	name = 'SuS',
	loc_txt = {
		name = 'SuS',
		text = {
			{
				"{C:attention}Randomize{} the {C:attention}suit{} of all",
				"{C:hearts}Heart{} cards {C:attention}held in hand{}",
				may.pager(),
				"Convert all other {C:attention}cards{} held in hand into {C:spades}Spades{}"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 0, y = 4 },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	config = { extra = { target_suit = 'Hearts', conv_suit = 'Spades' } },
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_sun', 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollars } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if v:is_suit(card.ability.extra.target_suit) then
				return may.canuse()
			end
		end
	end,
	use = function(self, card, area, copier)
		local targets = {}
		local other = {}
		for k, v in pairs(G.hand.cards) do
			if v:is_suit(card.ability.extra.target_suit) then
				table.insert(targets, v)
			else
				table.insert(other, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:change_suit(pseudorandom_element(G.P_CARDS, pseudoseed('may_star_upsd'))['suit'])
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #other, 1 do
			local percent = 1.15 - (i - 0.999) / (#other - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				other[i]:flip()
				play_sound('card1', percent)
				other[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #other, 1 do
			local percent = 0.85 + (i - 0.999) / (#other - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
				other[i]:change_suit(card.ability.extra.conv_suit)
				other[i]:flip()
				play_sound('card1', percent)
				other[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

SMODS.Consumable {
	key = 'judgement_upsd',
	set = 'upside_down_tarots',
	name = 'JudgegduJ',
	loc_txt = {
		name = 'JudgegduJ',
		text = {
			{
				"{C:mult}Destroy{} a {C:attention}random non-fusion Joker{}",
				may.pager(),
				"Create {C:attention}#1#{} random {C:dark_edition}Negative{} {C:tarot}Tarot Cards{}"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 9, y = 3 },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	config = { extra = { tarots = 8 } },
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_judgement', 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		return { vars = { card.ability.extra.tarots } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.jokers.cards) do
			if not v:may_is_fusion() then
				return may.canuse()
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
		for k, v in pairs(G.jokers.cards) do
			if not v:may_is_fusion() then
				table.insert(targets, v)
			end
		end
		local target = pseudorandom_element(targets, pseudoseed('may_judgement_upsd'))
		target:start_dissolve()
		target = nil
		for i=1, card.ability.extra.tarots, 1 do
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
				play_sound('timpani', 0.5)
				local card2 = create_card('Tarot', G.consumeables, nil, nil, nil, nil, nil, 'may_judgement_upsd')
				card2:set_edition({negative = true}, true)
				card2:add_to_deck()
				G.consumeables:emplace(card2)
				card:juice_up(0.3, 0.5)
			return true end}))
		end
	end,
}


SMODS.Consumable {
	key = 'world_upsd',
	set = 'upside_down_tarots',
	name = 'WoroW',
	loc_txt = {
		name = 'WoroW',
		text = {
			{
				"{C:attention}Randomize{} the {C:attention}suit{} of all",
				"{C:spades}Spade{} cards {C:attention}held in hand{}",
				may.pager(),
				"Convert all other {C:attention}cards{} held in hand into {C:diamonds}Diamonds{}"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 8, y = 3 },
	atlas = 'upside_down',
	cost = 6,
	unlocked = true,
	config = { extra = { target_suit = 'Spades', conv_suit = 'Diamonds' } },
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_world', 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollars } }
	end,
	can_use = function(self, card)
		for k, v in pairs(G.hand.cards) do
			if v:is_suit(card.ability.extra.target_suit) then
				return may.canuse()
			end
		end
	end,
	use = function(self, card, area, copier)
		local targets = {}
		local other = {}
		for k, v in pairs(G.hand.cards) do
			if v:is_suit(card.ability.extra.target_suit) then
				table.insert(targets, v)
			else
				table.insert(other, v)
			end
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			card:juice_up(0.3, 0.5)
		return true end}))
		for i=1, #targets, 1 do
			local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #targets, 1 do
			local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function() 
				targets[i]:change_suit(pseudorandom_element(G.P_CARDS, pseudoseed('may_star_upsd'))['suit'])
				targets[i]:flip()
				play_sound('card1', percent)
				targets[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #other, 1 do
			local percent = 1.15 - (i - 0.999) / (#other - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function() 
				other[i]:flip()
				play_sound('card1', percent)
				other[i]:juice_up(0.3, 0.3)
			return true end}))
		end
		for i=1, #other, 1 do
			local percent = 0.85 + (i - 0.999) / (#other - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
				other[i]:change_suit(card.ability.extra.conv_suit)
				other[i]:flip()
				play_sound('card1', percent)
				other[i]:juice_up(0.3, 0.3)
			return true end}))
		end
	end,
}

-- Upside Down Planets

-- original planet key, name, hand1, hand2, x, y, base key
may.upside_down_planets = {
	{'mercury', 'MercreM', 'Pair', 'Two Pair', 9, 2},
	{'venus', 'VeneV', 'Three of a Kind', 'Straight', 8, 2},
	{'earth', 'EaraE', 'Full House', 'Four of a Kind', 7, 2},
	{'mars', 'MaaM', 'Four of a Kind', 'Straight Flush', 6, 2},
	{'jupiter', 'JupipuJ', 'Flush', 'Full House', 5, 2},
	{'saturn', 'SattaS', 'Straight', 'Flush', 4, 2},
	{'uranus', 'NeptpeN', 'Straight Flush', 'may_Royal Flush', 2, 2},
	{'neptune', 'UraarU', 'Two Pair', 'Three of a Kind', 3, 2},
	{'pluto', 'PlulP', 'High Card', 'Pair', 1, 2},
	{'planet_x', 'PlaalP X', 'Five of a Kind', 'Flush House', 0, 3},
	{'ceres', 'CereC', 'Flush House', 'Flush Five', 1, 3},
	{'eris', 'ErrE', 'Flush Five', 'High Card', 6, 3},
	
	--{'proxima_centauri', 'ProxorP CentneC', 'may_Royal Flush', 'Five of a Kind', 6, 3, 'may_proxima_centauri'},
}

for k, v in pairs(may.upside_down_planets) do
	SMODS.Consumable {
		key = v[1]..'_upsd',
		set = 'upside_down_planets',
		name = v[2],
		loc_txt = {
			name = v[2],
			text = {
				{
					"{C:mult}Level down{} {C:purple}#1#{}",
					"{C:planet}Level up{} {C:purple}#2#{} by {C:planet}+3{}",
				},
				{
					"{C:inactive,E:1}Art by _TeKKen_{}"
				},
			}
		},
		pos = { x = v[5], y = v[6] },
		config = { extra = { hand1 = v[3], hand2 = v[4] } },
		atlas = 'upside_down',
		cost = 6,
		unlocked = true,
		discovered = true,
		no_grc = true,
	hidden = true,
	soul_rate = 0,
		upsd_base = 'c_'..(v[7] or v[1]), 
		show_ring_display = true,
		loc_vars = function(self, info_queue, card)
			return { vars = { localize(v[3], 'poker_hands'), localize(v[4], 'poker_hands') } }
		end,
		can_use = function(self, card)
			return may.canuse() and to_big(G.GAME.hands[card.ability.extra.hand1].level) > to_big(1)
		end,
		use = function(self, card, area, copier)
			may.th(card.ability.extra.hand1)
			if to_number(G.GAME.hands[card.ability.extra.hand1].level) > 1 then
				level_up_hand(card, card.ability.extra.hand1, nil, -1)
			else
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
					play_sound('tarot2')
				return true end}))
			end
			delay(1.3)
			may.th(card.ability.extra.hand2)
			level_up_hand(card, card.ability.extra.hand2, nil, 3)
			delay(1.3)
			may.ch()
		end,
		in_pool = function(self, args)
			return SMODS.is_poker_hand_visible(v[3]) and SMODS.is_poker_hand_visible(v[4])
		end
	}
end

-- Upside Down Spectrals

SMODS.Consumable {
	key = 'familiar_upsd',
	set = 'upside_down_spectrals',
	name = 'FamiimaF',
	loc_txt = {
		name = "FamiimaF",
		text = {
			{
				"{C:mult}Destroys{} all {C:attention}face{} cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}+1{} Hand Size",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 9, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_familiar', 
	can_use = function(self, card)
		if G.hand then 
			for k, v in ipairs(G.hand.cards) do
			    if v:is_face() then
					return may.canuse()
				end
			end
		end 
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
        G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
		    for _, card in ipairs(G.hand.cards) do
			    if card:is_face() then
				    card:start_dissolve(nil, false)
				    table.insert(targets, card)
			    end
		    end
		    SMODS.calculate_context({ remove_playing_cards = true, removed = targets })
		    G.hand:change_size(1) 
            play_sound('may_event')
        return true end})) 
	end
}


SMODS.Consumable {
	key = 'grim_upsd',
	set = 'upside_down_spectrals',
	name = 'GrrG',
	loc_txt = {
		name = "GrrG",
		text = {
			{
				"{C:mult}Destroys{} all {C:attention}Aces held in hand{}",
				may.pager(),
				"{C:attention}-1{} Ante",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 8, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_grim', 
	can_use = function(self, card)
		if G.hand then 
			for k, v in ipairs(G.hand.cards) do
			    if v:get_id() == 14 then
					return may.canuse()
				end
			end
		end 
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
        G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
		    for _, card in ipairs(G.hand.cards) do
			    if card:get_id() == 14 then
				    card:start_dissolve(nil, true)
				    table.insert(targets, card)
			    end
		    end
		    ease_ante(-1)
		    SMODS.calculate_context({ remove_playing_cards = true, removed = targets })
            play_sound('may_event')
        return true end}))
	end
}


SMODS.Consumable {
	key = 'incantation_upsd',
	set = 'upside_down_spectrals',
	name = 'IncantnacnI',
	loc_txt = {
		name = "IncantnacnI",
		text = {
			{
				"{C:mult}Destroys{} all {C:attention}numbered{} cards {C:attention}held in hand{}",
				may.pager(),
				"{C:attention}+1{} Consumable Slot",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 7, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_incantation', 
	can_use = function(self, card)
		if G.hand then 
			for k, v in ipairs(G.hand.cards) do
			    if v:may_is_number() then
					return may.canuse()
				end
			end
		end 
		return false
	end,
	use = function(self, card, area, copier)
		local targets = {}
        G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
		    for k, v in ipairs(G.hand.cards) do
			    if v:may_is_number() then
				    v:start_dissolve(nil, false)
				    table.insert(targets, v)
			    end
		    end
		    G.consumeables:change_size(1)
		    SMODS.calculate_context({ remove_playing_cards = true, removed = targets })
            play_sound('may_event')
        return true end}))
	end
}

SMODS.Consumable {
	key = 'talisman_upsd',
	set = 'upside_down_spectrals',
	name = 'TalilaT',
	loc_txt = {
		name = "TalilaT",
		text = {
			{
				"{C:mult}Removes{} {C:attention}Gold Seal{} from", 
				"all cards in {C:attention}full deck{}",
				may.pager(),
				"Gives all {C:attention}cards{} held in hand", 
				"random {C:dark_edition}Enhancements{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 6, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_talisman', 
	can_use = function(self, card)
		for k, v in pairs(G.playing_cards) do 
			if v.seal and v.seal == 'Gold' then 
				return may.canuse() and #G.hand.cards > 0
			end 
		end
		return false
	end,
	loc_vars = function(self, info_queue, card) 
		info_queue[#info_queue + 1] = SMODS.Seals['Gold']
	end,
	use = function(self, card, area, copier)
		local enhance = {}
		for k, v in ipairs(G.P_CENTER_POOLS['Enhanced']) do
			if v.key ~= 'm_stone' then
				table.insert(enhance, v)
			end
		end
		for _, card in ipairs(G.playing_cards) do
			if card.seal and card.seal == 'Gold' then
			    G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    card:set_seal(nil, true, false)
					if card.area == G.play or card.area == G.hand then
						card:juice_up(0.3, 0.5)
						play_sound('tarot1')
					end
				return true end}))
			end
		end
		for k, v in ipairs(G.hand.cards) do
			local percent = 1.15 - (k - 0.999) / (#G.hand.cards - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				v:flip()
				v:juice_up(0.3, 0.5)
				play_sound('card1', percent)
				delay(0.5)
			return true end}))
		end
		for k, v in ipairs(G.hand.cards) do
			local percent = 0.85 + (k - 0.999) / (#targets - 0.998) * 0.3
			G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				v:set_ability(pseudorandom_element(enhance, pseudoseed('may_talisman_upsd')), false, false) 
				v:flip()
				play_sound('tarot1', percent)
				delay(0.5)
			return true end}))
		end
	end
}

SMODS.Consumable {
	key = 'aura_upsd',
	set = 'upside_down_spectrals',
	name = 'AuuA',
	loc_txt = {
		name = "AuuA",
		text = {
			{
				"{C:attention}Select{} a {C:attention}playing card{} with an {C:dark_edition}Edition{}",
				may.pager(),
				"{C:mult}Remove{} its {C:dark_edition}Edition{} and {C:planet}level up{}",
				"{C:attention}3{} random {C:purple}Poker Hands{} by {C:planet}+10{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 5, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_aura', 
	show_ring_display = true,
	can_use = function(self, card)
		local other
		for k, v in pairs(G.hand.highlighted) do 
			if v ~= card then 
				other = v
			end 
		end
		if other then
			return may.canuse() and #G.hand.highlighted <= (1 + (card.area == G.hand and 1 or 0)) and #G.hand.highlighted > (card.area == G.hand and 1 or 0) and other.edition
		end
		return false
	end,
	use = function(self, card, area, copier)
		local other
		for k, v in pairs(G.hand.highlighted) do 
			if v ~= card then 
				other = v
			end 
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('tarot1')
			other:juice_up(0.3, 0.5)
			other:set_edition(nil, true, true)
		return true end}))
		for i=1, 3, 1 do
			local hand = may.rndhand()
			may.th(hand)
			level_up_hand(card, hand, nil, 10)
			may.ch()
		end
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2,func = function() 
			G.hand:unhighlight_all() 
		return true end}))
	end
}

SMODS.Consumable {
	key = 'wraith_upsd',
	set = 'upside_down_spectrals',
	name = 'WraarW',
	loc_txt = {
		name = "WraarW",
		text = {
			{
				"{C:mult}Destroy{} all {X:rare,C:white}Rare{} {C:attention}Jokers{}",
				may.pager(),
				"{C:green}+2{} {C:chips}hands{} and {C:mult}discards{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 4, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_wraith', 
	can_use = function(self, card) 
		if G.jokers then 
			for k, v in pairs(G.jokers.cards) do
				if v:gc().rarity == 3 then
				    return may.canuse()
				end
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		for k, v in pairs(G.jokers.cards) do
			if v:gc().rarity == 3 then
                G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    v:start_dissolve(nil, false)
					v:juice_up(0.3, 0.5)
                    play_sound('card3')
                return true end}))
			end
		end
		ease_hands_played(2)
		ease_discard(2)
		G.GAME.round_resets.hands = G.GAME.round_resets.hands + 2
		G.GAME.round_resets.discards = G.GAME.round_resets.discards + 2
	end
}

SMODS.Consumable {
	key = 'sigil_upsd',
	set = 'upside_down_spectrals',
	name = 'SigiS',
	loc_txt = {
		name = "SigiS",
		text = {
			{
				"{C:attention}Select{} a {C:attention}playing card{}",
				"{C:mult}Destroys{} all {C:attention}cards{} in {C:attention}full deck{}", 
				"with that card's suit {C:attention}suit{}",
				may.pager(),
				"{X:money,C:white}X1.5${}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 3, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_sigil', 
	can_use = function(self, card)
		return may.canuse() and G.hand and #G.hand.highlighted == (1 + (card.area == G.hand and 1 or 0))
	end,
	use = function(self, card, area, copier)
		local other
		for k, v in pairs(G.hand.highlighted) do 
			if v ~= card then 
				other = v
			end 
		end
		local targets = {}
		local suit = other.base.suit
		for k, v in pairs(G.playing_cards) do
			if v.base.suit == suit then
                G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    v:start_dissolve(nil, false)
                return true end})) 
				table.insert(targets, card)
			end
		end
		may.hypermoney(0, 1.5)
        G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
            play_sound('may_event')
        return true end}))
		SMODS.calculate_context({ remove_playing_cards = true, removed = targets })
	end
}

SMODS.Consumable {
	key = 'ouija_upsd',
	set = 'upside_down_spectrals',
	name = 'OuiuO',
	loc_txt = {
		name = "OuiuO",
		text = {
			{
				"{C:attention}Select{} a {C:attention}playing card{}",
				"{C:mult}Destroys{} all {C:attention}cards{} in {C:attention}full deck{} with", 
				"that card's {C:attention}rank{}",
				may.pager(),
				"{C:attention}Redeem{} a {C:attention}random{} {C:green}Voucher{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 2, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_ouija', 
	can_use = function(self, card)
		return may.canuse() and G.hand and #G.hand.highlighted == (1 + (card.area == G.hand and 1 or 0))
	end,
	use = function(self, card, area, copier)
		local other
		for k, v in pairs(G.hand.highlighted) do 
			if v ~= card then 
				other = v
			end 
		end
		local targets = {}
		local rank = other:get_id()
		for k, v in pairs(G.playing_cards) do
			if v:get_id() == rank then
                G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    v:start_dissolve(nil, false)
                return true end}))
				table.insert(targets, v)
			end
		end
		SMODS.calculate_context({ remove_playing_cards = true, removed = targets })
        G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
            play_sound('may_event')
        return true end}))
		G.E_MANAGER:add_event(Event({func = function()
			may.voucher()
		return true end}))
	end
}

SMODS.Consumable {
	key = 'ectoplasm_upsd',
	set = 'upside_down_spectrals',
	name = 'EctopotcE',
	loc_txt = {
		name = "EctopotcE",
		text = {
			{
				"{C:mult}Removes{} {C:dark_edition}Negative{} from {C:attention}all{} {C:attention}Jokers{}",
				may.pager(),
				"Creates {C:attention}10{} random {C:dark_edition}Negative{} {C:dark_edition}Modifier Cards{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 1, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_ectoplasm', 
	loc_vars = function(self, info_queue, card) 
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
	end, 
	can_use = function(self, card)
		if G.jokers then 
		    for k, v in pairs(G.jokers.cards) do
				if v.edition and v.edition.key == 'e_negative' then
				    return may.canuse()
				end 
			end
	    end
	end,
	use = function(self, card, area, copier)
		local jokers_found = {}
		for k, v in pairs(G.jokers.cards) do
			if v.edition and v.edition.type == 'negative' then
                G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    v.edition = nil
                    play_sound('tarot1')
                    v:juice_up(0.3, 0.5)
                return true end})) 
			end
		end
		for i=1, 10, 1 do
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
				local edition = create_card("may_modifiercard", G.consumables, nil, nil, nil, nil, nil, "may_ectoplasm_upsd")
				edition:add_to_deck()
				G.consumeables:emplace(edition)
				edition:set_edition({negative = true}, true)
				play_sound('timpani')
			return true end}))
		end
	end
}

SMODS.Consumable {
	key = 'immolate_upsd',
	set = 'upside_down_spectrals',
	name = 'ImmoommI',
	loc_txt = {
		name = "ImmoommI",
		text = {
			{
				"{C:attention}Duplicates{} up to {C:attention}5{} selected playing cards",
				may.pager(),
				"{X:mult,C:white}+X0.5{} Mult to {C:attention}most played{}", 
				"{C:planet}Poker Hand{} per selected {C:attention}card{}",
				may.pager(),
				"{C:inactive}Will upgrade #1#{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 0, y = 1 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_immolate', 
	can_use = function(self, card)
		return may.canuse() and G.hand and #G.hand.highlighted <= (5 + (card.area == G.hand and 1 or 0))
	end,
	loc_vars = function(self, info_queue, card)
		return { vars = { may.favhand() } }
	end,
	use = function(self, card, area, copier)
		for k, v in pairs(G.hand.highlighted) do
			G.playing_card = (G.playing_card and G.playing_card + 1) or 1
			local _card = copy_card(v, nil, nil, G.playing_card)
			_card:add_to_deck()
			G.deck.config.card_limit = G.deck.config.card_limit + 1
			table.insert(G.playing_cards, _card)
			G.hand:emplace(_card)
		end
		playing_card_joker_effects(new_cards)
		may.hand_mod_multchips(may.favhand(), 'mult', 0, #G.hand.highlighted*0.5)
	end
}

SMODS.Consumable {
	key = 'ankh_upsd',
	set = 'upside_down_spectrals',
	name = 'AnnA',
	loc_txt = {
		name = "AnnA",
		text = {
			{
				"{C:mult}Destroys{} all {C:attention}duplicate Jokers{}",
				may.pager(),
				"{C:attention}Creates{} a {C:attention}random{} {X:"..may.epic_key..",C:white}Epic{} {C:attention}Joker{}",
				"{C:inactive}Does not require room{}"
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 9, y = 0 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_ankh', 
	can_use = function(self, card)
		local joker_keys = {}
		if G.jokers then
			for k, v in pairs(G.jokers.cards) do
				if not table_hasvalue(joker_keys, v:gc().key) then
					table.insert(joker_keys, v:gc().key)
				else
				    return may.canuse()
				end
			end
		end
		return false
	end,
	use = function(self, card, area, copier)
		local joker_keys = {}
		local duplicates = {}
		for k, v in pairs(G.jokers.cards) do
			if not table_hasvalue(joker_keys, v:gc().key) then
				table.insert(joker_keys, v:gc().key)
			else
				table.insert(duplicates, v)
			end
		end
		for k, v in pairs(duplicates) do
            G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
			    v:start_dissolve(nil, false)
                play_sound('card3')
            return true end})) 
		end
		delay(0.5)
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
		    local card2 = create_card("Joker", G.consumables, nil, may.epic_key, nil, nil, nil, "may_ankh_upsd")
		    card2:add_to_deck()
		    G.jokers:emplace(card2)
            play_sound('timpani')
        return true end})) 
	end
}

SMODS.Consumable {
	key = 'deja_vu_upsd',
	set = 'upside_down_spectrals',
	name = 'DeeD VV',
	loc_txt = {
		name = "DeeD VV",
		text = {
			{
				"{C:mult}Removes{} {C:attention}Red Seal{} from", 
				"all cards in {C:attention}full deck{}",
				may.pager(),
				"Gives all {C:attention}Jokers{} random {C:dark_edition}Editions{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 8, y = 0 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_deja_vu', 
	can_use = function(self, card)
		local joker_available
		local seal
		for k, v in pairs(G.jokers.cards) do 
			if not v.edition then 
				joker_available = true 
				break
			end 
		end
		for k, v in pairs(G.playing_cards) do 
			if v.seal and v.seal == 'Red' then 
				seal = true 
				break 
			end 
		end
		return may.canuse() and joker_available and seal
	end,
	loc_vars = function(self, info_queue, card) 
		info_queue[#info_queue + 1] = SMODS.Seals['Red']
	end,
	use = function(self, card, area, copier)
		for _, card in ipairs(G.playing_cards) do
			if card.seal and card.seal == 'Red' then
			    G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    card:set_seal(nil, true, false)
					if card.area == G.play or card.area == G.hand then
						card:juice_up(0.3, 0.5)
						play_sound('tarot1')
					end
				return true end}))
			end
		end
		for i = 1, #G.jokers.cards do
			local joker = G.jokers.cards[i]
			G.E_MANAGER:add_event(Event({trigger = "after",delay = 0.15,func = function()
				if not joker.edition then
					joker:set_edition(poll_edition('may_deja_vu_upsd', nil, true, true))
				end
			return true end}))
		end
	end
}

SMODS.Consumable {
	key = 'hex_upsd',
	set = 'upside_down_spectrals',
	name = 'HeH',
	loc_txt = {
		name = "HeH",
		text = {
			{
				"{C:mult}Removes{} {C:dark_edition}Polychrome{} Edition from all Jokers",
				may.pager(),
				"{C:money}+1{} Interest",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 7, y = 0 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_hex', 
	loc_vars = function(self, info_queue, card) 
		info_queue[#info_queue + 1] = { key = "may_interest_tutorial", set = "Other" }
		info_queue[#info_queue + 1] = G.P_CENTERS.e_polychrome
	end,
	can_use = function(self, card)
		for k, v in pairs(G.jokers.cards) do 
			if v.edition and v.edition.key == 'e_polychrome' then
				return may.canuse()
			end 
		end 
	    return false
	end,
	use = function(self, card, area, copier)
		for _, card in ipairs(G.jokers.cards) do
			if card.edition and card.edition.type == 'polychrome' then
                G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    card:set_edition(nil, true, false)
                    play_sound('tarot1')
                    card:juice_up()
                return true end}))
			end
		end
		delay(0.5)
		may.ease_interest(1)
	end
}

SMODS.Consumable {
	key = 'trance_upsd',
	set = 'upside_down_spectrals',
	name = 'TraarT',
	loc_txt = {
		name = "TraarT",
		text = {
			{
				"{C:mult}Removes{} {C:attention}Blue Seal{} from",
				"all cards in {C:attention}full deck{}",
				may.pager(),
				"Applies {C:dark_edition}Negative{} to a random {C:attention}Joker{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 6, y = 0 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_trance', 
	can_use = function(self, card) 
		local joker_available
		local seal
		for k, v in pairs(G.jokers.cards) do 
			if not v.edition then 
				joker_available = true 
				break
			end 
		end
		for k, v in pairs(G.playing_cards) do 
			if v.seal and v.seal == 'Blue' then 
				seal = true 
				break 
			end 
		end
		return may.canuse() and seal and joker_available
	end,
	loc_vars = function(self, info_queue, card) 
		info_queue[#info_queue + 1] = SMODS.Seals['Blue']
		info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
	end,
	use = function(self, card, area, copier)
		for _, card in ipairs(G.playing_cards) do
			if card.seal and card.seal == 'Blue' then
			    G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    card:set_seal(nil, true, false)
					if card.area == G.play or card.area == G.hand then
						card:juice_up(0.3, 0.5)
						play_sound('tarot1')
					end
				return true end}))
			end
		end
		local targets = {}
		for k, v in pairs(G.jokers.cards) do
			if not v.edition then
				table.insert(targets, v)
			end
		end
		local joker = pseudorandom_element(targets, pseudoseed('may_trance_upsd'))
        G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
		    joker:set_edition({negative = true})
        return true end}))
	end
}

SMODS.Consumable {
	key = 'medium_upsd',
	set = 'upside_down_spectrals',
	name = 'MeddeM',
	loc_txt = {
		name = "MeddeM",
		text = {
			{
				"{C:mult}Removes{} {C:attention}Purple Seal{} from",
				"all cards in {C:attention}full deck{}",
				may.pager(),
				"{X:money,C:white}X1.2${}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 5, y = 0 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_medium', 
	can_use = function(self, card)
		for k, v in pairs(G.playing_cards) do 
			if v.seal and v.seal == 'Purple' then 
				return may.canuse()
			end 
		end
		return false
	end,
	loc_vars = function(self, info_queue, card) 
		info_queue[#info_queue + 1] = SMODS.Seals['Purple']
	end,
	use = function(self, card, area, copier)
		for _, card in ipairs(G.playing_cards) do
			if card.seal and card.seal == 'Purple' then
			    G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    card:set_seal(nil, true, false)
					if card.area == G.play or card.area == G.hand then
						card:juice_up(0.3, 0.5)
						play_sound('tarot1')
					end
				return true end}))
			end
		end
		may.hypermoney(0, 1.2, false)
	end
}

SMODS.Consumable {
	key = 'cryptid_upsd',
	set = 'upside_down_spectrals',
	name = 'CrypyrC',
	loc_txt = {
		name = "CrypyrC",
		text = {
			{
				"{C:mult}Destroys{} all suit and rank {C:attention}duplicates{}",
				"of a random {C:attention}playing card{}",
				may.pager(),
				"{C:money}+5{} Interest Cap",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 4, y = 0 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_cryptid', 
	can_use = function(self, card)
		return may.canuse()
	end,
	loc_vars = function(self, info_queue, card) 
		info_queue[#info_queue + 1] = { key = "may_interest_tutorial", set = "Other" }
	end,
	use = function(self, card, area, copier)
		local targets = {}
		local selected_card = pseudorandom_element(G.playing_cards, pseudoseed('may_cryptid_upsd'))
		for k, v in pairs(G.playing_cards) do
			if v:get_id() == selected_card:get_id() and v.base.suit == selected_card.base.suit then
				G.E_MANAGER:add_event(Event({trigger = 'after',delay = 0.15,func = function() 
				    v:start_dissolve(nil, false)
					play_sound('card3')
				return true end})) 
				table.insert(targets, card)
			end
		end
		delay(0.5)
		may.ease_interest_cap(-1, 5)
		SMODS.calculate_context({ remove_playing_cards = true, removed = targets })
	end
}

SMODS.Consumable {
	key = 'soul_upsd',
	set = 'upside_down_spectrals',
	name = 'SooS',
	loc_txt = {
		name = "SooS",
		text = {
			{
				"{C:mult}Destroys{} all {X:legendary,C:white}Legendary{} {C:attention}Jokers{}",
				may.pager(),
				"{C:attention}Creates{} {C:attention}random{} {C:dark_edition}Negative{} {X:may_epic,C:white}Epic{} {C:attention}Jokers{}",
				"for every {C:mult}destroyed{} {C:attention}Joker{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 7, y = 3 },
	soul_pos = { x = 3, y = 0 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_soul', 
	custom_soul_anim = function(self, layer)
		local scale_mod = 0.05 - 0.05 * math.sin(1.8 * G.TIMERS.REAL) - 0.07 * math.sin(0.5 * (G.TIMERS.REAL - math.floor(G.TIMERS.REAL)) * math.pi * 14) * ( 1 + (G.TIMERS.REAL - math.floor(G.TIMERS.REAL))) ^ 1.5
        local rotate_mod = 0.1 * math.sin(1.219 * G.TIMERS.REAL) - 0.07 * math.sin((G.TIMERS.REAL) * math.pi * 5) * (1 + (G.TIMERS.REAL - math.floor(G.TIMERS.REAL))) ^ 1.7

        self.children.floating_sprite:draw_shader('dissolve', 0, nil, nil, self.children.center, scale_mod, rotate_mod, nil, 0.1 + 0.03 * math.sin(1.8 * G.TIMERS.REAL), nil, 0.6)
        self.children.floating_sprite:draw_shader('dissolve', nil, nil, nil, self.children.center, scale_mod, rotate_mod)
	end,
	can_use = function(self, card)
		return may.canuse()
	end,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
    end,
	use = function(self, card, area, copier)
		local amount = 0
		for k, v in pairs(G.jokers.cards) do
			if v:gc().rarity == 4 then
                amount = amount + 1 
                G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
				    v:start_dissolve(nil, false)
                    play_sound('card3')
                return true end}))
			end
		end
		delay(0.5)
		for i=1, amount, 1 do
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
				local card2 = create_card("Joker", G.jokers, nil, may.epic_key, nil, nil, nil, "may_soul_upsd")
				card2:add_to_deck()
				G.jokers:emplace(card2)
                card2:set_edition('e_negative')
                play_sound('timpani')
            return true end}))
		end
	end
}

SMODS.Consumable {
	key = 'black_hole_upsd',
	set = 'upside_down_spectrals',
	name = 'BlalB HooH',
	config = { extra = { tags = 8 } },
	loc_txt = {
		name = "BlalB HooH",
		text = {
			{
				"{C:mult}Levels down{} {C:attention}all{} {C:purple}Poker Hands{}",
				may.pager(),
				"Creates {C:attention}#1#{} random {C:attention}Tags{}",
			},
			{
				"{C:inactive,E:1}Art by _TeKKen_{}"
			},
		}
	},
	pos = { x = 0, y = 2 },
	atlas = 'upside_down',
	cost = 8,
	unlocked = true,
	discovered = true,
    no_grc = true,
	hidden = true,
	soul_rate = 0,
	upsd_base = 'c_black_hole', 
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.tags } }
    end, 
	can_use = function(self, card)
		return may.canuse()
	end,
	use = function(self, card, area, copier)
		may.level_up_all_hands(card, false, -1)
		G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
			play_sound('may_bundle')
			card:may_explode(nil, nil, true)
			for i = 1, card.ability.extra.tags do
				may.random_tag()
			end
		return true end}))
	end, 
}