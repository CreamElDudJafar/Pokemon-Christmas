	object_const_def
	const BILLSOLDERSISTERSHOUSE_SURFER
	const BILLSOLDERSISTERSHOUSE_PUKA

BillsOlderSistersHouse_MapScripts:
	def_scene_scripts

	def_callbacks

BillsOlderSistersHouseSurferScript:
	jumptextfaceplayer BillsOlderSistersHouseSurferText

BillsOlderSistersHousePukaScript:
	jumptext BillsOlderSistersHousePukaText

BillsOlderSistersHouseSurferText:
	text "Whoa! SURFING is"
	line "so rad!"

	para "PUKA loved it back"
	line "in 1999!"
	done

BillsOlderSistersHousePukaText:
	text "PUKA: PIKACHU!"
	line "PIKA PIKA!"
	done

BillsOlderSistersHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 2, 7, ROUTE_19, 2
	warp_event 3, 7, ROUTE_19, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BillsOlderSistersHouseSurferScript, -1
	object_event 5, 4, SPRITE_PIKACHU, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BillsOlderSistersHousePukaScript, -1
