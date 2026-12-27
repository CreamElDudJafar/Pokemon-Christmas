	object_const_def
	const KURTSHOUSE_KURT1
	const KURTSHOUSE_TWIN
	const KURTSHOUSE_SLOWPOKE
	const KURTSHOUSE_KURT2

KurtsHouse_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, KurtsHouseKurtCallback

KurtsHouseKurtCallback:
	checkevent EVENT_CLEARED_SLOWPOKE_WELL
	iffalse KurtsHouseKurtCallback_Done
	checkflag ENGINE_KURT_MAKING_BALLS
	iftrue KurtsHouseKurtCallback_MakingBalls
	disappear KURTSHOUSE_KURT2
	appear KURTSHOUSE_KURT1
	endcallback

KurtsHouseKurtCallback_MakingBalls:
	disappear KURTSHOUSE_KURT1
	appear KURTSHOUSE_KURT2

KurtsHouseKurtCallback_Done:
	endcallback

Kurt1:
	faceplayer
	opentext
	checkevent EVENT_KURT_GAVE_YOU_LURE_BALL
	iftrue KurtOpenBallShopScript
	checkevent EVENT_CLEARED_SLOWPOKE_WELL
	iftrue Kurt1_ClearedSlowpokeWell
	writetext KurtsHouseKurtMakingBallsMustWaitText
	waitbutton
	closetext
	special FadeOutMusic
	setevent EVENT_AZALEA_TOWN_SLOWPOKETAIL_ROCKET
	readvar VAR_FACING
	ifequal 1, Kurt1_RunAround
	turnobject PLAYER, DOWN
	playsound SFX_FLY
	applymovement KURTSHOUSE_KURT1, KurtsHouseKurtExitHouseMovement
	playsound SFX_EXIT_BUILDING
	disappear KURTSHOUSE_KURT1
	waitsfx
	special RestartMapMusic
	end

Kurt1_RunAround:
	turnobject PLAYER, DOWN
	playsound SFX_FLY
	applymovement KURTSHOUSE_KURT1, KurtsHouseKurtGoAroundPlayerThenExitHouseMovement
	playsound SFX_EXIT_BUILDING
	disappear KURTSHOUSE_KURT1
	waitsfx
	special RestartMapMusic
	end

Kurt1_ClearedSlowpokeWell:
	writetext KurtsHouseKurtHonoredToMakeBallsText
	promptbutton
	verbosegiveitem LURE_BALL, 1
	iffalse Kurt1_NoRoomForBall
	setevent EVENT_KURT_GAVE_YOU_LURE_BALL

KurtOpenBallShopScript:
	pokemart MARTTYPE_STANDARD, MART_MT_MOON
	closetext
	end

Kurt1_NoRoomForBall:
	closetext
	end

KurtsGranddaughter:
	faceplayer
	opentext
	checkevent EVENT_FAST_SHIP_FIRST_TIME
	iftrue KurtsGranddaughter_Dad
	checkevent EVENT_CLEARED_SLOWPOKE_WELL
	iftrue KurtsGranddaughter_SlowpokeBack
	checkevent EVENT_AZALEA_TOWN_SLOWPOKETAIL_ROCKET
	iftrue KurtsGranddaughter_Lonely
	writetext KurtsGranddaughterSlowpokeGoneText
	waitbutton
	closetext
	end

KurtsGranddaughter_SlowpokeBack:
	writetext KurtsGranddaughterSlowpokeBackText
	waitbutton
	closetext
	end

KurtsGranddaughter_Lonely:
	writetext KurtsGranddaughterLonelyText
	waitbutton
	closetext
	end

KurtsGranddaughter_Dad:
	writetext KurtsGranddaughterDadText
	waitbutton
	closetext
	end

KurtsHouseSlowpoke:
	faceplayer
	opentext
	writetext KurtsHouseSlowpokeText
	cry SLOWPOKE
	waitbutton
	closetext
	end

KurtsHouseOakPhoto:
	jumptext KurtsHouseOakPhotoText

KurtsHouseCelebiStatue:
	jumptext KurtsHouseCelebiStatueText

KurtsHouseBookshelf:
	jumpstd DifficultBookshelfScript

KurtsHouseRadio:
	jumpstd Radio2Script

KurtsHouseKurtExitHouseMovement:
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	step_end

KurtsHouseKurtGoAroundPlayerThenExitHouseMovement:
	big_step RIGHT
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	step_end

KurtsHouseKurtMakingBallsMustWaitText:
	text "Hm? Who are you?"

	para "<PLAYER>, eh? You"
	line "want me to sell"
	cont "some BALLS?"

	para "Sorry, but that'll"
	line "have to wait."

	para "Do you know TEAM"
	line "ROCKET? Ah, don't"

	para "worry. I'll tell"
	line "you anyhow."

	para "TEAM ROCKET's an"
	line "evil gang that"

	para "uses #MON for"
	line "their dirty work."

	para "They're supposed"
	line "to have disbanded"
	cont "three years ago."

	para "Anyway, they're in"
	line "the cave stealing"

	para "presents from the"
	line "DELIBIRD!"

	para "We can't let them"
	line "ruin Christmas for"
	cont "everyone!"

	para "Hang on, DELIBIRD!"
	line "Old KURT is on his"
	cont "way!"
	done

KurtsHouseKurtHonoredToMakeBallsText:
	text "KURT: Hi, "
	db "<PLAYER>"
	db "!"

	para "You showed them"
	line "who's boss back in"
	cont "the cave!"

	para "I'", "d be happy to"
	line "sell my BALLS to"

	para "a trainer such as"
	line "yourself."

	para "I'm sure you'll"
	line "get more use out"
	cont "of them, too."

	para "Here's a sample!"
	done

KurtsHouseKurtBallsFromApricornsText:
	text "KURT: <PLAYER>!"
	line "What's happened?"

	para "ILEX FOREST is"
	line "very restless!"

	para "What? A strange"
	line "#BALL?"

	para "I see. "

	para "That might be the"
	line "cause of this."

	para "<PLAYER>, I need"
	line "you to investigate"
	cont "the SHRINE in ILEX"
	cont "FOREST!"
	done

KurtsHouseKurtScript:
	faceplayer
	opentext
	checkitem GS_BALL
	iftrue KurtsHouseKurtApricornsScript
	checkevent EVENT_KURT_GAVE_YOU_LURE_BALL
	iftrue KurtOpenBallShopScript
	checkevent EVENT_CLEARED_SLOWPOKE_WELL
	iftrue Kurt1_ClearedSlowpokeWell
	writetext KurtsHouseKurtMakingBallsMustWaitText
	waitbutton
	closetext
	special FadeOutMusic
	setevent EVENT_AZALEA_TOWN_SLOWPOKETAIL_ROCKET
	readvar VAR_FACING
	ifequal 1, Kurt1_RunAround
	turnobject PLAYER, DOWN
	playsound SFX_FLY
	applymovement KURTSHOUSE_KURT1, KurtsHouseKurtExitHouseMovement
	playsound SFX_EXIT_BUILDING
	disappear KURTSHOUSE_KURT1
	waitsfx
	special RestartMapMusic
	end

KurtsHouseKurtApricornsScript:
	checkevent EVENT_BEAT_SWIMMERM_CHARLIE
	iftrue KurtsHouseKurtHurryScript
	writetext KurtsHouseKurtBallsFromApricornsText
	waitbutton

KurtsHouseKurtThatsALetdownText:
	closetext
	setevent EVENT_BEAT_SWIMMERM_CHARLIE
	end

KurtsHouseKurtHurryScript:
	writetext KurtsHouseKurtHurryText
	waitbutton
	closetext
	end

KurtsHouseKurtHurryText:
	text "KURT:Hurry,"
	line "<PLAYER>!"
	done

KurtsGranddaughterSlowpokeGoneText:
	text "The bad people are"
	line "trying to ruin "

	para "Christmas for"
	line "everyone…"
	done

KurtsGranddaughterLonelyText:
	text "Grandpa's gone…"
	line "I'm so lonely…"
	done

KurtsGranddaughterSlowpokeBackText:
	text "Yay! The DELIBIRDS"
	line "are safe again!"

	para "We can still have"
	line "Christmas now! "
	done

KurtsGranddaughterDadText:
	text "Dad works at SILPH"
	line "where he studies"
	cont "# BALLS."

	para "I have to stay"
	line "home with Grandpa"
	cont "and SLOWPOKE."
	done

KurtsHouseSlowpokeText:
	text "SLOWPOKE: …"
	line "Yawn?"
	done

KurtsHouseOakPhotoText:
	text "…A young PROF."
	line "OAK?"
	done

KurtsHouseCelebiStatueText:
	text "It's a statue of"
	line "the forest's pro-"
	cont "tector."
	done

KurtsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, AZALEA_TOWN, 4
	warp_event  4,  7, AZALEA_TOWN, 4

	def_coord_events

	def_bg_events
	bg_event 1, 1, BGEVENT_READ, KurtsHouseRadio
	bg_event 14, 0, BGEVENT_READ, KurtsHouseOakPhoto
	bg_event 15, 0, BGEVENT_READ, KurtsHouseOakPhoto
	bg_event  5,  1, BGEVENT_READ, KurtsHouseBookshelf
	bg_event 12, 0, BGEVENT_READ, KurtsHouseBookshelf
	bg_event 13, 0, BGEVENT_READ, KurtsHouseBookshelf
	bg_event 7, 1, BGEVENT_READ, KurtsHouseCelebiStatue

	def_object_events
	object_event 3, 2, SPRITE_KURT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, KurtsHouseKurtScript, EVENT_KURTS_HOUSE_KURT_1
	object_event 7, 3, SPRITE_TWIN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, KurtsGranddaughter, -1
	object_event 7, 4, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, KurtsHouseSlowpoke, -1
	object_event 15, 4, SPRITE_KURT, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Kurt1, EVENT_KURTS_HOUSE_KURT_2
