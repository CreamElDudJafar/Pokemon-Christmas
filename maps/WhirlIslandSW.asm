	object_const_def
	const WHIRLISLANDSW_POKE_BALL

WhirlIslandSW_MapScripts:
	def_scene_scripts

	def_callbacks

WhirlIslandSWDawnStone:
	itemball DAWN_STONE

WhirlIslandSW_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 6, 31, SILVER_CAVE_ROOM_2, 3
	warp_event 7, 7, WHIRL_ISLAND_SW, 3
	warp_event 25, 7, WHIRL_ISLAND_SW, 2
	warp_event 23, 31, SILVER_CAVE_ITEM_ROOMS, 1
	warp_event 21, 26, WHIRL_ISLAND_SW, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 22, 6, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, WhirlIslandSWDawnStone, EVENT_WHIRL_ISLAND_SW_GUARD_SPEC
