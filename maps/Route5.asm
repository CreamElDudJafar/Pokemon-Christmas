Route5_MapScripts:
	def_scene_scripts

	def_callbacks

Route5PokefanMScript:
	jumptextfaceplayer Route5PokefanMText

Route5UndergroundPathSign:
	jumptext Route5UndergroundPathSignText

HouseForSaleSignScript:
	jumptext HouseForSaleSignText

Route5PokefanMText:
	text "I'm looking into"
	line "buying this house,"
	cont "now."

	para "It seems pretty"
	line "nice here."
	done

Route5UndergroundPathSignText:
	text "UNDERGROUND PATH"

	para "CERULEAN CITY -"
	line "VERMILION CITY"
	done

HouseForSaleSignText:
	text "What's this?"

	para "House for Sale…"
	line "Nobody lives here."
	done

Route5_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17, 13, ROUTE_5_UNDERGROUND_PATH_ENTRANCE, 1
	warp_event 9, 15, ROUTE_5_SAFFRON_GATE, 1
	warp_event 10, 15, ROUTE_5_SAFFRON_GATE, 2
	warp_event 7, 7, ROUTE_5_CLEANSE_TAG_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event 15, 13, BGEVENT_READ, Route5UndergroundPathSign
	bg_event 11, 7, BGEVENT_READ, HouseForSaleSignScript

	def_object_events
	object_event 13, 7, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route5PokefanMScript, -1
