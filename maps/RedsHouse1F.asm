	object_const_def
	const REDSHOUSE1F_REDS_MOM

RedsHouse1F_MapScripts:
	def_scene_scripts
	scene_script RedHouse1FNoopScene ; unusable

	def_callbacks

RedHouse1FNoopScene:
	end

RedsMom:
	faceplayer
	opentext
	checkevent EVENT_MET_REDS_MOM
	iftrue RedsMom_MetAlready
	writetext RedsMomText1
	waitbutton
	closetext
	setevent EVENT_MET_REDS_MOM
	end

RedsMom_MetAlready:
	writetext RedsMomText2
	waitbutton
	closetext
	end

RedsHouse1FTV:
	jumptext RedsHouse1FTVText

RedsHouse1FBookshelf:
	jumpstd PictureBookshelfScript

RedsMomText1:
	text "Hi! "

	para "RED's been away"
	line "for a long time. "

	para "Being the #MON"
	line "LEAGUE CHAMPION is"
	cont "hard work, I bet."

	para "I wish he was able"
	line "to come home more"

	para "often, especially"
	line "for Christmas."
	done

RedsMomText2:
	text "I know RED is busy"
	line "these days. "

	para "I wish he was able"
	line "to come home more"

	para "often, especially"
	line "for Christmas."
	done

RedsHouse1FTVText:
	text "There's an ad on"
	line "TV."

	para "SLACK JACK's"
	line "'Cuz it's fun!"
	done

RedsHouse1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, PALLET_TOWN, 1
	warp_event  3,  7, PALLET_TOWN, 1
	warp_event  7,  0, REDS_HOUSE_2F, 1

	def_coord_events

	def_bg_events
	bg_event 0, 0, BGEVENT_READ, RedsHouse1FBookshelf
	bg_event 1, 0, BGEVENT_READ, RedsHouse1FBookshelf
	bg_event 5, 1, BGEVENT_READ, RedsHouse1FTV

	def_object_events
	object_event  5,  3, SPRITE_REDS_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RedsMom, -1
