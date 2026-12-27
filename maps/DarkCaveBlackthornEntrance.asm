	object_const_def
	const DARKCAVEBLACKTHORNENTRANCE_PHARMACIST
	const DARKCAVEBLACKTHORNENTRANCE_POKE_BALL1
	const DARKCAVEBLACKTHORNENTRANCE_POKE_BALL2

DarkCaveBlackthornEntrance_MapScripts:
	def_scene_scripts

	def_callbacks

DarkCaveBlackthornEntrancePharmacistScript:
	jumptextfaceplayer DarkCaveBlackthornEntrancePharmacistText1

	checkevent EVENT_GOT_BLACKGLASSES_IN_DARK_CAVE
	iftrue DarkCaveBlackthornEntrancePharmacistScript_GotBlackglasses
	writetext DarkCaveBlackthornEntrancePharmacistText1
	promptbutton
	verbosegiveitem BLACKGLASSES
	iffalse DarkCaveBlackthornEntrancePharmacistScript_PackFull
	setevent EVENT_GOT_BLACKGLASSES_IN_DARK_CAVE

DarkCaveBlackthornEntrancePharmacistScript_GotBlackglasses:
	writetext DarkCaveBlackthornEntrancePharmacistText2
	waitbutton

DarkCaveBlackthornEntrancePharmacistScript_PackFull:
	closetext
	end

DarkCaveBlackthornEntranceBlackglasses:
	itemball BLACKGLASSES

DarkCaveBlackthornEntranceTMSnore:
	itemball TM_SNORE

DarkCaveBlackthornEntrancePharmacistText1:
	text "It's easy to get"
	line "lost inside DARK"
	cont "CAVE like this!"

	para "I really should"
	line "be more careful"
	cont "here."
	done

DarkCaveBlackthornEntranceVisitorText:
	text "hat am I doing"
	line "here?"

	para "Hey, don't you"
	line "worry about it."

	para "I'll give you a"
	line "pair of BLACK-"
	cont "GLASSES, so forget"
	cont "you saw me, OK?"
	done

DarkCaveBlackthornEntrancePharmacistText2:
	text "BLACKGLASSES ups"
	line "the power of dark-"
	cont "type moves."
	done

DarkCaveBlackthornEntrance_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23,  3, ROUTE_45, 1
	warp_event  3, 25, DARK_CAVE_VIOLET_ENTRANCE, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 22, SPRITE_PHARMACIST, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DarkCaveBlackthornEntrancePharmacistScript, -1
	object_event 7, 3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, DarkCaveBlackthornEntranceBlackglasses, EVENT_DARK_CAVE_BLACKTHORN_ENTRANCE_REVIVE
	object_event 9, 20, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, DarkCaveBlackthornEntranceTMSnore, EVENT_DARK_CAVE_BLACKTHORN_ENTRANCE_TM_SNORE
