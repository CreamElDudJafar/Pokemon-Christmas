ElmsHouse_MapScripts:
	def_scene_scripts

	def_callbacks

ElmsWife:
	jumptextfaceplayer ElmsWifeText

ElmsSon:
	jumptextfaceplayer ElmsSonText

ElmsHousePC:
	jumptext ElmsHousePCText

ElmsHouseBookshelf:
	jumpstd DifficultBookshelfScript

ElmsWifeText:
	text "Hi, <PLAYER>! My"
	line "husband's always"
	cont "busy, he really"
	cont "gets caught up in"
	cont "his work."

	para "I know he's only"
	line "just downstairs,"
	cont "but still. "
	done

ElmsSonText:
	text "<RIVAL>: Hi, "
	line "<PLAYER>! "
	cont "Glad you came by!"

	para "I'm going to be "
	line "leaving on a "
	cont "#MON journey "
	cont "too! "
	done

ElmsHouseLabFoodText: ; unreferenced
	text "There's some food"
	line "here. It must be"
	cont "for the LAB."
	done

ElmsHousePokemonFoodText: ; unreferenced
	text "There's some food"
	line "here. This must be"
	cont "for #MON."
	done

ElmsHousePCText:
	text "It's <RIVAL>'s"

	line "laptop!"

	para "Better not mess"
	line "with it."
	done

ElmsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 7, 4, NEW_BARK_TOWN, 4
	warp_event 7, 5, NEW_BARK_TOWN, 4

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, ElmsHousePC
	bg_event 6, 0, BGEVENT_READ, ElmsHouseBookshelf
	bg_event 7, 0, BGEVENT_READ, ElmsHouseBookshelf

	def_object_events
	object_event  1,  5, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ElmsWife, -1
	object_event 5, 4, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ElmsSon, EVENT_RIVAL_NEW_BARK_TOWN
