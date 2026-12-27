DiglettsCave_MapScripts:
	def_scene_scripts

	def_callbacks

DiglettsCavePokefanMScript:
	jumptextfaceplayer DiglettsCavePokefanMText

DiglettsCaveHiddenMaxRevive:
	hiddenitem MAX_REVIVE, EVENT_DIGLETTS_CAVE_HIDDEN_MAX_REVIVE

DiglettsCavePokefanMText:
	text "A cave-in opened a"
	line "new tunnel here!"

	para "That was shocking."
	done

DiglettsCaveBlockageText:
	text "ocking."
	done

DiglettsCave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 19, 9, ROUTE_11, 1
	warp_event 21, 7, DIGLETTS_CAVE, 5
	warp_event 31, 9, ROUTE_2, 5
	warp_event 33, 7, DIGLETTS_CAVE, 6
	warp_event 37, 31, DIGLETTS_CAVE, 2
	warp_event 5, 5, DIGLETTS_CAVE, 4
	warp_event 13, 29, DIGLETTS_CAVE, 8
	warp_event 23, 17, DIGLETTS_CAVE, 7
	warp_event 35, 17, WHIRL_ISLAND_B2F, 1

	def_coord_events

	def_bg_events
	bg_event 26, 16, BGEVENT_ITEM, DiglettsCaveHiddenMaxRevive

	def_object_events
	object_event 14, 28, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DiglettsCavePokefanMScript, -1
	object_event 21, 7, SPRITE_BOULDER, SPRITEMOVEDATA_00, 0, 0, -1, -1, PAL_OW_BROWN, OBJECTTYPE_SCRIPT, 0, DiglettsCaveStuckInTunnelScript, EVENT_VERMILION_CITY_SNORLAX
	object_event 20, 7, SPRITE_BROCK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DiglettsCaveBrockPathToPewterScript, EVENT_VERMILION_CITY_SNORLAX

DiglettsCaveStuckInTunnelScript:
	jumptext DiglettsCaveStuckInTunnelText

DiglettsCaveStuckInTunnelText:
	text "It's lodged in the"
	line "tunnel opening and"
	cont "can't be moved!"
	done

DiglettsCaveBrockPathToPewterScript:
	jumptextfaceplayer DiglettsCaveBrockPathToPewterText

DiglettsCaveBrockPathToPewterText:
	text "BROCK: The path to"
	line "PEWTER CITY is"
	cont "blocked!"

	para "I think my ONIX"
	line "can clear this out"
	cont "but it'll take a"
	cont "while."
	done
