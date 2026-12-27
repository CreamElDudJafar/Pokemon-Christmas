	object_const_def
	const CELADONMANSION3F_RED
	const CELADONMANSION3F_BILL
	const CELADONMANSION3F_ROCKER
	const CELADONMANSION3F_YOUNGSTER

CeladonMansion3F_MapScripts:
	def_scene_scripts

	def_callbacks

GameFreakGameDesignerScript:
	jumptextfaceplayer GameFreakGameDesignerText

	writetext GameFreakGameDesignerText
	readvar VAR_DEXCAUGHT
	ifgreater NUM_POKEMON - 2 - 1, GameFreakGameDesignerScript_CompletedPokedex
	waitbutton
	closetext
	end

GameFreakGameDesignerScript_CompletedPokedex:
	promptbutton
	writetext GameFreakGameDesignerCompletedPokedexText
	playsound SFX_DEX_FANFARE_230_PLUS
	waitsfx
	writetext GameFreakGameDesignerPauseForDiplomaText
	promptbutton
	special Diploma
	writetext GameFreakGameDesignerAfterDiplomaText
	waitbutton
	closetext
	setevent EVENT_ENABLE_DIPLOMA_PRINTING
	end

GameFreakGraphicArtistScript:
	faceplayer
	opentext
	checkevent EVENT_ENABLE_DIPLOMA_PRINTING
	iftrue .CanPrintDiploma
	writetext GameFreakGraphicArtistText
	waitbutton
	closetext
	end

.CanPrintDiploma:
	writetext GameFreakGraphicArtistPrintDiplomaText
	yesorno
	iffalse .Refused
	special PrintDiploma
	closetext
	end

.Refused:
	writetext GameFreakGraphicArtistRefusedText
	waitbutton
	closetext
	end

.CancelPrinting: ; unreferenced
	writetext GameFreakGraphicArtistErrorText
	waitbutton
	closetext
	end

GameFreakGraphicArtistErrorScript:
	jumptextfaceplayer GameFreakGraphicArtistErrorText

CeladonMansion3FDevRoomSign:
	jumptext CeladonMansion3FDevRoomSignText

CeladonMansion3FDrawing:
	jumptext CeladonMansion3FDrawingText

CeladonMansion3FGameProgramScript:
	jumptext CeladonMansion3FGameProgramText

GameFreakGameDesignerAfterDiplomaScript:
	jumptext GameFreakGameDesignerAfterDiplomaText

GameFreakGameDesignerText:
	text "Happy Christmas! "
	line "I'm MATEO! "

	para "I made this hack"
	line "as a Christmas"
	cont "present to you. "

	para "Enjoy! "
	done

GameFreakGameDesignerCompletedPokedexText:
	text "MIKSY91: Hi!"

	para "I'm working on my"
	line "hack, #MON"
	cont "DARK ENERGY now."
	done

GameFreakGameDesignerPauseForDiplomaText:
	text "…"
	done

GameFreakGameDesignerAfterDiplomaText:
	text "It's a huge mount-"
	line "ainous trail with"
	cont "trees everywhere."

	para "Oh look, a cozy-"
	line "looking cabin!"

	para "I wonder what it's"
	line "for?"
	done

GameFreakGraphicArtistText:
	text "I'm the GRAPHIC"
	line "ARTIST."

	para "I drew you!"
	done

GameFreakGraphicArtistPrintDiplomaText:
	text "CARTMIC: Hey man!"
	line "How's it going?"

	para "Believe it or not,"
	line "I am still working"
	cont "on #MON VIOLET!"

	para "I'm rather busy,"
	line "but I'll finish it"
	cont "eventually!"
	done

	text "!  "
	done

GameFreakGraphicArtistRefusedText:
	text "Give me a shout if"
	line "you want your"
	cont "DIPLOMA printed."
	done

GameFreakGraphicArtistErrorText:
	text "jwibagi: Mateo and"
	line "I have been help-"
	cont "ing each other"
	cont "with our hacks."

	para "But even still, I"
	line "don't think I can"
	cont "get a demo out in"
	cont "time!"
	done

CeladonMansion3FDevRoomSignText:
	text "TEAM MATEO"
	line "DEVELOPMENT ROOM"
	done

CeladonMansion3FDrawingText:
	text "A map of somewhere"
	line "in the CRION"
	cont "region! "
	done

CeladonMansion3FGameProgramText:
	text "Some hacking tools"
	line "are opened. "

	para "He must be working"
	line "on Dark Energy!"
	done

CeladonMansion3FReferenceMaterialText:
	text "Wow, this computer"
	line "really sucks! "

	para "It's been frozen "
	line "forever!  "
	done

CeladonMansion3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  0, CELADON_MANSION_ROOF, 1
	warp_event  1,  0, CELADON_MANSION_2F, 2
	warp_event  6,  0, CELADON_MANSION_2F, 3
	warp_event  7,  0, CELADON_MANSION_ROOF, 2

	def_coord_events

	def_bg_events
	bg_event 5, 9, BGEVENT_READ, CeladonMansion3FDevRoomSign
	bg_event  4,  3, BGEVENT_UP, CeladonMansion3FDrawing
	bg_event 1, 6, BGEVENT_UP, CeladonMansion3FGameProgramScript
	bg_event 1, 3, BGEVENT_UP, GameFreakGameDesignerAfterDiplomaScript

	def_object_events
	object_event 3, 6, SPRITE_RED, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_OW_BLUE, OBJECTTYPE_SCRIPT, 0, GameFreakGameDesignerScript, -1
	object_event 3, 4, SPRITE_BILL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeladonMansion3FCartmicScript, -1
	object_event 0, 7, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CeladonMansion3FMiksyScript, -1
	object_event 0, 4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 2, 0, -1, -1, PAL_OW_GREEN, OBJECTTYPE_SCRIPT, 0, GameFreakGraphicArtistErrorScript, -1

CeladonMansion3FMiksyScriptingText:
	text "Miksy91: I'm just"
	line "scripting one of"

	para "the most awesome"
	line "events introduced"

	para "in DARK ENERGY,"
	line "wanna take a look?"
	done

CeladonMansion3FMiksyDeclinedText:
	text "I guess you don't"
	line "want to hear spoi-"
	cont "lers, huh?"
	done

CeladonMansion3FCactusIntroductionText:
	text "Cactus: This is"
	line "it, we are finally"
	cont "here."

	para "Oscar: The head-"
	line "quarters of Team"
	cont "Darkness..."

	para "Ashlyn: You did"
	line "remember to bring"

	para "a whole #MON"
	line "team with us,"
	cont "right Cactus?"

	para "Cactus: Yeah,"
	line "they're all here."

	para "Oscar: Let's get"
	line "going then,"

	para "there's hardly any"
	line "time to lose."

	para "Cactus: So we've"
	line "got three differ-"
	cont "ent options to go"

	para "for; the front"
	line "door or one on the"

	para "left or right side"
	line "of the building."

	para "Ashlyn: I'd say,"
	line "let's split up!"

	para "Cactus: ?"

	para "Ashlyn: One of"
	line "them has to lead"

	para "to the top faster"
	line "than the other"
	cont "two."

	para "Cactus: I guess"
	line "you're right."

	para "I'll just give you"
	line "and Oscar two "
	cont "#MON each..."
	done

CeladonMansion3FMiksyExplainsText:
	text "Miksy91: And that"
	line "is how it looks in"
	cont "the game."

	para "I'll just have to"
	line "get the ASM"

	para "routine for the"
	line "team split ready"
	cont "and, all done!"
	done

CeladonMansion3FMiksyScript:
	faceplayer
	opentext
	writetext CeladonMansion3FMiksyScriptingText
	yesorno
	iffalse CeladonMansion3FMiksyDeclinedScript
	scall CeladonMansion3FCheckPlayerFacingScript
	turnobject PLAYER, UP
	turnobject CELADONMANSION3F_ROCKER, UP
	writetext CeladonMansion3FCactusIntroductionText
	waitbutton
	faceplayer
	writetext CeladonMansion3FMiksyExplainsText
	waitbutton
	closetext
	end

	closetext
	end

CeladonMansion3FMiksyDeclinedScript:
	writetext CeladonMansion3FMiksyDeclinedText
	waitbutton
	closetext
	end

CeladonMansion3FCheckPlayerFacingScript:
	readvar VAR_FACING
	ifequal UP, CeladonMansion3FCloseConversationScript
	end

CeladonMansion3FCloseConversationScript:
	closetext
	applymovement PLAYER, CeladonMansion3FPlayerStepsRightThenUpMovement
	opentext
	end

CeladonMansion3FPlayerStepsRightThenUpMovement:
	step RIGHT
	step UP
	step_end

CeladonMansion3FCartmicScript:
	faceplayer
	opentext
	random 4
	ifequal 1, CeladonMansion3FCartmicHistoryScript
	ifequal 2, CeladonMansion3FCartmicSurprisedScript
	ifequal 3, CeladonMansion3FComputerScript
	writetext CeladonMansion3FCartmicCrionQuestionText
	waitbutton
	closetext
	end

CeladonMansion3FCartmicHistoryScript:
	writetext CeladonMansion3FCartmicCrionHistoryText
	waitbutton
	closetext
	end

CeladonMansion3FCartmicSurprisedScript:
	writetext CeladonMansion3FCartmicSurprisedText
	waitbutton
	closetext
	end

CeladonMansion3FComputerScript:
	writetext PewterMuseumCartmicMemoriesText
	waitbutton
	closetext
	end

CeladonMansion3FCartmicCrionQuestionText:
	text "CARTMIC: Did you"
	line "know CRION was"

	para "once situated"
	line "North of KANTO?"
	done

CeladonMansion3FCartmicCrionHistoryText:
	text "CARTMIC: CRION"
	line "used to be a"
	cont "tropical island -"

	para "before it was"
	line "moved North of"
	cont "NALJO."
	done

CeladonMansion3FCartmicSurprisedText:
	text "CARTMIC: What you"
	line "say? #EDIT?"

	para "Legend says he was"
	line "the first to"

	para "insert new #MON"
	line "in a game."
	done
