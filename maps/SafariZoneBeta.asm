SafariZoneBeta_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneBeta_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 12, 31, SAFARI_ZONE_FUCHSIA_GATE_BETA, 1
	warp_event 13, 31, SAFARI_ZONE_FUCHSIA_GATE_BETA, 2

	def_coord_events

	def_bg_events
	bg_event 21, 18, BGEVENT_READ, ObjectEvent
	bg_event 24, 18, BGEVENT_READ, ObjectEvent

	def_object_events
	object_event 18, 14, SPRITE_CHRIS, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event 16, 15, SPRITE_CHRIS, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event 15, 22, SPRITE_CHRIS, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event 16, 19, SPRITE_CHRIS, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
