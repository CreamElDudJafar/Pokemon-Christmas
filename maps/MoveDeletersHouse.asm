	object_const_def
	const MOVEDELETERSHOUSE_SUPER_NERD

MoveDeletersHouse_MapScripts:
	def_scene_scripts

	def_callbacks

	faceplayer
	opentext
	special MoveDeletion
	waitbutton
	closetext
	end

MoveDeletersHouseBookshelf:
	jumpstd DifficultBookshelfScript

MoveDeletersHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, BLACKTHORN_CITY, 6
	warp_event  3,  7, BLACKTHORN_CITY, 6

	def_coord_events

	def_bg_events
	bg_event 0, 0, BGEVENT_READ, MoveDeletersHouseBookshelf
	bg_event 1, 0, BGEVENT_READ, MoveDeletersHouseBookshelf

	def_object_events
	object_event 2, 3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MoveDeletersHouseLocalCustomScript, -1

MoveDeletersHouseLocalCustomScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_SCIENTIST_ROSS
	iftrue MoveDeletersHouseUseMoveScript
	writetext MoveDeletersHouseLocalCustomText
	promptbutton
	verbosegiveitem METAL_COAT, 1
	iffalse MoveDeletersHouseNoRoomScript
	setevent EVENT_BEAT_SCIENTIST_ROSS

MoveDeletersHouseUseMoveScript:
	writetext MoveDeletersHouseUseMoveText
	waitbutton
	closetext
	end

MoveDeletersHouseNoRoomScript:
	writetext MoveDeletersHouseNoRoomText
	waitbutton
	closetext
	end

MoveDeletersHouseLocalCustomText:
	text "Everyone here is"
	line "all about Dragons,"

	para "but I prefer STEEL"
	line "instead."

	para "Here, let me give"
	line "you something to"

	para "power up the STEEL"
	line "type."
	done

MoveDeletersHouseUseMoveText:
	text "Just have one of"
	line "your #MON hold"
	cont "that METAL COAT."

	para "It will power up"
	line "any STEEL-Type"
	cont "moves!"
	done

MoveDeletersHouseNoRoomText:
	text "Oops, looks like"
	line "you have no room"
	cont "for this."

	para "Come back and see"
	line "me later, then."
	done
