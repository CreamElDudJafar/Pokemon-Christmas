CeladonMansion2F_MapScripts:
	def_scene_scripts

	def_callbacks

CeladonMansion2FComputer:
	jumptext CeladonMansion2FComputerText

CeladonMansion2FMeetingRoomSign:
	jumptext CeladonMansion2FMeetingRoomSignText

	jumpstd DifficultBookshelfScript

CeladonMansion2FComputerText:
	text "<PLAYER> turned on"
	line "the PC."

	para "…"

	para "Nevermind, it's"
	line "actually a MAC."

	para "This isn't of any"
	line "use to me as a"

	para "#MON TRAINER,"
	line "since all the"

	para "storage programs"
	line "are for PC."

	para "Might be cool if I"
	line "was a #MON"

	para "COORDINATOR or"
	line "something, though!"
	done

CeladonMansion2FMeetingRoomSignText:
	text "DAWN'S SUITE "
	line "(VACANT) "
	done

CeladonMansion2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  0, CELADON_MANSION_1F, 4
	warp_event  1,  0, CELADON_MANSION_3F, 2
	warp_event  6,  0, CELADON_MANSION_3F, 3
	warp_event  7,  0, CELADON_MANSION_1F, 5

	def_coord_events

	def_bg_events
	bg_event  0,  3, BGEVENT_READ, CeladonMansion2FComputer
	bg_event 5, 9, BGEVENT_READ, CeladonMansion2FMeetingRoomSign
	bg_event 5, 0, BGEVENT_READ, CeladonMansion2FDresserScript

	def_object_events

CeladonMansion2FCloseDresserScript:
	closetext
	end

CeladonMansion2FDresserPromptText:
	text "It's a dresser."

	para "Want to change"
	line "your outfit?"
	done

CeladonMansion2FGotDressedText:
	text "<PLAYER> got"
	line "dressed!"
	done

CeladonMansion2FDresserScript:
	opentext
	writetext CeladonMansion2FDresserPromptText
	yesorno
	iffalse CeladonMansion2FCloseDresserScript
	checkevent EVENT_BEAT_SWIMMERM_HAROLD
	iftrue CeladonMansion2FGetDressedScript
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	variablesprite SPRITE_JANINE_IMPERSONATOR, SPRITE_MEI
	variablesprite SPRITE_WEIRD_TREE, SPRITE_MEI_BIKE
	special LoadUsedSpritesGFX
	special FadeInFromBlack
	opentext
	writetext CeladonMansion2FGotDressedText
	waitbutton
	closetext
	setevent EVENT_BEAT_SWIMMERM_HAROLD
	end

CeladonMansion2FGetDressedScript:
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	variablesprite SPRITE_JANINE_IMPERSONATOR, SPRITE_CHRIS
	variablesprite SPRITE_WEIRD_TREE, SPRITE_CHRIS_BIKE
	special LoadUsedSpritesGFX
	special FadeInFromBlack
	opentext
	writetext CeladonMansion2FGotDressedText
	waitbutton
	closetext
	clearevent EVENT_BEAT_SWIMMERM_HAROLD
	end
