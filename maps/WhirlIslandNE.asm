WhirlIslandNE_MapScripts:
	def_scene_scripts

	def_callbacks

	itemball ULTRA_BALL

WhirlIslandNE_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 5, 31, SILVER_CAVE_ROOM_2, 4
	warp_event 7, 7, WHIRL_ISLAND_NE, 3
	warp_event 23, 5, WHIRL_ISLAND_NE, 2
	warp_event 23, 31, SILVER_CAVE_ITEM_ROOMS, 2
	warp_event 26, 9, WHIRL_ISLAND_NE, 6
	warp_event 8, 10, WHIRL_ISLAND_NE, 5
	warp_event 20, 17, WHIRL_ISLAND_NE, 8
	warp_event 2, 17, WHIRL_ISLAND_NE, 7
	warp_event 24, 23, WHIRL_ISLAND_NE, 10
	warp_event 7, 23, WHIRL_ISLAND_NE, 9
	warp_event 26, 29, WHIRL_ISLAND_NE, 12
	warp_event 8, 29, WHIRL_ISLAND_NE, 11

	def_coord_events

	def_bg_events

	def_object_events
