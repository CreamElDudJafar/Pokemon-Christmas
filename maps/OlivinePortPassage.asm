	object_const_def
	const OLIVINEPORTPASSAGE_POKEFAN_M

OlivinePortPassage_MapScripts:
	def_scene_scripts

	def_callbacks

OlivinePortPassagePokefanMScript:
	faceplayer
	setval DEFENSE_CURL
	farsjump MoveTutorScript

	db " FAST SHIP "
	line "sails on Mondays "
	cont "and Fridays every "
	cont "week.  "
	done

OlivinePortPassage_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 2, 7, CIANWOOD_CITY, 5
	warp_event 3, 7, CIANWOOD_CITY, 5
	warp_event 8, 3, OLIVINE_PORT_PASSAGE, 4
	warp_event 8, 4, OLIVINE_PORT_PASSAGE, 3
	warp_event 7, 0, OLIVINE_PORT, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivinePortPassagePokefanMScript, -1
