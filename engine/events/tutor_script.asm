SECTION "Move Tutor Script", ROMX

TutorIncompatibleText:
	text "Lo siento, pero"
	line "tu @"
	text_ram wStringBuffer3
	text_start
	cont "no puede aprender"
	cont "@"
	text_ram wStringBuffer5
	text "!"
	done

TutorAlreadyKnowsText:
	text "I'm sorry, but"
	line "@"
	text_ram wStringBuffer3
	text_start
	cont "already knows"
	cont "@"
	text_ram wStringBuffer5
	text "."
	done

AttractTutorScript:
	faceplayer
	setval ATTRACT

MoveTutorScript:
	callasm GetTutorMoveName
	opentext
	writetext MoveTutorOfferText
	yesorno
	iffalse .Declined
	writetext MoveTutorCostText
	yesorno
	iffalse .Declined
	checkitem HEART_SCALE
	iffalse .NoHeartScale
	writetext MoveTutorChoosePokemonText
	promptbutton
	waitsfx
	special BillsGrandfather
	iffalse .Declined
	callasm CheckTutorCompatibility
	iffalse .Done
	callasm CheckAlreadyKnowsTutorMove
	iftrue .Done
	callasm FindEmptyTutorMoveSlot
	iftrue .ForgetMove
	playsound SFX_SLOT_MACHINE_START
	pause 48
	callasm TeachTutorMove
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	pause 10
	special FadeInFromBlack
	opentext
	writetext MoveTutorLearnedText
	takeitem HEART_SCALE, 1
	playsound SFX_1ST_PLACE
	special WaitSFX
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	promptbutton
	writetext MoveTutorGoodbyeText
	waitbutton
	closetext
	end

.Declined:
	writetext MoveTutorDeclinedText
	waitbutton
	closetext
	end

.NoHeartScale:
	writetext MoveTutorNoHeartScaleText
	waitbutton
	closetext
	end

.Done:
	waitbutton
	closetext
	end

.ForgetMove:
	writetext MoveTutorForgetText
	yesorno
	iffalse .StopLearning
	callasm LoadTutorMenuGFX
	for n, 2, 12
		disappear n
	endr
	callasm ChooseTutorMoveToForget
	callasm ReplaceTutorMove
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	for n, 2, 12
		appear n
	endr
	closetext
	faceplayer
	pause 10
	special FadeInFromBlack
	opentext
	writetext MoveTutorReplacedText
	takeitem HEART_SCALE, 1
	playsound SFX_1ST_PLACE
	special WaitSFX
	promptbutton
	writetext MoveTutorGoodbyeText
	waitbutton
	closetext
	end

.StopLearning:
	writetext MoveTutorStopText
	yesorno
	iffalse .ForgetMove
	writetext MoveTutorDeclinedText
	waitbutton
	closetext
	end

MoveTutorOfferText:
	text "Hello, I am a"
	line "MOVE TUTOR."
	para "Want me to teach"
	line "@"
	text_ram wStringBuffer5
	text " to"
	cont "one of your"
	cont "#MON?"
	done

MoveTutorDeclinedText:
	text "That's too bad."
	para "Come back if you"
	line "change your mind."
	done

MoveTutorChoosePokemonText:
	text "Choose a #MON!"
	done

MoveTutorNoHeartScaleText:
	text "I'm sorry, you"
	line "don't have a"
	cont "HEART SCALE…"
	done

MoveTutorCostText:
	text "It will cost you a"
	line "HEART SCALE for me"
	cont "to teach a skill."
	para "Is that ok?"
	done

MoveTutorCannotLearnText:
	text_ram wStringBuffer3
	text_start
	line "cannot learn"
	cont "@"
	text_ram wStringBuffer5
	text "!"
	done

MoveTutorGoodbyeText:
	text "Come back to see"
	line "me any time!"
	done

MoveTutorLearnedText:
	text_ram wStringBuffer3
	text_start
	line "learned"
	cont "@"
	text_ram wStringBuffer5
	text "!"
	done

MoveTutorReplacedText:
	text_ram wStringBuffer3
	text " forgot"
	line "@"
	text_ram wStringBuffer4
	text "."
	para "and…"
	para "@"
	text_ram wStringBuffer3
	text_start
	line "learned"
	cont "@"
	text_ram wStringBuffer5
	text "!"
	done

MoveTutorForgetText:
	text_ram wStringBuffer3
	text_start
	line "wants to learn"
	cont "@"
	text_ram wStringBuffer5
	text "."
	para "but @"
	text_ram wStringBuffer3
	text_start
	line "can't learn more"
	cont "than four moves."
	para "Forget a move to"
	line "make room for"
	cont "@"
	text_ram wStringBuffer5
	text "?"
	done

MoveTutorStopText:
	text "Stop learning"
	line "@"
	text_ram wStringBuffer5
	text "?"
	done

MoveTutorUnusedText:
	text "prender"
	line "@"
	text_ram wStringBuffer5
	text "?"
	done
