SafariZoneFuchsiaGateBeta_MapScripts:
	def_scene_scripts

	def_callbacks

SafariZoneFuchsiaGateBeta_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  0, SAFARI_ZONE_BETA, 1
	warp_event  5,  0, SAFARI_ZONE_BETA, 2
	warp_event  4,  7, FUCHSIA_CITY, 7
	warp_event  5,  7, FUCHSIA_CITY, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 9, 3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariZoneFuchsiaGateBetaFreeAdmissionScript, -1
	object_event 2, 4, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariZoneFuchsiaGateBetaPalParkWelcomeScript, -1

SafariZoneFuchsiaGateBetaPalParkWelcomeScript:
	jumptextfaceplayer SafariZoneFuchsiaGateBetaPalParkWelcomeText

SafariZoneFuchsiaGateBetaFreeAdmissionScript:
	jumptextfaceplayer SafariZoneFuchsiaGateBetaFreeAdmissionText

SafariZoneFuchsiaGateBetaPalParkWelcomeText:
	text "Hey, you must be "
	line "<PLAYER>! "

	para "Are you going to"
	line "catch some #MON"
	cont "in the PAL PARK? "

	para "Someone donated a"
	line "lot of #MON to"
	cont "the park recently."

	para "It's almost like a"
	line "SAFARI ZONE again!"
	done

SafariZoneFuchsiaGateBetaFreeAdmissionText:
	text "The PAL PARK is"
	line "free to come in."

	para "Since these aren't"
	line "your #MON you"

	para "will still have to"
	line "catch them like"
	cont "normal though!"
	done
