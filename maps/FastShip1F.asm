	object_const_def
	const FASTSHIP1F_SAILOR1
	const FASTSHIP1F_SAILOR2
	const FASTSHIP1F_SAILOR3
	const FASTSHIP1F_GENTLEMAN

FastShip1F_MapScripts:
	def_scene_scripts
	scene_script FastShip1FNoop1Scene,     SCENE_FASTSHIP1F_NOOP
	scene_script FastShip1FEnterShipScene, SCENE_FASTSHIP1F_ENTER_SHIP
	scene_script FastShip1FNoop2Scene,     SCENE_FASTSHIP1F_MEET_GRANDPA

	def_callbacks

FastShip1FNoop1Scene:
	end

FastShip1FEnterShipScene:
	sdefer FastShip1FEnterShipScript
	end

FastShip1FNoop2Scene:
	end

FastShip1FEnterShipScript:
	applymovement FASTSHIP1F_SAILOR1, FastShip1F_SailorStepAsideMovement
	applymovement PLAYER, FastShip1F_PlayerEntersShipMovement
	applymovement FASTSHIP1F_SAILOR1, FastShip1F_SailorBlocksDoorMovement
	pause 30
	playsound SFX_BOAT
	earthquake 30
	blackoutmod FAST_SHIP_CABINS_SW_SSW_NW
	clearevent EVENT_FAST_SHIP_HAS_ARRIVED
	checkevent EVENT_FAST_SHIP_FIRST_TIME
	iftrue FastShip1FEnterShipScript_SkipGrandpa
	setscene SCENE_FASTSHIP1F_MEET_GRANDPA
	end

FastShip1FEnterShipScript_SkipGrandpa:
	setscene SCENE_FASTSHIP1F_NOOP
	end

	faceplayer
	opentext
	checkevent EVENT_FAST_SHIP_HAS_ARRIVED
	iftrue FastShip1FSailor1Script_Arrived
	checkevent EVENT_FAST_SHIP_DESTINATION_OLIVINE
	iftrue FastShip1FSailor1Script_Olivine
	writetext FastShip1FSailor1Text_ToVermilion
	waitbutton
	closetext
	end

FastShip1FSailor1Script_Olivine:
	writetext FastShip1FSailor1Text_ToOlivine
	waitbutton
	closetext
	end

FastShip1FSailor1Script_Arrived:
	checkevent EVENT_FAST_SHIP_DESTINATION_OLIVINE
	iftrue FastShip1FSailor1Script__Olivine
	writetext FastShip1FSailor1Text_InVermilion
	waitbutton
	closetext
	scall FastShip1FSailor1Script_LetThePlayerOut
	playsound SFX_EXIT_BUILDING
	special FadeOutToWhite
	waitsfx
	setevent EVENT_VERMILION_PORT_SAILOR_AT_GANGWAY
	setmapscene VERMILION_PORT, SCENE_VERMILIONPORT_LEAVE_SHIP
	warp VERMILION_PORT, 7, 17
	end

FastShip1FSailor1Script__Olivine:
	writetext FastShip1FSailor1Text_InOlivine
	waitbutton
	closetext
	scall FastShip1FSailor1Script_LetThePlayerOut
	playsound SFX_EXIT_BUILDING
	special FadeOutToWhite
	waitsfx
	setevent EVENT_OLIVINE_PORT_SAILOR_AT_GANGWAY
	setmapscene OLIVINE_PORT, SCENE_OLIVINEPORT_LEAVE_SHIP
	warp OLIVINE_PORT, 7, 23
	end

FastShip1FSailor1Script_LetThePlayerOut:
	readvar VAR_FACING
	ifequal RIGHT, FastShip1FSailor1Script_YouAreFacingRight
	applymovement FASTSHIP1F_SAILOR1, FastShip1F_SailorStepAsideMovement
	applymovement PLAYER, FastShip1F_PlayerLeavesShipMovement
	end

FastShip1FSailor1Script_YouAreFacingRight:
	applymovement FASTSHIP1F_SAILOR1, FastShip1F_SailorStepAsideDownMovement
	applymovement PLAYER, FastShip1F_PlayerLeavesShipRightMovement
	end
	faceplayer
	opentext
	checkevent EVENT_FAST_SHIP_FIRST_TIME
	iftrue FastShip1FSailor2Script_Vermilion
	writetext FastShip1FSailor2Text_FirstTime
	waitbutton
	closetext
	end

FastShip1FSailor2Script_Vermilion:
	writetext FastShip1FSailor2Text
	waitbutton
	closetext
	end
	jumptextfaceplayer FastShip1FSailor3Text
	moveobject FASTSHIP1F_GENTLEMAN, 20, 6
	appear FASTSHIP1F_GENTLEMAN
	applymovement FASTSHIP1F_GENTLEMAN, FastShip1F_GrandpaRunsInMovement
	playsound SFX_TACKLE
	applymovement PLAYER, FastShip1F_PlayerHitByGrandpaMovement
	applymovement FASTSHIP1F_GENTLEMAN, FastShip1F_GrandpaApproachesPlayerMovement
	opentext
	writetext FastShip1FGrandpaText
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement FASTSHIP1F_GENTLEMAN, FastShip1F_GrandpaRunsOutMovement
	disappear FASTSHIP1F_GENTLEMAN
	setscene SCENE_FASTSHIP1F_NOOP
	end

FastShip1F_SailorStepAsideMovement:
	slow_step LEFT
	turn_head RIGHT
	step_end

FastShip1F_SailorBlocksDoorMovement:
	slow_step RIGHT
	turn_head DOWN
	step_end

FastShip1F_SailorStepAsideDownMovement:
	slow_step DOWN
	turn_head UP
	step_end

FastShip1F_PlayerEntersShipMovement:
	step DOWN
	step DOWN
	turn_head DOWN
	step_end

FastShip1F_GrandpaRunsInMovement:
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	step_end

FastShip1F_GrandpaApproachesPlayerMovement:
	step RIGHT
	step_end

FastShip1F_GrandpaRunsOutMovement:
	big_step DOWN
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	step_end

FastShip1F_PlayerHitByGrandpaMovement:
	big_step RIGHT
	turn_head LEFT
	step_end

FastShip1F_StepUpMovement: ; unreferenced
	step UP
	step_end

FastShip1F_StepDownMovement: ; unreferenced
	step DOWN
	step_end

FastShip1F_PlayerLeavesShipMovement:
	step UP
	step UP
	step_end

FastShip1F_PlayerLeavesShipRightMovement:
	step RIGHT
	step UP
	step_end

FastShip1FSailor1Text_ToVermilion:
	text "FAST SHIP S.S.AQUA"
	line "is en route to"
	cont "VERMILION CITY."

	para "We will make an"
	line "announcement when"
	cont "we arrive."
	done

FastShip1FSailor1Text_ToOlivine:
	text "FAST SHIP S.S.AQUA"
	line "is en route to"
	cont "OLIVINE CITY."

	para "We will make an"
	line "announcement when"
	cont "we arrive."
	done

FastShip1FSailor2Text_FirstTime:
	text "Here's your cabin."

	para "If your #MON"
	line "are hurt, take a"
	cont "nap in the bed."

	para "That will heal"
	line "them."
	done

FastShip1FSailor2Text:
	text "Here's your cabin."

	para "You can heal your"
	line "#MON by taking"
	cont "a nap in the bed."

	para "The ship will"
	line "arrive while"
	cont "you're sleeping."
	done

FastShip1FSailor3Text:
	text "The passengers are"
	line "all trainers."

	para "They're all itch-"
	line "ing to battle in"
	cont "their cabins."
	done

FastShip1FGrandpaText:
	text "Whoa!"

	para "Excuse me, son."
	line "I was in a hurry!"

	para "My granddaughter"
	line "is missing!"

	para "She's just a wee"
	line "girl. If you see"

	para "her, please let me"
	line "know!"
	done

FastShip1FSailor1Text_InOlivine:
	text "FAST SHIP S.S.AQUA"
	line "has arrived in"
	cont "OLIVINE CITY."
	done

FastShip1FSailor1Text_InVermilion:
	text "FAST SHIP S.S.AQUA"
	line "has arrived in"
	cont "VERMILION CITY."
	done

FastShip1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 14, 11, TEAM_ROCKET_BASE_B3F, 1
	warp_event 15, 11, TEAM_ROCKET_BASE_B3F, 2

	def_coord_events
	coord_event 17, 7, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 19, 7, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 10, 2, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 11, 3, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 12, 2, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 13, 3, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 14, 2, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 15, 3, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 16, 2, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 17, 3, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 18, 2, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 19, 3, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 10, 4, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 12, 4, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 14, 4, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 16, 4, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 18, 4, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 11, 5, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 13, 5, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 15, 5, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 17, 5, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 19, 5, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 10, 6, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 12, 6, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 14, 6, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 16, 6, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 18, 6, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 11, 7, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 13, 7, SCENE_FASTSHIP1F_NOOP, ObjectEvent
	coord_event 15, 7, SCENE_FASTSHIP1F_NOOP, ObjectEvent

	def_bg_events
	bg_event 17, 9, BGEVENT_READ, ObjectEvent

	def_object_events
