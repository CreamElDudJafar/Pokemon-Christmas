	object_const_def
	const GOLDENRODCITY_COOLTRAINER_F
	const GOLDENRODCITY_YOUNGSTER1
	const GOLDENRODCITY_POKEFAN_M
	const GOLDENRODCITY_COOLTRAINER_F2
	const GOLDENRODCITY_YOUNGSTER2
	const GOLDENRODCITY_LASS
	const GOLDENRODCITY_GRAMPS
	const GOLDENRODCITY_YOUNGSTER
	const GOLDENRODCITY_YOUNGSTER3
	const GOLDENRODCITY_LASS2

GoldenrodCity_MapScripts:
	def_scene_scripts
	scene_const SCENE_GOLDENRODCITY_APOLOGY
	scene_const SCENE_GOLDENRODCITY_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, GoldenrodCityFlypointCallback

GoldenrodCityFlypointCallback:
	setflag ENGINE_FLYPOINT_GOLDENROD
	setflag ENGINE_REACHED_GOLDENROD
	endcallback

GoldenrodCityPokefanMScript:
	jumptextfaceplayer GoldenrodCityPokefanMText

GoldenrodCityYoungster1Script:
	jumptextfaceplayer GoldenrodCityYoungster1Text

GoldenrodCityCooltrainerF1Script:
	jumptextfaceplayer GoldenrodCityCooltrainerF1Text

	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue GoldenrodCityCooltrainerF1Script_ClearedRadioTower
	writetext GoldenrodCityCooltrainerF1Text
	waitbutton
	closetext
	end

GoldenrodCityCooltrainerF1Script_ClearedRadioTower:
	writetext GoldenrodCityCooltrainerF1Text_ClearedRadioTower
	waitbutton
	closetext
	end

GoldenrodCityCooltrainerF2Script:
	faceplayer
	opentext
	writetext GoldenrodCityCooltrainerF2Text
	waitbutton
	closetext
	end

	writetext GoldenrodCityCooltrainerF2Text
	waitbutton
	closetext
	end
	writetext GoldenrodCityCooltrainerF2Text_GotRadioCard
	waitbutton
	closetext
	end

GoldenrodCityYoungster2Script:
	jumptextfaceplayer GoldenrodCityYoungster2Text

GoldenrodCityLassScript:
	jumptextfaceplayer GoldenrodCityLassText

GoldenrodCityGrampsScript:
	jumptextfaceplayer GoldenrodCityGrampsText

GoldenrodCityRocketScoutScript:
	jumptextfaceplayer GoldenrodCityRocketScoutText

	writetext GoldenrodCityRocketScoutText
	promptbutton
	faceplayer
	writetext GoldenrodCityRocketScoutText2
	waitbutton
	closetext
	turnobject GOLDENRODCITY_YOUNGSTER, UP
	end
	jumptextfaceplayer GoldenrodCityRocket1Text
	jumptextfaceplayer GoldenrodCityRocket2Text
	jumptextfaceplayer GoldenrodCityRocket3Text
	jumptextfaceplayer GoldenrodCityRocket4Text

GoldenrodCityRocket5Script:
	jumptext GoldenrodCityRocket5Text

	jumptextfaceplayer GoldenrodCityRocket6Text

GoldenrodCityStationSign:
	jumptext GoldenrodCityStationSignText

GoldenrodCityRadioTowerSign:
	jumptext GoldenrodCityRadioTowerSignText

GoldenrodDeptStoreSign:
	jumptext GoldenrodDeptStoreSignText

GoldenrodGymSign:
	jumptext GoldenrodGymSignText

GoldenrodCitySign:
	jumptext GoldenrodCitySignText

GoldenrodCityBikeShopSign:
	jumptext GoldenrodCityBikeShopSignText

GoldenrodCityGameCornerSign:
	jumptext GoldenrodCityGameCornerSignText

GoldenrodCityNameRaterSign:
	jumptext GoldenrodCityNameRaterSignText

GoldenrodCityUndergroundSignNorth:
	jumptext GoldenrodCityUndergroundSignNorthText

GoldenrodCityUndergroundSignSouth:
	jumptext GoldenrodCityUndergroundSignSouthText

GoldenrodCityPokecenterSign:
	jumpstd PokecenterSignScript

GoldenrodCityPokefanMText:
	text "I hate that the"
	line "RADIO TOWER won't"

	para "allow visitors"
	line "upstairs now. "
	done

GoldenrodCityYoungster1Text:
	text "I need to stop"
	line "wasting all of my"

	para "money at the GAME"
	line "CORNER. "
	done

GoldenrodCityCooltrainerF1Text:
	text "The MAGNET TRAIN"
	line "is great!"

	para "I swear I left"
	line "SAFFRON only a"
	cont "minute ago. "
	done

GoldenrodCityCooltrainerF1Text_ClearedRadioTower:
	text "BATTLE TOWER was"
	line "taken over?"

	para "TEAM ROCKET did "
	line "that here once, "
	cont "too! "
	done

GoldenrodCityCooltrainerF2Text:
	text "Have you heard of"
	line "WONDER TRADE?"

	para "It's a new thing"
	line "at the GLOBAL"
	cont "TERMINAL."

	para "You send off one"
	line "of your #MON"

	para "and get a totally"
	line "random one back."

	para "You should try it"
	line "out!"
	done

GoldenrodCityCooltrainerF2Text_GotRadioCard:
	text "Isn't WONDER TRADE"
	line "so much fun?  "
	done

GoldenrodCityYoungster2Text:
	text "Were we hit by"
	line "Y2K or something? "

	para "I swear it's been"
	line "2000 for like 14"
	cont "years… "
	done

GoldenrodCityLassText:
	text "The guy in that"
	line "house will teach"

	para "your #MON how"
	line "to use a skill!"

	para "Handy, eh? "
	done

GoldenrodCityGrampsText:
	text "Having two GYMs "
	line "here reminds me of"

	para "my hometown in "
	line "KANTO.  "
	done

GoldenrodCityRocketScoutText:
	text "Woah, WHITNEY is "
	line "so fine… "
	done

GoldenrodCityRocketScoutText2:
	text "Huh?"

	para "What I'm doing is"
	line "my business!"
	done

GoldenrodCityRocket1Text:
	text "Stay out of the"
	line "way! Beat it!"
	done

GoldenrodCityRocket2Text:
	text "Take over the"
	line "RADIO TOWER…"

	para "What? It's none of"
	line "your business!"
	done

GoldenrodCityRocket3Text:
	text "#MON? They're"
	line "nothing more than"

	para "tools for making"
	line "money!"
	done

GoldenrodCityRocket4Text:
	text "Our dream will"
	line "soon come true…"

	para "It was such a long"
	line "struggle…"
	done

GoldenrodCityRocket5Text:
	text "WATER DOJO"

	para "Not official yet."
	done

GoldenrodCityGetLostText:
	text "e!"
	cont "Get lost!"
	done

GoldenrodCityRocket6Text:
	text "Come taste the"
	line "true terror of"
	cont "TEAM ROCKET!"
	done

GoldenrodCityStationSignText:
	text "GOLDENROD CITY"
	line "STATION"
	done

GoldenrodCityRadioTowerSignText:
	text "GOLDENROD CITY"
	line "RADIO TOWER"
	done

GoldenrodDeptStoreSignText:
	text "Full Selection of"
	line "#MON Goods!"

	para "GOLDENROD CITY"
	line "DEPT.STORE"
	done

GoldenrodGymSignText:
	text "GOLDENROD CITY"
	line "#MON GYM"
	cont "LEADER: WHITNEY"

	para "The Incredibly"
	line "Pretty Girl!"
	done

GoldenrodCitySignText:
	text "GOLDENROD CITY"

	para "The Festive City"
	line "of Opulent Charm"
	done

GoldenrodCityBikeShopSignText:
	text "The World is a"
	line "Cycle Path!"
	cont "BIKE SHOP"
	done

GoldenrodCityGameCornerSignText:
	text "Your Playground!"

	para "GOLDENROD CITY"
	line "GAME CORNER"
	done

GoldenrodCityNameRaterSignText:
	text "MOVE TUTOR "
	done

GoldenrodCityUndergroundSignNorthText:
	text "UNDERGROUND"
	line "ENTRANCE"
	done

GoldenrodCityUndergroundSignSouthText:
	text "UNDERGROUND"
	line "ENTRANCE"
	done

GoldenrodRivalSurprisedText:
	text "Hm? Who's there?"
	done

GoldenrodRivalBeforeText:
	text "Oh! <PLAYER>!"
	line "How's it going?"

	para "I was just about"
	line "to head inside"

	para "when you startled"
	line "me!"

	para "But it's been a"
	line "while since we had"
	cont "a battle."

	para "Let me show you"
	line "how much stronger"
	cont "I am now!"
	done

GoldenrodRivalBeatenText:
	text "Guess I wasn't"
	line "strong enough…"
	done

GoldenrodRivalWonText:
	text "Check it out, I"
	line "won!"
	done

GoldenrodRivalAfterText:
	text "I always love our"
	line "friendly battles."

	para "I'm glad we keep"
	line "running into each"
	cont "other!"

	para "But now I must be"
	line "going. See you,"
	cont "<PLAYER>!"
	done

GoldenrodCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 24, 8, GOLDENROD_GYM, 1
	warp_event 29, 29, GOLDENROD_BIKE_SHOP, 1
	warp_event 32, 22, GOLDENROD_WATER_DOJO, 1
	warp_event 3, 26, BILLS_FAMILYS_HOUSE, 1
	warp_event 11, 13, GOLDENROD_MAGNET_TRAIN_STATION, 2
	warp_event 31, 4, GOLDENROD_FLOWER_SHOP, 1
	warp_event 14, 27, GOLDENROD_POKECENTER_1F, 1
	warp_event 25, 15, GOLDENROD_PP_SPEECH_HOUSE, 1
	warp_event 15,  7, GOLDENROD_NAME_RATER, 1
	warp_event 23, 27, GOLDENROD_DEPT_STORE_1F, 1
	warp_event 14, 21, GOLDENROD_GAME_CORNER, 1
	warp_event  5, 15, RADIO_TOWER_1F, 1
	warp_event 19,  1, ROUTE_35_GOLDENROD_GATE, 3
	warp_event 11, 6, GOLDENROD_UNDERGROUND_SWITCH_ROOM_ENTRANCES, 8
	warp_event 11, 30, GOLDENROD_UNDERGROUND_SWITCH_ROOM_ENTRANCES, 5

	def_coord_events
	coord_event 24, 9, SCENE_GOLDENRODCITY_APOLOGY, GoldenrodCityApologyScript

	def_bg_events
	bg_event 12, 14, BGEVENT_READ, GoldenrodCityStationSign
	bg_event 7, 17, BGEVENT_READ, GoldenrodCityRadioTowerSign
	bg_event 25, 27, BGEVENT_READ, GoldenrodDeptStoreSign
	bg_event 22, 8, BGEVENT_READ, GoldenrodGymSign
	bg_event 22, 18, BGEVENT_READ, GoldenrodCitySign
	bg_event 30, 30, BGEVENT_READ, GoldenrodCityBikeShopSign
	bg_event 16, 22, BGEVENT_READ, GoldenrodCityGameCornerSign
	bg_event 16, 6, BGEVENT_READ, GoldenrodCityNameRaterSign
	bg_event 10, 8, BGEVENT_READ, GoldenrodCityUndergroundSignNorth
	bg_event 14, 30, BGEVENT_READ, GoldenrodCityUndergroundSignSouth
	bg_event 16, 27, BGEVENT_READ, GoldenrodCityPokecenterSign
	bg_event 30, 22, BGEVENT_READ, GoldenrodCityRocket5Script

	def_object_events
	object_event 4, 18, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodCityPokefanMScript, -1
	object_event 12, 23, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodCityYoungster1Script, -1
	object_event 13, 15, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodCityCooltrainerF1Script, -1
	object_event 20, 26, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WANDER, 1, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodCityCooltrainerF2Script, -1
	object_event 27, 28, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodCityYoungster2Script, -1
	object_event 17, 10, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodCityLassScript, -1
	object_event 26, 19, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodCityGrampsScript, -1
	object_event 26, 8, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodCityRocketScoutScript, -1
	object_event 24, 8, SPRITE_YOUNGSTER, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event 32, 23, SPRITE_LASS, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodCityRestrictedAreaScript, EVENT_LEARNED_HAIL_GIOVANNI

GoldenrodCityApologyScript:
	showemote EMOTE_SHOCK, PLAYER, 10
	applymovement PLAYER, GoldenrodCityPlayerStepsBackMovement
	special WaitSFX
	playsound SFX_EXIT_BUILDING
	appear GOLDENRODCITY_YOUNGSTER3
	applymovement GOLDENRODCITY_YOUNGSTER3, GoldenrodCityYoungsterStepsOutMovement
	opentext
	writetext GoldenrodCityApologyText
	waitbutton
	closetext
	applymovement GOLDENRODCITY_YOUNGSTER3, GoldenrodCityYoungsterLeavesMovement
	disappear GOLDENRODCITY_YOUNGSTER3
	disappear GOLDENRODCITY_LASS2
	setscene SCENE_GOLDENRODCITY_NOOP
	end

GoldenrodCityPlayerStepsBackMovement:
	step DOWN
	turn_head UP
	step_end

GoldenrodCityYoungsterStepsOutMovement:
	step DOWN
	step_end

GoldenrodCityYoungsterLeavesMovement:
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

GoldenrodCityApologyText:
	text "Oh my bad! Didn't"
	line "mean to run into"
	cont "you like that."

	para "I'm just all"
	line "frustrated because"

	para "WHITNEY refuses to"
	line "endorse our new"

	para "#MON GYM as"
	line "being official."

	para "Oh, I forgot to"
	line "introduce myself."

	para "My name is KAI,"
	line "I'm the leader of"
	cont "the WATER DOJO."

	para "You should stop by"
	line "and challenge us."

	para "We're on the EAST"
	line "side of town, near"
	cont "the DEPT. STORE."

	para "Maybe I'll see you"
	line "around?"
	done

GoldenrodCityRestrictedAreaScript:
	jumptextfaceplayer GoldenrodCityRestrictedAreaText

GoldenrodCityRestrictedAreaText:
	text "Sorry, I'm not"
	line "supposed to let"

	para "anyone in until"
	line "KAI gets back."
	done
