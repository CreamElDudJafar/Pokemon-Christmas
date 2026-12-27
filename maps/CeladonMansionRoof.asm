	object_const_def

CeladonMansionRoof_MapScripts:
	def_scene_scripts

	def_callbacks

CeladonMansionRoofSign: ; unreferenced
	jumptext CeladonMansionRoofSignText

CeladonMansionRoofSignText:
	text "THE 'SECRET' SUITE"
	done

CeladonMansionRoof_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 1, 0, CELADON_MANSION_3F, 1
	warp_event 6, 0, CELADON_MANSION_3F, 4
	warp_event  2,  5, CELADON_MANSION_ROOF_HOUSE, 1

	def_coord_events

	def_bg_events

	def_object_events
