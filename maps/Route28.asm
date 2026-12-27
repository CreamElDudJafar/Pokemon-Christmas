	object_const_def
	const ROUTE28_NEIGHBOR
	const ROUTE28_POKE_BALL

Route28Sign:
	jumptext Route28SignText

Route28HiddenRareCandy:
	hiddenitem RARE_CANDY, EVENT_ROUTE_28_HIDDEN_RARE_CANDY

Route28SignText:
	text "ROUTE 49"
	done

Route28_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23, 6, ROUTE_28_STEEL_WING_HOUSE, 1
	warp_event 5, 11, ROUTE_28_PORT, 1

	def_coord_events

	def_bg_events
	bg_event 7, 9, BGEVENT_READ, Route28Sign
	bg_event 21, 4, BGEVENT_ITEM, Route28HiddenRareCandy

	def_object_events
	object_event 5, 8, SPRITE_NEIGHBOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_TEAM_ROCKET_BASE_B3F_ICE_HEAL
	object_event 31, 9, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route28LightBall, EVENT_BEAT_SCIENTIST_MITCH

Route28_MapScripts:
	def_scene_scripts
	scene_script Route28NeighborBattleScript, SCENE_ROUTE28_NEIGHBOR_BATTLE
	scene_script Route28NoopScript, SCENE_ROUTE28_NOOP

	def_callbacks

Route28LightBall:
	itemball LIGHT_BALL

Route28NoopScript:
	end

Route28NeighborBattleScript:
	applymovement ROUTE28_NEIGHBOR, Route28NeighborLookAroundMovement
	showemote EMOTE_SHOCK, ROUTE28_NEIGHBOR, 15
	applymovement ROUTE28_NEIGHBOR, Route28NeighborApproachesMovement
	opentext
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue Route28HiroBattleScript
	writetext Route28MeiGreetingText
	waitbutton
	closetext
	winlosstext Route28MeiBeatenText, Route28MeiWonText
	loadtrainer MEI, MEI2
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	reloadmap
	opentext
	writetext Route28MeiLeavingText
	waitbutton
	sjump Route28CloseBattleScript

Route28HiroBattleScript:
	writetext Route28HiroGreetingText
	waitbutton
	closetext
	winlosstext Route28HiroBeatenText, Route28HiroWonText
	loadtrainer HIRO, HIRO4
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	reloadmap
	opentext
	writetext Route28HiroLeavingText
	waitbutton
	sjump Route28CloseBattleScript

Route28CloseBattleScript:
	closetext
	applymovement PLAYER, Route28PlayerStepAsideMovement
	applymovement ROUTE28_NEIGHBOR, Route28NeighborLeavesMovement
	disappear ROUTE28_NEIGHBOR
	special WaitSFX
	playsound SFX_EXIT_BUILDING
	setscene SCENE_ROUTE28_NOOP
	end

Route28NeighborLookAroundMovement:
	turn_head LEFT
	turn_head RIGHT
	turn_head DOWN
	step_end

Route28NeighborApproachesMovement:
	step DOWN
	step DOWN
	step_end

Route28PlayerStepAsideMovement:
	step LEFT
	turn_head RIGHT
	step_end

Route28NeighborLeavesMovement:
	step DOWN
	step_end

Route28MeiGreetingText:
	text "MEI: <PLAYER>!"
	line "Didn't expect to"
	cont "see you here!"

	para "I just stopped to"
	line "enjoy the view"
	cont "before I went back"
	cont "to the boat."

	para "Anyway, since"
	line "we're here, how"
	cont "about a battle?"
	done

Route28MeiBeatenText:
	text "Darn, guess I"
	line "wasn't ready for"
	cont "that…"
	done

Route28MeiWonText:
	text "Sorry, guess you"
	line "weren't ready for"
	cont "that…"
	done

Route28MeiLeavingText:
	text "MEI: Well, I'd"
	line "better be getting"
	cont "back."

	para "If you're going to"
	line "the town, you"
	cont "might want to be"
	cont "careful."

	para "I saw some strange"
	line "guys dressed in"
	cont "black when I was"
	cont "leaving."

	para "Anyways, I'll see"
	line "you later."

	para "Bye, <PLAYER>!"
	done

Route28HiroGreetingText:
	text "HIRO: Yo, <PLAYER>!"
	line "How's it going?"

	para "I was just on my"
	line "way back to the"
	cont "boat, and stopped"
	cont "to look around."

	para "Since you're here"
	line "now, wanna have a"
	cont "battle?"
	done

Route28HiroBeatenText:
	text "Whoa! You're"
	line "really good at"
	cont "this!"
	done

Route28HiroWonText:
	text "Oh well, guess you"
	line "can't win 'em all!"
	done

Route28HiroLeavingText:
	text "HIRO: That was"
	line "great, we'll have"
	cont "to do this again."

	para "Oh, by the way,"
	line "might want to be"
	cont "careful in town."

	para "I saw these weird"
	line "shady looking"
	cont "people when I was"
	cont "leaving."

	para "Be safe, <PLAYER>!"
	done
