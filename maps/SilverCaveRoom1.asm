	object_const_def
	const SILVERCAVEROOM1_POKE_BALL1
	const SILVERCAVEROOM1_POKE_BALL2
	const SILVERCAVEROOM1_POKE_BALL3

SilverCaveRoom1_MapScripts:
	def_scene_scripts

	def_callbacks

SilverCaveRoom1MaxElixer:
	itemball MAX_ELIXER

SilverCaveRoom1MoonStone:
	itemball MOON_STONE

SilverCaveRoom1SunStone:
	itemball SUN_STONE

SilverCaveRoom1HiddenDireHit:
	hiddenitem DIRE_HIT, EVENT_SILVER_CAVE_ROOM_1_HIDDEN_DIRE_HIT

SilverCaveRoom1HiddenUltraBall:
	hiddenitem ULTRA_BALL, EVENT_SILVER_CAVE_ROOM_1_HIDDEN_ULTRA_BALL

SilverCaveRoom1_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 33, 9, SILVER_CAVE_OUTSIDE, 2
	warp_event 5, 17, SILVER_CAVE_ROOM_2, 1

	def_coord_events

	def_bg_events
	bg_event 27, 7, BGEVENT_ITEM, SilverCaveRoom1HiddenDireHit
	bg_event 2, 4, BGEVENT_ITEM, SilverCaveRoom1HiddenUltraBall

	def_object_events
	object_event 25, 2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SilverCaveRoom1MaxElixer, EVENT_SILVER_CAVE_ROOM_1_MAX_ELIXER
	object_event 12, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SilverCaveRoom1MoonStone, EVENT_SILVER_CAVE_ROOM_1_X_ACCURACY
	object_event 15, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SilverCaveRoom1SunStone, EVENT_SILVER_CAVE_ROOM_1_ESCAPE_ROPE

