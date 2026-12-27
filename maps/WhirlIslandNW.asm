WhirlIslandNW_MapScripts:
	def_scene_scripts

	def_callbacks

WhirlIslandNW_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  7, ROUTE_41, 1
	warp_event 19, 9, ROUTE_41, 2
	warp_event 3, 21, ROUTE_41, 3
	warp_event 21, 23, ROUTE_41, 4

	def_coord_events

	def_bg_events

	def_object_events
