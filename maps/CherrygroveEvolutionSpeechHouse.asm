CherrygroveEvolutionSpeechHouse_MapScripts:
	def_scene_scripts

	def_callbacks

CherrygroveEvolutionSpeechHouseLassScript:
	jumptextfaceplayer CherrygroveEvolutionSpeechHouseLassText

CherrygroveEvolutionSpeechHouseYoungsterText:
	text "JACK is away right"
	line "now, but I'll tell"
	cont "him you visited!  "
	done

CherrygroveEvolutionSpeechHouseLassText:
	text "I'm playing the"
	line "#MON TCG for"
	cont "Gameboy!"

	para "It's so fun!"
	done

CherrygroveEvolutionSpeechHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 2, 19, CHERRYGROVE_CITY, 5
	warp_event 3, 19, CHERRYGROVE_CITY, 5
	warp_event 9, 12, CHERRYGROVE_EVOLUTION_SPEECH_HOUSE, 4
	warp_event 7, 0, CHERRYGROVE_EVOLUTION_SPEECH_HOUSE, 3

	def_coord_events

	def_bg_events
	bg_event 2, 13, BGEVENT_READ, CherrygroveEvolutionSpeechHouseFridgeScript
	bg_event 0, 1, BGEVENT_READ, CherrygroveEvolutionSpeechHouseJacksBelongingsScript

	def_object_events
	object_event 4, 15, SPRITE_REDS_MOM, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CherrygroveEvolutionSpeechHouseYoungsterScript, -1
	object_event 7, 16, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CherrygroveEvolutionSpeechHouseLassScript, -1
	object_event 15, 25, SPRITE_SNES, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CherrygroveEvolutionSpeechHouseGameCubeScript, -1

CherrygroveEvolutionSpeechHouseGameCubeScript:
	jumptext CherrygroveEvolutionSpeechHouseGameCubeText

CherrygroveEvolutionSpeechHouseGameCubeText:
	text "A GAMECUBE."
	done

CherrygroveEvolutionSpeechHouseFridgeScript:
	jumptext CherrygroveEvolutionSpeechHouseFridgeText

CherrygroveEvolutionSpeechHouseFridgeText:
	text "Let's see what's"
	line "in the fridge…"

	para "FRESH WATER and"
	line "tasty LEMONADE!"
	done

CherrygroveEvolutionSpeechHouseJacksBelongingsScript:
	jumptext CherrygroveEvolutionSpeechHouseJacksBelongingsText

CherrygroveEvolutionSpeechHouseJacksBelongingsText:
	text "JACK must have"
	line "left his computer"
	cont "turned on."

	para "It looks like his"
	line "wallpaper is Saeko"
	cont "from H.O.T.D. "
	done

CherrygroveEvolutionSpeechHouseYoungsterScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_SWIMMERM_JEROME
	iftrue CherrygroveEvolutionSpeechHouseTakeCareOfPokemonScript
	checkevent EVENT_BEAT_COOLTRAINERM_JAKE
	iftrue CherrygroveEvolutionSpeechHouseHeardAboutBattleScript
	writetext CherrygroveEvolutionSpeechHouseYoungsterText
	waitbutton
	closetext
	end

CherrygroveEvolutionSpeechHouseTakeCareOfPokemonScript:
	writetext CherrygroveEvolutionSpeechHouseTakeCareOfPokemonText
	waitbutton
	closetext
	end

CherrygroveEvolutionSpeechHouseHeardAboutBattleScript:
	checkevent EVENT_BEAT_FLANNERY1
	iftrue CherrygroveEvolutionSpeechHouseOfferBattleScript
	checkevent EVENT_BEAT_FLANNERY2
	iftrue CherrygroveEvolutionSpeechHouseRematchOfferScript
	writetext CherrygroveEvolutionSpeechHouseHeardAboutBattleText
	waitbutton
	closetext
	end

CherrygroveEvolutionSpeechHouseOfferBattleScript:
	writetext CherrygroveEvolutionSpeechHouseWelcomeBackText
	yesorno
	iffalse CherrygroveEvolutionSpeechHouseDeclineBattleScript
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, CherrygroveEvolutionSpeechHouseNoRoomScript
	giveegg KABUTO, 5
	writetext CherrygroveEvolutionSpeechHouseTakeCareOfPokemonText
	waitbutton
	closetext
	setevent EVENT_BEAT_SWIMMERM_JEROME
	end

CherrygroveEvolutionSpeechHouseRematchOfferScript:
	writetext CherrygroveEvolutionSpeechHouseWelcomeBackText
	yesorno
	iffalse CherrygroveEvolutionSpeechHouseDeclineBattleScript
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, CherrygroveEvolutionSpeechHouseNoRoomScript
	giveegg OMANYTE, 5
	writetext CherrygroveEvolutionSpeechHouseTakeCareOfPokemonText
	waitbutton
	closetext
	setevent EVENT_BEAT_SWIMMERM_JEROME
	end

CherrygroveEvolutionSpeechHouseDeclineBattleScript:
	writetext CherrygroveEvolutionSpeechHouseMaybeLaterText
	waitbutton
	closetext
	end

CherrygroveEvolutionSpeechHouseNoRoomScript:
	writetext CherrygroveEvolutionSpeechHouseNoRoomText
	waitbutton
	closetext
	end

CherrygroveEvolutionSpeechHouseTakeCareOfPokemonText:
	text "Take care of that"
	line "#MON once it"
	cont "hatches!"
	done

CherrygroveEvolutionSpeechHouseHeardAboutBattleText:
	text "I hear you had a"
	line "battle with JACK!"

	para "Hope he's doing"
	line "well."
	done

CherrygroveEvolutionSpeechHouseWelcomeBackText:
	text "Hey! I was hoping"
	line "you would stop by."

	para "JACK called to say"
	line "he wanted you to"
	cont "have this EGG."

	para "Do you want it?"
	done

CherrygroveEvolutionSpeechHouseMaybeLaterText:
	text "Oh, okay."

	para "Well, come back by"
	line "if you change your"
	cont "mind!"
	done

CherrygroveEvolutionSpeechHouseNoRoomText:
	text "I'm sorry, you"
	line "don't seem to have"
	cont "room for this."
	done
