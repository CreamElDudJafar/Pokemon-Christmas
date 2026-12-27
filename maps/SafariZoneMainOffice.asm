	object_const_def
	const SAFARIZONEMAINOFFICE_LINK_RECEPTIONIST
	const SAFARIZONEMAINOFFICE_SUPER_NERD

SafariZoneMainOffice_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneMainOfficeBeachText:
	db "Y: The"
	line "beach is no fun"
	cont "when its snowing!"

	para "Rough waves, too"
	line "cold to lay out,"
	cont "it's a shame."

	para "MATEO should bring"
	line "me back here in"
	cont "the summer."
	done

SafariZoneMainOffice_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 6, 7, FUCHSIA_CITY, 2
	warp_event 7, 7, FUCHSIA_CITY, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 6, 3, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerFlannery1, EVENT_BEAT_SAGE_NICO
	object_event 8, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariZoneMainOfficeSlowBusinessScript, -1

TrainerFlannery1SeenText:
	text "FLANNERY: Hey!"
	line "Fancy seeing you"
	cont "here."

	para "I might be on"
	line "vacation, but we"
	cont "can still battle."

	para "You just won't get"
	line "a badge, haha!"
	done

TrainerFlannery1BeatenText:
	text "Hey, you're pretty"
	line "tough!"
	done

SafariZoneMainOfficeFlanneryFarewellText:
	text "FLANNERY: Well,"
	line "I'", "d better be on"
	cont "my way."

	para "I'm going to the"
	line "festival on"

	para "SOUTHERN ISLAND"
	line "with MATEO."

	para "Maybe I'll see you"
	line "there?"
	done

SafariZoneMainOfficeSlowBusinessText:
	text "Business is really"
	line "slow."

	para "She's the only"
	line "customer I've had"
	cont "all day."
	done

TrainerFlannery1:
	trainer FLANNERY, FLANNERY1, EVENT_BEAT_SAGE_NICO, TrainerFlannery1SeenText, TrainerFlannery1BeatenText, 0, TrainerFlannery1Script

TrainerFlannery1Script:
	faceplayer
	opentext
	writetext SafariZoneMainOfficeFlanneryFarewellText
	waitbutton
	closetext
	disappear SAFARIZONEMAINOFFICE_LINK_RECEPTIONIST
	end

SafariZoneMainOfficeSlowBusinessScript:
	jumptextfaceplayer SafariZoneMainOfficeSlowBusinessText
