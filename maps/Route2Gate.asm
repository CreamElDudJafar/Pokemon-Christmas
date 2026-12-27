Route2Gate_MapScripts:
	def_scene_scripts

	def_callbacks

Route2GateScientistScript:
	jumptextfaceplayer Route2GateScientistText

Route2GateScientistText:
	text "Are you <PLAYER>?"

	para "I work as PROF."
	line "OAK's AIDE."

	para "I had no idea that"
	line "you were out here."

	para "PROF.OAK's LAB is"
	line "nearby in PALLET"
	cont "TOWN."
	done

Route2Gate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 18, 6, ROUTE_2, 3
	warp_event 19, 6, ROUTE_2, 4
	warp_event 18, 13, ROUTE_2, 2
	warp_event 19, 13, ROUTE_2, 2
	warp_event 4, 0, ROUTE_2, 6
	warp_event 4, 7, VIRIDIAN_FOREST, 1
	warp_event 5, 7, VIRIDIAN_FOREST, 1
	warp_event 4, 14, VIRIDIAN_FOREST, 2
	warp_event 4, 21, ROUTE_2, 8
	warp_event 5, 21, ROUTE_2, 8

	def_coord_events

	def_bg_events

	def_object_events
	object_event 20, 10, SPRITE_SCIENTIST, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route2GateScientistScript, -1
	object_event 8, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route2GateForestWarningScript, -1
	object_event 2, 5, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 0, -1, -1, PAL_OW_BLUE, OBJECTTYPE_SCRIPT, 0, Route2GateSuspiciousMenScript, -1
	object_event 2, 18, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route2GateShowPikabluScript, -1

Route2GateForestWarningText:
	text "VIRIDIAN FOREST"
	line "can be dangerous."

	para "Make sure you"
	line "don't get lost!"
	done

Route2GateSuspiciousMenText:
	text "I saw two guys"
	line "dressed all in"

	para "black going into"
	line "the forest."

	para "Don't tell me TEAM"
	line "ROCKET is back!"
	done

Route2GateRocketQuestionText:
	text "Were they really"
	line "part of TEAM"
	cont "ROCKET?"

	para "That's not cool!"
	done

Route2GateShowPikabluText:
	text "Ever since I was a"
	line "kid, I've wanted"
	cont "to see a PIKABLU."

	para "Someone told me"
	line "that PIKABLU is"

	para "really a #MON"
	line "from JOHTO."

	para "Could you show me"
	line "a PIKABLU, kid?"
	done

Route2GateDeclinedText:
	text "No? That's too"
	line "bad."
	done

Route2GateWrongPokemonText:
	text "Sorry, but that"
	line "doesn't really"
	cont "look like PIKABLU."
	done

Route2GateSawPikabluText:
	text "What do you know!"
	line "PIKABLU is real"
	cont "after all!"

	para "Thanks for showing"
	line "me one after all"
	cont "these years!"

	para "As a way of saying"
	line "thanks, let me"

	para "give you this item"
	line "I got while I was"
	cont "in JOHTO."
	done

Route2GateThanksForShowingText:
	text "Thanks again for"
	line "showing me that"
	cont "PIKABLU, kid!"

	para "Wouldn't it be"
	line "cool if the other"

	para "#GODS turned"
	line "out to be real,"
	cont "too?"
	done

Route2GateForestWarningScript:
	jumptextfaceplayer Route2GateForestWarningText

Route2GateSuspiciousMenScript:
	faceplayer
	opentext
	checkevent EVENT_GIOVANNI_IN_CINNABAR
	iftrue Route2GateRocketQuestionScript
	writetext Route2GateSuspiciousMenText
	waitbutton
	closetext
	end

Route2GateRocketQuestionScript:
	writetext Route2GateRocketQuestionText
	waitbutton
	closetext
	end

Route2GateShowPikabluScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SILVER_WING
	iftrue Route2GateAlreadyShowedPikabluScript
	writetext Route2GateShowPikabluText
	yesorno
	iffalse Route2GateDeclineScript
	special BillsGrandfather
	iffalse Route2GateDeclineScript
	ifnotequal MARILL, Route2GateWrongPokemonScript
	writetext Route2GateSawPikabluText
	promptbutton
	verbosegiveitem RAINBOW_WING, 1
	waitbutton
	closetext
	setevent EVENT_GOT_SILVER_WING
	end

	end
	end

Route2GateAlreadyShowedPikabluScript:
	writetext Route2GateThanksForShowingText
	waitbutton
	closetext
	end

Route2GateDeclineScript:
	writetext Route2GateDeclinedText
	waitbutton
	closetext
	end

Route2GateWrongPokemonScript:
	writetext Route2GateWrongPokemonText
	waitbutton
	closetext
	end
