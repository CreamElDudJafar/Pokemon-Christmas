TeamRocketBaseB3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 2, 0, FAST_SHIP_1F, 1
	warp_event 3, 0, FAST_SHIP_1F, 2
	warp_event 2, 7, TEAM_ROCKET_BASE_B2F, 3
	warp_event 3, 7, TEAM_ROCKET_BASE_B2F, 3
	warp_event 24, 10, TEAM_ROCKET_BASE_B2F, 1
	warp_event 25, 10, TEAM_ROCKET_BASE_B2F, 2
	warp_event 24, 17, CIANWOOD_SAFARI_PARK, 6
	warp_event 25, 17, CIANWOOD_SAFARI_PARK, 6

	def_coord_events
	coord_event 2, 3, SCENE_TEAMROCKETBASEB3F_SAFARI_RECEPTIONIST, TeamRocketBaseB3FSafariReceptionistScript
	coord_event 3, 3, SCENE_TEAMROCKETBASEB3F_SAFARI_RECEPTIONIST, TeamRocketBaseB3FSafariReceptionistScript

	def_bg_events
	bg_event 7, 0, BGEVENT_READ, TeamRocketBaseB3FLookedOutsideScript
	bg_event 11, 0, BGEVENT_READ, TeamRocketBaseB3FLookedOutsideScript

	def_object_events
	object_event 0, 3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event 29, 13, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB3FSafariZoneDirectionsScript, -1
	object_event 22, 14, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 0, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariZoneLostVisitorScript, -1
	object_event 7, 3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB3FSubstituteTutorScript, -1
	object_event 10, 7, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB3FSafariPopularityScript, -1
	object_event 7, 6, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB3FSafariRumorsScript, -1

TeamRocketBaseB3FSafariZoneDirectionsScript:
	jumptextfaceplayer TeamRocketBaseB3FSafariZoneDirectionsText

SafariZoneLostVisitorScript:
	jumptextfaceplayer SafariZoneLostVisitorText

TeamRocketBaseB3FSafariRumorsScript:
	jumptextfaceplayer TeamRocketBaseB3FSafariRumorsText

TeamRocketBaseB3FSafariPopularityScript:
	jumptextfaceplayer TeamRocketBaseB3FSafariPopularityText

TeamRocketBaseB3FLookedOutsideScript:
	jumptext TeamRocketBaseB3FLookedOutsideText

TeamRocketBaseB3FSubstituteTutorScript:
	faceplayer
	setval SUBSTITUTE
	farsjump MoveTutorScript

TeamRocketBaseB3FSafariZoneDirectionsText:
	text "Headed to the"
	line "SAFARI ZONE?"

	para "Enjoy your stay!"
	done

SafariZoneLostVisitorText:
	text "I don't know where"
	line "I'm goin'…"

	para "But I sure know"
	line "where I've been."
	done

TeamRocketBaseB3FSafariRumorsText:
	text "I hear everyone"
	line "talking about"

	para "<MOM> nowadays."

	para "Is <MOM> really"
	line "that big a deal?"
	done

TeamRocketBaseB3FSafariPopularityText:
	text "People can't get"
	line "enough of <MOM>!"

	para "I love it!"
	done

TeamRocketBaseB3FLookedOutsideText:
	text "<PLAYER> looked out"
	line "the window."

	para "Rare #MON are"
	line "playing in a big"
	cont "field."
	done

TeamRocketBaseB3FSafariReceptionistScript:
	turnobject PLAYER, LEFT
	opentext
	special PlaceMoneyTopRight
	writetext TeamRocketBaseB3FSafariWelcomeText
	waitbutton
	closetext
	applymovement PLAYER, SafariReceptionistTurnPlayerBackMovement
	end

SafariReceptionistTurnPlayerBackMovement:
	step DOWN
	turn_head UP
	step_end

TeamRocketBaseB3FSafariWelcomeText:
	text "Hello! Welcome to"
	line "the SAFARI ZONE!"

	para "Unfortunately,"
	line "MATEO is still"

	para "making some"
	line "adjustments to the"

	para "SAFARI ZONE at"
	line "this time."

	para "Please come back"
	line "here in the next"

	para "release to enjoy"
	line "FRIEND SAFARIS."
	done

TeamRocketBaseB3F_MapScripts:
	def_scene_scripts
	scene_const SCENE_TEAMROCKETBASEB3F_SAFARI_RECEPTIONIST

	def_callbacks
