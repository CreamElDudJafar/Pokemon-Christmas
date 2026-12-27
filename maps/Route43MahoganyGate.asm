	object_const_def
	const ROUTE43MAHOGANYGATE_OFFICER

Route43MahoganyGate_MapScripts:
	def_scene_scripts

	def_callbacks

Route43MahoganyGateOfficerScript:
	jumptextfaceplayer Route43MahoganyGateOfficerText

	checkevent EVENT_CLEARED_ROCKET_HIDEOUT
	iftrue Route43MahoganyGateOfficer_RocketsCleared
	writetext Route43MahoganyGateOfficerText
	waitbutton
	closetext
	end

Route43MahoganyGateOfficer_RocketsCleared:
	writetext Route43MahoganyGateOfficerRocketsClearedText
	waitbutton
	closetext
	end

Route43MahoganyGateOfficerText:
	text "Headed to the"
	line "lake? "

	para "Have a safe trip,"
	line "and stay out of"
	cont "trouble now! "
	done

Route43MahoganyGateOfficerRocketsClearedText:
	text "The lake should be"
	line "solid enough to"
	cont "skate! "
	done

Route43MahoganyGate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, ROUTE_43, 1
	warp_event  5,  0, ROUTE_43, 2
	warp_event  4,  7, MAHOGANY_TOWN, 5
	warp_event  5,  7, MAHOGANY_TOWN, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 4, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route43MahoganyGateOfficerScript, -1
