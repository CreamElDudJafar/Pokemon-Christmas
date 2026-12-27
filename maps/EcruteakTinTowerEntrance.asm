	object_const_def
	const ECRUTEAKTINTOWERENTRANCE_SABRINA
	const ECRUTEAKTINTOWERENTRANCE_SAGE2
	const ECRUTEAKTINTOWERENTRANCE_GRAMPS
	const ECRUTEAKTINTOWERENTRANCE_GROWLITHE

EcruteakTinTowerEntrance_MapScripts:
	def_scene_scripts
	scene_script EcruteakTinTowerEntranceNoop1Scene, SCENE_ECRUTEAKTINTOWERENTRANCE_SAGE_BLOCKS
	scene_script EcruteakTinTowerEntranceNoop2Scene, SCENE_ECRUTEAKTINTOWERENTRANCE_NOOP

	def_callbacks

EcruteakTinTowerEntranceNoop1Scene:
	end

EcruteakTinTowerEntranceNoop2Scene:
	end

	checkevent EVENT_ECRUTEAK_TIN_TOWER_ENTRANCE_SAGE_RIGHT
	iftrue EcruteakTinTowerEntranceAlreadyBlocked
	applymovement ECRUTEAKTINTOWERENTRANCE_SAGE2, EcruteakTinTowerEntranceSageBlocksLeftMovement
	moveobject ECRUTEAKTINTOWERENTRANCE_SABRINA, 4, 6
	appear ECRUTEAKTINTOWERENTRANCE_SABRINA
	pause 5
	disappear ECRUTEAKTINTOWERENTRANCE_SAGE2
	end
	checkevent EVENT_ECRUTEAK_TIN_TOWER_ENTRANCE_SAGE_LEFT
	iftrue EcruteakTinTowerEntranceAlreadyBlocked
	applymovement ECRUTEAKTINTOWERENTRANCE_SABRINA, EcruteakTinTowerEntranceSageBlocksRightMovement
	moveobject ECRUTEAKTINTOWERENTRANCE_SAGE2, 5, 6
	appear ECRUTEAKTINTOWERENTRANCE_SAGE2
	pause 5
	disappear ECRUTEAKTINTOWERENTRANCE_SABRINA
	end

EcruteakTinTowerEntranceAlreadyBlocked:
	end
	faceplayer
	opentext
	checkflag ENGINE_FOGBADGE
	iftrue EcruteakTinTowerEntranceSageScript_BlockPassage_GotFogBadge
	writetext EcruteakTinTowerEntranceSageText
	waitbutton
	closetext
	end

EcruteakTinTowerEntranceSageScript_BlockPassage_GotFogBadge:
	writetext EcruteakTinTowerEntranceSageText_GotFogBadge
	waitbutton
	closetext
	end
	faceplayer
	opentext
	checkevent EVENT_GOT_RAINBOW_WING
	iftrue EcruteakTinTowerEntranceWanderingSageScript_GotRainbowWing
	writetext EcruteakTinTowerEntranceWanderingSageText
	waitbutton
	closetext
	end

EcruteakTinTowerEntranceWanderingSageScript_GotRainbowWing:
	writetext EcruteakTinTowerEntranceWanderingSageText_GotRainbowWing
	waitbutton
	closetext
	end
	jumptextfaceplayer EcruteakTinTowerEntranceGrampsText

EcruteakTinTowerEntranceSageBlocksLeftMovement:
	fix_facing
	big_step LEFT
	remove_fixed_facing
	turn_head DOWN
	step_end

EcruteakTinTowerEntranceSageBlocksRightMovement:
	fix_facing
	big_step RIGHT
	remove_fixed_facing
	turn_head DOWN
	step_end

EcruteakTinTowerEntranceSageText:
	text "TIN TOWER is off"
	line "limits to anyone"

	para "without ECRUTEAK"
	line "GYM's BADGE."

	para "Sorry, but you'll"
	line "have to leave."
	done

EcruteakTinTowerEntranceSageText_GotFogBadge:
	text "TIN TOWER is off"
	line "limits to anyone"

	para "without ECRUTEAK"
	line "GYM's BADGE."

	para "Ah!"

	para "ECRUTEAK's GYM"
	line "BADGE! Please, go"
	cont "right through."
	done

EcruteakTinTowerEntranceWanderingSageText:
	text "The TIN TOWER up"
	line "ahead was built"

	para "as a roost for"
	line "flying #MON."
	done

EcruteakTinTowerEntranceWanderingSageText_GotRainbowWing:
	text "The TIN TOWER"
	line "shook! A #MON"

	para "must have returned"
	line "to the top!"
	done

EcruteakTinTowerEntranceGrampsText:
	text "Two towers…"
	line "Two #MON…"

	para "But when one"
	line "burned down, both"

	para "#MON flew away,"
	line "never to return."
	done

EcruteakTinTowerEntrance_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 9, 17, TIN_TOWER_APPROACH, 3
	warp_event 10, 17, TIN_TOWER_APPROACH, 3

	def_coord_events

	def_bg_events
	bg_event 9, 12, BGEVENT_READ, EcruteakTinTowerEntranceShowRespectScript
	bg_event 10, 12, BGEVENT_READ, EcruteakTinTowerEntranceShowRespectScript

	def_object_events
	object_event 11, 13, SPRITE_SABRINA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakTinTowerEntranceReiScript, -1
	object_event 13, 11, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakTinTowerEntranceShrineTraditionScript, -1
	object_event 6, 14, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakTinTowerEntranceShrineMaidenScript, -1
	object_event 13, 8, SPRITE_GROWLITHE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_BROWN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1

EcruteakTinTowerEntranceReiScript:
	faceplayer
	opentext
	checkflag ENGINE_KURT_MAKING_BALLS
	iftrue EcruteakTinTowerEntranceReiExplainsBlessingScript
	writetext EcruteakTinTowerEntranceReiWelcomeText
	yesorno
	iffalse EcruteakTinTowerEntranceReiDeclinedScript
	writetext EcruteakTinTowerEntranceReiChoosePokemonText
	waitbutton
	special DaisysGrooming
	iffalse EcruteakTinTowerEntranceReiCloseConversationScript
	ifequal 1, EcruteakTinTowerEntranceReiNoPokemonScript
	setflag ENGINE_KURT_MAKING_BALLS
	writetext EcruteakTinTowerEntranceReiBlessingText
	waitbutton
	closetext
	end

EcruteakTinTowerEntranceReiExplainsBlessingScript:
	writetext EcruteakTinTowerEntranceReiExplainsBlessingText
	waitbutton
	closetext
	end

EcruteakTinTowerEntranceReiDeclinedScript:
	writetext EcruteakTinTowerEntranceReiDeclinedText
	waitbutton
	closetext
	end

EcruteakTinTowerEntranceReiCloseConversationScript:
	closetext
	end

EcruteakTinTowerEntranceReiNoPokemonScript:
	writetext EcruteakTinTowerEntranceReiNoPokemonText
	waitbutton
	closetext
	end

EcruteakTinTowerEntranceReiWelcomeText:
	text "REI: Oh, hello."
	line "Welcome to our"
	cont "shrine."

	para "Have you come to"
	line "have me bless one"
	cont "of your #MON?"
	done

EcruteakTinTowerEntranceReiChoosePokemonText:
	text "REI: Okay, which"
	line "#MON should I"
	cont "bless?"
	done

EcruteakTinTowerEntranceReiNoPokemonText:
	text "REI: I'm sorry,"
	line "there isn't much I"
	cont "can do for an EGG."
	done

EcruteakTinTowerEntranceReiBlessingText:
	text "REI: May you be"
	line "peaceful, and at"
	cont "ease."

	para "Please come to see"
	line "us again!"
	done

EcruteakTinTowerEntranceReiExplainsBlessingText:
	text "REI: We perform a"
	line "blessing ceremony"
	cont "every day."

	para "You should come by"
	line "regularly to bless"
	cont "your #MON."
	done

EcruteakTinTowerEntranceReiDeclinedText:
	text "REI: If you change"
	line "your mind, please"
	cont "come back."
	done

EcruteakTinTowerEntranceShrineMaidenScript:
	jumptextfaceplayer EcruteakTinTowerEntranceShrineMaidenText

EcruteakTinTowerEntranceShrineMaidenText:
	text "The shrine maiden"
	line "here is my grand-"
	cont "daughter."
	done

EcruteakTinTowerEntranceShrineTraditionScript:
	jumptextfaceplayer EcruteakTinTowerEntranceShrineTraditionText

EcruteakTinTowerEntranceShrineTraditionText:
	text "Most of us here at"
	line "the shrine train"

	para "ZIGZAGOONs to help"
	line "us battle ghosts."

	para "REI is unique, she"
	line "specializes in"

	para "fire and psychic"
	line "types."
	done

EcruteakTinTowerEntranceShowRespectScript:
	jumptext EcruteakTinTowerEntranceShowRespectText

EcruteakTinTowerEntranceShowRespectText:
	text "Please show honor"
	line "and respect while"
	cont "visiting."
	done
