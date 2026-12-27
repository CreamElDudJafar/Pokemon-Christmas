	object_const_def
	const ROUTE30BERRYHOUSE_POKEFAN_M

Route30BerryHouse_MapScripts:
	def_scene_scripts

	def_callbacks

Route30BerryHousePokefanMScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_BERRY_FROM_ROUTE_30_HOUSE
	iftrue Route30BerryHousePokefanMScript_GotBerry
	writetext Route30BerrySpeechHouseMonEatBerriesText
	promptbutton
	verbosegiveitem CLEANSE_TAG, 1
	iffalse Route30BerryHousePokefanMScript_NoRoom
	setevent EVENT_GOT_BERRY_FROM_ROUTE_30_HOUSE

Route30BerryHousePokefanMScript_GotBerry:
	writetext Route30BerrySpeechHouseCheckTreesText
	waitbutton

Route30BerryHousePokefanMScript_NoRoom:
	closetext
	end

Route30BerryHouseMagazineBookshelfScript:
	jumpstd MagazineBookshelfScript

Route30BerrySpeechHouseMonEatBerriesText:
	text "Ever get tired of"
	line "random battles,"

	para "but you're always"
	line "out of REPEL?"

	para "You should try"
	line "using this CLEANSE"
	cont "TAG! "
	done

Route30BerrySpeechHouseCheckTreesText:
	text "Just give that to "
	line "your lead #MON,"
	cont "and you're set! "
	done

Route30BerryHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_30, 1
	warp_event  3,  7, ROUTE_30, 1

	def_coord_events

	def_bg_events
	bg_event 0, 0, BGEVENT_READ, Route30BerryHouseMagazineBookshelfScript
	bg_event 1, 0, BGEVENT_READ, Route30BerryHouseMagazineBookshelfScript

	def_object_events
	object_event  2,  3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, Route30BerryHousePokefanMScript, -1
