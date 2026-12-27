	object_const_def
	const ROUTE42ECRUTEAKGATE_OFFICER

Route42EcruteakGate_MapScripts:
	def_scene_scripts
	scene_const SCENE_ROUTE42ECRUTEAKGATE_CHECK_BADGE

	def_callbacks

Route42EcruteakGateOfficerScript:
	jumptextfaceplayer Route42EcruteakGateOfficerText

Route42EcruteakGateOfficerText:
	text "MOUNT MORTAR is"
	line "like a maze."

	para "Be careful. Don't"
	line "get lost in there."
	done

Route42EcruteakGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  4, ECRUTEAK_CITY, 1
	warp_event  0,  5, ECRUTEAK_CITY, 2
	warp_event  9,  4, ROUTE_42, 1
	warp_event  9,  5, ROUTE_42, 2

	def_coord_events
	coord_event 5, 3, SCENE_ROUTE42ECRUTEAKGATE_CHECK_BADGE, Route42EcruteakGateCheckBadgeScript
	coord_event 5, 4, SCENE_ROUTE42ECRUTEAKGATE_CHECK_BADGE, Route42EcruteakGateCheckBadgeScript
	coord_event 5, 5, SCENE_ROUTE42ECRUTEAKGATE_CHECK_BADGE, Route42EcruteakGateCheckBadgeScript

	def_bg_events

	def_object_events
	object_event 5, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route42EcruteakGateOfficerScript, -1

Route42EcruteakGateCheckBadgeScript:
	checkflag ENGINE_MINERALBADGE
	iffalse Route42EcruteakGateOfficerWarningScript
	checkflag ENGINE_STORMBADGE
	iffalse Route42EcruteakGateOfficerWarningScript
	end

Route42EcruteakGateOfficerWarningScript:
	showemote EMOTE_SHOCK, ROUTE42ECRUTEAKGATE_OFFICER, 15
	turnobject PLAYER, UP
	opentext
	writetext Route42EcruteakGateOfficerWarningText
	waitbutton
	closetext
	applymovement PLAYER, Route42EcruteakGatePlayerStepsBackMovement
	end

Route42EcruteakGateOfficerWarningText:
	text "Whoa! Hold on kid!"

	para "There's been an"
	line "avalanche on this"
	cont "route."

	para "Nobody was hurt,"
	line "but MAHOGANY TOWN"
	cont "is inaccessible."

	para "You should come"
	line "back later once"
	cont "the way is clear."

	para "Sorry for the"
	line "inconvenience."
	done

Route42EcruteakGatePlayerStepsBackMovement:
	step LEFT
	turn_head RIGHT
	step_end
