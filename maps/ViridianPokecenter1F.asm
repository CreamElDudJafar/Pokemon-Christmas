	object_const_def
	const VIRIDIANPOKECENTER1F_NURSE
	const VIRIDIANPOKECENTER1F_COOLTRAINER_M
	const VIRIDIANPOKECENTER1F_COOLTRAINER_F
	const VIRIDIANPOKECENTER1F_BUG_CATCHER

ViridianPokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks

ViridianPokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

ViridianPokecenter1FCooltrainerMScript:
	faceplayer
	opentext
	checkevent EVENT_GIOVANNI_IN_CINNABAR
	iftrue ViridianPokecenter1FCooltrainerMScript_GiovanniReturned
	writetext ViridianPokecenter1FCooltrainerMText
	waitbutton
	closetext
	end

ViridianPokecenter1FCooltrainerMScript_GiovanniReturned:
	writetext ViridianPokecenter1FCooltrainerMText_GiovanniReturned
	waitbutton
	closetext
	end

ViridianPokecenter1FCooltrainerFScript:
	jumptextfaceplayer ViridianPokecenter1FCooltrainerFText

ViridianPokecenter1FBugCatcherScript:
	jumptextfaceplayer ViridianPokecenter1FBugCatcherText

ViridianPokecenter1FCooltrainerMText:
	text "#MON learn more"
	line "moves as they get"
	cont "older."

	para "But newer isn't"
	line "always better!"
	done

ViridianPokecenter1FCooltrainerMText_GiovanniReturned:
	text "When facing a GYM "
	line "LEADER, always try"
	cont "to have a type "
	cont "advantage. "

	para "A type advantage "
	line "will often help "
	cont "you out a lot! "
	done

ViridianPokecenter1FCooltrainerFText:
	text "I heard that the"
	line "GYM in CINNABAR is"
	cont "was rebuilt."

	para "BLAINE must have"
	line "been really busy"
	cont "lately! "
	done

ViridianPokecenter1FBugCatcherText:
	text "My favourite"
	line "#MON is MEW!"

	para "I want one!"
	done

ViridianPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 5, 7, VIRIDIAN_CITY, 5
	warp_event 6, 7, VIRIDIAN_CITY, 5
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianPokecenter1FNurseScript, -1
	object_event 11, 5, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ViridianPokecenter1FCooltrainerMScript, -1
	object_event 1, 4, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianPokecenter1FCooltrainerFScript, -1
	object_event 9, 4, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ViridianPokecenter1FBugCatcherScript, -1
