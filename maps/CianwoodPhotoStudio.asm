	object_const_def
	const CIANWOODPHOTOSTUDIO_FISHING_GURU

CianwoodPhotoStudio_MapScripts:
	def_scene_scripts

	def_callbacks

	faceplayer
	opentext
	writetext CianwoodPhotoStudioFishingGuruText_Question
	yesorno
	iffalse CianwoodPhotoStudioFishingGuruScript_Refused
	writetext CianwoodPhotoStudioFishingGuruText_Yes
	waitbutton
	special PhotoStudio
	waitbutton
	closetext
	end

CianwoodPhotoStudioFishingGuruScript_Refused:
	writetext CianwoodPhotoStudioFishingGuruText_No
	waitbutton
	closetext
	end

CianwoodPhotoStudioFishingGuruText_Question:
	text "You have magnifi-"
	line "cent #MON with"
	cont "you."

	para "How about a photo"
	line "for a souvenir?"
	done

CianwoodPhotoStudioFishingGuruText_Yes:
	text "OK! Big smile now!"
	done

CianwoodPhotoStudioFishingGuruText_No:
	text "Oh, that's too"
	line "bad. I thought it"

	para "would be a great"
	line "memento…"
	done

CianwoodPhotoStudio_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 5, 0, OLIVINE_CITY, 10
	warp_event 11, 7, CIANWOOD_CITY, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CianwoodPhotoStudioSailorScript, -1

CianwoodPhotoStudioSailPromptText:
	text "I'll soon set sail"
	line "for SOUTH ISLE."

	para "Will you be coming"
	line "aboard?"
	done

CianwoodPhotoStudioAllAboardText:
	text "Alright, all"
	line "aboard!"
	done

CianwoodPhotoStudioLighthouseDarkText:
	text "The LIGHTHOUSE"
	line "isn't shining!"

	para "Without its light,"
	line "I'm stuck in port."
	done

CianwoodPhotoStudioSailorScript:
	faceplayer
	opentext
	writetext CianwoodPhotoStudioSailPromptText
	promptbutton
	yesorno
	iffalse Route28PortDeclineVoyageScript
	writetext CianwoodPhotoStudioAllAboardText
	waitbutton
	closetext
	special ReloadSpritesNoPalettes
	pause 15
	warpfacing UP, ROUTE_28_PORT, 5, 3
	special FadeInFromBlack
	end
