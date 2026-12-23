-- Legendary Jokers

may.blue_album_messages = {
	"What's with these homies dissing my girl?",
	"Where I come from is a piece of crap",
	"Why do they gotta front?",
	"but it weer :blue_heart:",
	"What did we ever do to these guys",
	"that made them so violent?",
	"In the mini-mall",
	"5 Pcs. Tweezer Set",
	"It's a crying shame I'm all alone.",
	"Why bother?",
	"This happened to be twice before."
}
	
SMODS.Joker {
	key = 'blue_album',
	loc_txt = {
		name = 'Blue Album',
		text = {
			{
				"This Joker {C:attention}gains{} "..may.hyp(1, 'mult', '+^#1#').." Mult", 
				"before scoring if {C:attention}Joker Slots{}",
				"are {C:mult}not{} {C:attention}fully occupied{}",
				may.pager(40),
				"{C:inactive}Currently ^#2# Mult{}",
				may.pager(40),
				"{C:inactive,E:1,s:0.7}#3#{}",
			},
		}
	},
	sub_text = {
		{
			text = {'Idea: hellory4n'}, 
			colours = {G.C.MONEY}
		}, 
	}, 
	config = { extra = { Emult_gain = 0.03, Emult = 1 } },
	rarity = 4,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	pos = { x = 2, y = 6 },
	cost = 20,
	attributes = {
		'joker_slot', 
		'emult', 
		'scaling'
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.Emult_gain, card.ability.extra.Emult, may.blue_album_messages[math.random(#may.blue_album_messages)] } }
    end,
    add_to_deck = function(self, card, from_debuff)
		if not from_debuff then
			play_sound("may_weezer")
		end
	end,
	calculate = function(self, card, context)
		if context.before and not context.blueprint then
			if #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
				SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "Emult",
                    scalar_value = "Emult_gain",
					scaling_message = {
                        colour = G.C.MULT, 
						message = "It's a crying shame I'm all alone. (Upgraded!)"
					}
                })
			end
		end
		if context.joker_main and card.ability.extra.Emult > 1 then
			return {
				e_mult = card.ability.extra.Emult,
				message = "What's with these homies dissing my ^"..card.ability.extra.Emult.." Mult?",
				card = card,
			}
		end
		if context.forcetrigger then
			SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "Emult",
                scalar_value = "Emult_gain",
				scaling_message = {
                    colour = G.C.MULT, 
					message = "It's a crying shame I'm all alone. (Upgraded!)"
				}
             })
		end
	end
}

SMODS.Joker {
	key = 'mr_nacho',
	loc_txt = {
		name = 'Mr. Nacho',
		text = {
			{
				"{X:money,C:white}+X#1#${} per owned {C:attention}Food Joker{}",
				"{C:inactive}Excludes self, currently X#2#${}", 
				may.pager(45), 
				"{C:inactive,s:0.7,E:1}His power knows no limits.{}", 
				"{C:inactive,s:0.7,E:1}He also tastes like processed cheese.{}", 
			}, 
		}, 
	},
	sub_text = {
		{
			text = {'Art: HuyCorn'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	config = { extra = { x_dollars = 0.05 } },
	rarity = 4,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	discovered = true, 
	pos = { x = 1, y = 13 },
	soul_pos = { x = 2, y = 13 },
	cost = 20,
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
			    if v:has_attribute('food') and v ~= card then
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
}

SMODS.Joker {
	key = 'doggo',
	loc_txt = {
		name = 'DOGGO',
		text = {
			{
				"When a {C:attention}Queen{} of {C:hearts}Hearts{} is {C:attention}discarded{},",
				"create a {C:dark_edition}Negative{} copy of",
				"the {C:attention}last Consumable{} used this run",
				"{C:inactive}Hidden Consumables excluded{}", 
				may.pager(), 
                "{C:inactive,E:1,s:0.7}Woof!{}"
			},
		}
	},
	sub_text = {
		{
			text = {'Art: TheUnseenexplosion'}, 
			colours = {G.C.PURPLE}
		}, 
		{
			text = {'Idea: TheUnseenexplosion'}, 
			colours = {G.C.MONEY}
		}, 
	},
	rarity = 4,
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	pos = { x = 2, y = 1 },
	soul_pos = { x = 3, y = 1 },
	cost = 20,
	attributes = {
		'queen', 
		'hearts', 
		'generation', 
	}, 
	misc_badge = {
		colour = SMODS.Gradients.may_col_instability,
		text_colour = G.C.WHITE,
		text = {
			'Content Creator',
			'TheUnseenExplosion'
		}
	}, 
	loc_vars = function(self, info_queue, card)
		local fool_c = G.GAME.last_consumable and G.P_CENTERS[G.GAME.last_consumable] or nil
		local last_consumable = fool_c and localize { type = 'name_text', key = fool_c.key, set = fool_c.set } or localize('k_none')
		local colour = ((not fool_c) or G.P_CENTERS[G.GAME.last_consumable].hidden) and G.C.RED or G.C.DARK_EDITION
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
							{ n = G.UIT.T, config = { text = ' ' .. last_consumable .. ' ', colour = G.C.UI.TEXT_LIGHT, scale = 0.3, shadow = true } },
						}
					}
				}
			}
		}
		info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
		return { main_end = main_end }
	end,
	add_to_deck = function(self, card, from_debuff)
		if not from_debuff then
			play_sound("may_doggo_spawn", 1, 2)
		end
	end,
	calculate = function(self, card, context)
		if (context.discard and context.other_card:get_id() == 12 and context.other_card:is_suit('Hearts')) or context.forcetrigger then
			if G.GAME.last_consumable then
				if not G.P_CENTERS[G.GAME.last_consumable].hidden then
					G.E_MANAGER:add_event(Event({delay = 0.1, func = function()
						local new = create_card(G.P_CENTERS[G.GAME.last_consumable].set, G.consumeables, nil, nil, nil, nil, G.GAME.last_consumable, nil)
						new.no_forced_edition = true
						new:set_edition('e_negative', true)
						new.no_forced_edition = nil
						new:add_to_deck()
						G.consumeables:emplace(new)
						play_sound('may_doggo_success'..math.random(1, 3))
						play_sound('timpani')
						card:juice_up()
					return true end}))
				end
			end
		end
	end
}

SMODS.Joker {
	key = 'mr_moneybags',
	loc_txt = {
		name = 'Mr. Moneybags',
		text = {
			{
				"When {C:attention}Blind{} is selected, {X:chips,C:white}X#1#{} hands,", 
				"but {X:money,C:white}+X#2#{} global money gain per {C:mult}lost{} {C:chips}hand{}", 
				"until {C:attention}end of round{}", 
				"{C:inactive}Currently #3#, hands round up{}", 
				may.pager(55),
				"{C:inactive,E:1,s:0.7}I worked so hard to be born rich!{}",
			}, 
		}
	},
	sub_text = {
		{
			text = {'Character: Big Money!'}, 
			colours = {G.C.GREEN}
		}, 
	},
	config = { extra = { x_hands = 0.5, mul = 0.2, lost = 0 } },
	rarity = 4,
	atlas = 'placeholder',
	blueprint_compat = false,
	demicoloncompat = true,
	pos = { x = 1, y = 0 },
	soul_pos = { x = 2, y = 0 },
	cost = 20,
	attributes = {
		'hands', 
		'economy'
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.x_hands, card.ability.extra.mul, (#(G.hand or { cards = {} }).cards == 0 and not G.booster_pack) and 'INACTIVE' or 'X'..(1 + (G.GAME.round_resets.hands * 0.5 * card.ability.extra.mul)) } }
	end,
	calculate = function(self, card, context)
		if (context.setting_blind and card.area == G.jokers) and not context.blueprint then 
			card.ability.extra.lost = G.GAME.round_resets.hands * card.ability.extra.x_hands
			ease_hands_played(math.floor(G.GAME.round_resets.hands * -card.ability.extra.x_hands))
			G.GAME.may_money_multiplier = (G.GAME.may_money_multiplier or 1) + (card.ability.extra.lost * card.ability.extra.mul) 
			return {
				message = '+X'..(card.ability.extra.lost * card.ability.extra.mul)..' Money Gain', 
				colour = G.C.MONEY, 
				card = card
			}
		end
		if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then 
			G.GAME.may_money_multiplier = (G.GAME.may_money_multiplier or 1) - (card.ability.extra.lost * card.ability.extra.mul)
			return {
				message = 'Reset!', 
				colour = G.C.MONEY, 
				card = card
			}
		end
	end, 
}

SMODS.Joker {
	key = 'thatch',
	loc_txt = {
		name = 'Thatch',
		text = {
            {
			    "{C:money}$#1#{} / {C:attention}$#2#{}", 
				may.pager(),
				"When {C:money}money{} is {C:green}increased{}, this {C:attention}Joker's{} {C:money}money{}", 
				"counter {C:green}increases{} by a {C:mult}quarter{} of the {C:money}increase{}", 
				may.pager(),
                "When {C:money}money{} {C:attention}requirement{} is reached, adds", 
				"{C:attention}#3#{} {C:dark_edition}Negative{} regular {C:green}Voucher{}", 
				"and {C:attention}#4#{} {C:dark_edition}Negative{} {C:attention}Booster Packs{} to {C:attention}Consumable Slots{},", 
				"{C:mult}resets{} and {C:mult}increases{} {C:money}money{} {C:attention}requirement{} by {X:dark_edition,C:white}^1.15{}", 
				may.pager(),
				"{C:inactive}Max 100 triggers per money change{}",
				"{C:inactive}Will not activate if current money{}", 
				"{C:inactive}or money change is bigger than ee308{}", 
				may.pager(), 
                "{C:inactive,E:1,s:0.7}Ye call this grog? I can still feel me face.{}",
            },
		}
	},
	sub_text = {
		{
			text = {'Character: Brawlhalla'}, 
			colours = {G.C.GREEN}
		}, 
	},
	config = { extra = { money = 0, money_req = 20, voucher = 1, pack = 2, increase = 1.15 } },
	rarity = 4,
	atlas = 'joker2',
	pos = { x = 0, y = 3 },
    soul_pos = { x = 1, y = 3 }, 
    immutable = true, 
	blueprint_compat = false,
	demicoloncompat = false,
	cost = 20,
	attributes = {
		'generation', 
		'scaling'
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.money, card.ability.extra.money_req, card.ability.extra.voucher, card.ability.extra.pack, card.ability.extra.increase } }
	end,
	calculate = function(self, card, context)
		if (not context.blueprint) and (context.money_altered and to_big(context.amount) > to_big(0) and to_big(context.amount) < Big.create(self, 'ee308') and to_big(G.GAME.dollars) < Big.create(self, 'ee308')) then
			card.ability.extra.money = card.ability.extra.money + (context.amount * 0.25)
			local triggers = 0
			while to_big(card.ability.extra.money) > to_big(card.ability.extra.money_req) do
				card.ability.extra.money = card.ability.extra.money - card.ability.extra.money_req
				card.ability.extra.money_req = card.ability.extra.money_req ^ card.ability.extra.increase
				triggers = triggers + 1
				if triggers > 100 then
					break
				end
			end
			for i = 1, triggers do
				for v = 1, card.ability.extra.voucher do
				    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
					    local card2 = create_card('Voucher', G.consumeables, nil, nil, nil, nil, may.get_next_voucher_key(), 'may_thatch')
					    card2:set_edition({negative = true}, false, false)
						card2:add_to_deck() 
					    G.consumeables:emplace(card2)
						card:juice_up(0.3, 0.5)
						play_sound('timpani')
					return true end}))
				end
				for p = 1, card.ability.extra.pack do
				    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
					    local card2 = create_card('Booster', G.consumeables, nil, nil, nil, nil, nil, 'may_thatch')
					    card2:set_edition({negative = true}, false, false)
					    G.consumeables:emplace(card2)
					    card2:add_to_deck()
						card:juice_up(0.3, 0.5)
						play_sound('timpani')
					return true end}))
				end
			end
			return {
				message = triggers == 0 and localize('k_upgrade_ex') or "Activated! (x"..triggers..")",
				message_card = card,
			}
		end
	end, 
}

SMODS.Joker {
	key = 'astro',
	loc_txt = {
		name = 'Astro',
		text = {
			{
				"If played hand contains {C:mult}only{} {C:spades}Spades{},",
				"{C:attention}retrigger{} all scoring {C:attention}cards{}",
				"{C:attention}#1#{} times", 
				may.pager(45),
				"{C:inactive,E:1,s:0.7}Meow!{}"
			},
		}
	},
	sub_text = {
		{
			text = {'Art: kirko'}, 
			colours = {G.C.PURPLE}
		}, 
	},
	rarity = 4,
	atlas = 'joker2',
	blueprint_compat = true,
	demicoloncompat = true,
	config = { extra = { repetitions = 3 } }, 
	pos = { x = 1, y = 0 },
	soul_pos = { x = 2, y = 0 },
	cost = 20,
	attributes = {
		'spades', 
		'retrigger', 
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.repetitions } }
	end,
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.repetition and not context.repetition_only then
			local can_retrigger = true
			for k, v in pairs(G.play.cards) do
				if not v:is_suit('Spades') then
					can_retrigger = false
					break
				end
			end
			if can_retrigger then
				return {
					repetitions = card.ability.extra.repetitions, 
					card = card
				}
			end
		end
	end, 
}

SMODS.Joker {
	key = 'corey',
	loc_txt = {
		name = 'Corey',
		text = {
			{
			    "{C:dark_edition}Shadow Cards{} {C:green}trigger{} while {C:attention}held in hand{} or {C:attention}in deck{}", 
				may.pager(65), 
				"Before scoring, earn {C:money}money{}",
				"based {C:dark_edition}logarithmically{} on the {C:mult}+Mult{} of all",
				"scoring {C:attention}cards{}",
				"{C:inactive}Max +$1000, gives +$(log1.3(+Mult ^ 0.8 + 1) ^ 0.9 X 1.2){}",
				may.pager(65), 
				"{C:inactive,E:1,s:0.7}Embrace the void and it'll embrace what's left of you.{}"
			},
		}
	},
	sub_text = {
		{
			text = {'Art: Violet'}, 
			colours = {G.C.PURPLE}
		}, 
	},  
	rarity = 4,
	atlas = 'joker2',
	blueprint_compat = false,
	demicoloncompat = false,
	pos = { x = 2, y = 5 },
	soul_pos = { x = 3, y = 5 },
	cost = 20,
	attributes = {
		'passive', 
		'economy'
	}, 
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS['m_may_shadow']
	end,
	calculate = function(self, card, context)
		if context.before then 
			local amount = 0
			for k, v in pairs(context.scoring_hand) do
				amount = amount + (v.ability.perma_mult or 0)
			end
			if amount > 0 then
				return {
					p_dollars = math.min((math.log((amount ^ 0.8) - 1, 1.3) ^ 0.9) * 1.2, 1000),
					card = card,
				}
			end
		end
	end, 
}

--[[SMODS.Joker {
	key = 'astrabi',
	loc_txt = {
		name = 'Astrabi',
		text = {
            {
			    "At the end of round, {C:mult}debuffs{} a random {C:green}undebuffed{}",
				"{C:attention}Joker{} to the {C:attention}left{} of this {C:attention}Joker{} and {C:green}undebuffs{} a", 
				"random {C:mult}debuffed{} {C:attention}Joker{} to the {C:attention}right{} of this {C:attention}Joker{}", 
				may.pager(),
				"Before scoring, create {C:attention}#1#{} random {C:spectral,E:1}Spectral Planet{}", 
				"per {C:attention}#2#{} {C:mult}debuffed{} {C:attention}Joker{} you have", 
				"{C:inactive}Currently{} {C:spectral}#3#{} {C:inactive}Jokers{}", 
				"{C:inactive}Does not require room{}", 
				may.pager(),
                "{C:inactive,E:may_alex343xd_name,s:0.7}A n d  s o  w e  m e e t .{}",
            },
		}
	},
	sub_text = {
		{
			text = {'Character: FNF Astral Calamity'}, 
			colours = {G.C.GREEN}
		}, 
	},
	config = { extra = { planets = 1, debuffed = 1 } },
	rarity = 4,
	atlas = 'joker2',
	pos = { x = 9, y = 7 },
    soul_pos = { x = 10, y = 7 },
	blueprint_compat = false,
	demicoloncompat = true,
	cost = 20,
	worlds_collide1 = true,
	discovered = true, 
	attributes = {
		'generation', 
		'debuff'
	}, 
	loc_vars = function(self, info_queue, card)
		local num = 0
		if G.GAME.blind then 
			for k, v in pairs(G.jokers.cards) do 
				if v.debuff then 
					num = num + card.ability.extra.planets
				end 
			end
		end
		return { vars = { card.ability.extra.debuffed, card.ability.extra.planets, num } }
	end,
	calculate = function(self, card, context)
		if context.end_of_round and context.game_over == false and context.main_eval then 
			local to_debuff, to_undebuff = {}, {}
			local left = true
			for i = 1, #G.jokers.cards do
				if G.jokers.cards[i] == card then 
					left = false 
				else 
					if left then 
						if not G.jokers.cards[i].debuff then 
							table.insert(to_debuff, G.jokers.cards[i])
						end 
					else 
						if G.jokers.cards[i].debuff then 
							table.insert(to_undebuff, G.jokers.cards[i])
						end 
					end
				end
			end
			if #to_debuff ~= 0 then 
				local debuff = pseudorandom_element(to_debuff, pseudoseed('may_astrabi'))
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
					debuff:set_debuff(true)
					play_sound('may_forcetrigger')
					debuff:juice_up(0.3, 0.5)
					card:juice_up(0.3, 0.5)
					card_eval_status_text(card, 'extra', nil, nil, nil, { message = {'D e b u f f e d'}, colour = G.C.MULT, delay = 0.45})
				return true end})) 
			end
			if #to_undebuff ~= 0 then 
				local undebuff = pseudorandom_element(to_undebuff, pseudoseed('may_astrabi'))
				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
					undebuff:set_debuff(false)
					play_sound('may_demitrigger')
					undebuff:juice_up(0.3, 0.5)
					card:juice_up(0.3, 0.5)
					card_eval_status_text(card, 'extra', nil, nil, nil, { message = {'U n d e b u f f e d'}, colour = G.C.GREEN, delay = 0.45})
				return true end})) 
			end
		end
		if context.before then 
			local num = 0
			for k, v in pairs(G.jokers.cards) do 
				if v.debuff then 
					num = num + card.ability.extra.planets
				end
			end
			if num ~= 0 then 
				for i = 1, num do
					G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
						local card2 = SMODS.add_card({ pool = 'spectral_planet' })
						play_sound('may_timpani')
						card2:juice_up(0.3, 0.5)
						card:juice_up(0.3, 0.5)
					return true end})) 
				end 
			end
		end
	end, 
}]] 

SMODS.Joker {
	key = 'santa',
	loc_txt = {
		name = "Santa",
		text = {
			{
				"Creates a {C:mult,E:1}Present{} {C:attention}before scoring{}", 
				"if played {C:purple}Poker Hand{} contains a {C:attention}Pair{}",
				may.pager(50),
				"{C:inactive}Requires room{}",
				may.pager(50),
				"{C:inactive,s:0.7,E:1}Ho-ho-ho!{}",
			}
		}
	},
	sub_text = {
		{
			text = {'Music: Rolling Sky'}, 
			colours = {G.C.CHIPS}
		}, 
	},  
	rarity = 4,
	atlas = 'joker1',
	blueprint_compat = true,
	demicoloncompat = true,
	immutable = true,
	pos = { x = 1, y = 6 },
	soul_pos = { x = 5, y = 3 },
	cost = 20,
	christmas_2025 = true,
	attributes = {
		'generation', 
		'hand_type'
	}, 
	add_to_deck = function(self, card, from_debuff)
		if not from_debuff then
			play_sound("may_st_bells")
		end
	end,
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.c_may_present
	end,
	calculate = function(self, card, context)
		if context.before and next(context.poker_hands['Pair']) then
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				if G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit then 
				    play_sound('timpani')
					play_sound('may_positive')
				    play_sound('may_st_hohoho')
				    SMODS.add_card({ key = 'c_may_present' })
					card:juice_up(0.3, 0.5)
				end
			return true end}))	
		end
		if context.forcetrigger then
			G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
				play_sound('timpani')
				SMODS.add_card({ key = 'c_may_present' })
			return true end}))
		end
	end
}

SMODS.Joker {
	key = 'alex343xd',
	loc_txt = {
		name = 'alex343xd',
		text = {
            {
			    "{C:may_instability,s:2,E:may_alex343xd_name}??????{}",
                "{C:may_instability,X:black}#1#/150{}", 
				may.pager(35),
                "{C:inactive,E:1,s:0.7}h{}",
            }, 
		}
	},
	sub_text = {
		{
			text = {'Art: kirko'}, 
			colours = {G.C.PURPLE}
		}, 
	},  
	config = { extra = { Xmult = 1.5 } },
	rarity = 4,
	atlas = 'joker2',
	pos = { x = 1, y = 2 },
    soul_pos = { x = 2, y = 2 }, 
    immutable = true, 
    endless = true, 
	cost = 1,
	attributes = {
		'xmult', 
		'joker'
	}, 
	loc_vars = function(self, info_queue, card)
		return { vars = { G.GAME.may_instability or 0 } }
	end,
	calculate = function(self, card, context)
		if context.selling_card and context.card.ability.set == "Joker" and not context.blueprint then 
            may.hand_mod_multchips_all('mult', 0, card.ability.extra.Xmult, false, card) 
        end
		if context.end_of_round and context.game_over == false and context.main_eval then
			if (G.GAME.may_instability or 0) >= 150 then
                G.E_MANAGER:add_event(Event({delay = 0.1, func = function() 
                    play_sound('may_big_score1')
                    play_sound('may_transcendent_joker', 0.5)
                    G.ROOM.jiggle = G.ROOM.jiggle + 5
                    card:juice_up(2, 2)
                    card:set_ability(G.P_CENTERS['j_may_alex343xd_ascended'])
                    card:set_cost() 
                return true end}))
			end 
		end
	end, 
    in_pool = function(self, args)
        return G.GAME.may_endless_mode, { allow_duplicates = false }
    end
}