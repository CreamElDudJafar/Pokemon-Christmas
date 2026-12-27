	object_const_def
	const SILVERCAVEITEMROOMS_BIRD
	const SILVERCAVEITEMROOMS_BIRD2
	const SILVERCAVEITEMROOMS_BIRD3

SilverCaveItemRoomsArticunoCryText:
	text "ARTICUNO: Shaoo!"
	done

SilverCaveItemRooms_MapScripts:
SilverCaveItemRooms_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 7, 6, WHIRL_ISLAND_SW, 4
	warp_event 29, 6, WHIRL_ISLAND_NE, 4
	warp_event 7, 28, WHIRL_ISLAND_CAVE, 4

	def_coord_events

	def_bg_events
	bg_event 8, 2, BGEVENT_READ, SilverCaveItemRoomsStoneShrineScript
	bg_event 30, 2, BGEVENT_READ, SilverCaveItemRoomsStoneShrineScript
	bg_event 8, 24, BGEVENT_READ, SilverCaveItemRoomsStoneShrineScript

	def_object_events
	object_event 8, 2, SPRITE_BIRD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_ROCK, OBJECTTYPE_SCRIPT, 0, SilverCaveItemRoomsArticunoScript, EVENT_ICE_PATH_B1F_IRON
	object_event 30, 2, SPRITE_BIRD, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveItemRoomsZapdosScript, EVENT_BEAT_SAGE_CHOW
	object_event 8, 24, SPRITE_BIRD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveItemRoomsMoltresScript, EVENT_BEAT_SAGE_EDMOND

SilverCaveItemRoomsArticunoScript:
	opentext
	writetext SilverCaveItemRoomsArticunoCryText
	waitbutton
	closetext
	loadvar VAR_BATTLETYPE, BATTLETYPE_ROAMING
	loadwildmon ARTICUNO, 40
	startbattle
	reloadmapafterbattle
	disappear SILVERCAVEITEMROOMS_BIRD
	opentext
	verbosegiveitem BLUE_ORB, 1
	waitbutton
	closetext
	end

SilverCaveItemRoomsZapdosScript:
	opentext
	writetext SilverCaveItemRoomsZapdosCryText
	waitbutton
	closetext
	loadvar VAR_BATTLETYPE, BATTLETYPE_ROAMING
	loadwildmon ZAPDOS, 40
	startbattle
	reloadmapafterbattle
	disappear SILVERCAVEITEMROOMS_BIRD2
	opentext
	verbosegiveitem YELLOW_ORB, 1
	waitbutton
	closetext
	end

SilverCaveItemRoomsZapdosCryText:
	text "ZAPDOS: Shaoo!"
	done

SilverCaveItemRoomsMoltresScript:
	opentext
	writetext SilverCaveItemRoomsMoltresCryText
	waitbutton
	closetext
	loadvar VAR_BATTLETYPE, BATTLETYPE_ROAMING
	loadwildmon MOLTRES, 40
	startbattle
	reloadmapafterbattle
	disappear SILVERCAVEITEMROOMS_BIRD3
	opentext
	verbosegiveitem RED_ORB, 1
	waitbutton
	closetext
	end

SilverCaveItemRoomsMoltresCryText:
	text "MOLTRES: Shaoo!"
	done

SilverCaveItemRoomsStoneShrineScript:
	jumptext SilverCaveItemRoomsStoneShrineText

SilverCaveItemRoomsStoneShrineText:
	text "A stone shrine."
	done

SilverCaveItemRoomsShrineFragmentText:
	text "ine."
	done
