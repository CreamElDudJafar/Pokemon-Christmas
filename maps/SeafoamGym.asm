	object_const_def
	const SEAFOAMGYM_BLAINE
	const SEAFOAMGYM_GYM_GUIDE
	const SEAFOAMGYM_SCIENTIST
	const SEAFOAMGYM_SCIENTIST2
	const SEAFOAMGYM_COOLTRAINER_M
	const SEAFOAMGYM_COOLTRAINER_M2
	const SEAFOAMGYM_SCIENTIST3

SeafoamGym_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, SeafoamGymCheckQuizDoorsScript

SeafoamGymBlaineScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue SeafoamGymBlaineScript_FightDone
	writetext BlaineIntroText
	waitbutton
	closetext
	winlosstext BlaineWinLossText, 0
	loadtrainer BLAINE, BLAINE1
	startbattle
	iftrue SeafoamGymBlaineScript_ReturnAfterBattle
	appear SEAFOAMGYM_GYM_GUIDE

SeafoamGymBlaineScript_ReturnAfterBattle:
	reloadmapafterbattle
	setevent EVENT_BEAT_BLAINE
	opentext
	writetext ReceivedVolcanoBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_VOLCANOBADGE
	writetext BlaineAfterBattleText
	waitbutton
	closetext
	end

SeafoamGymBlaineScript_FightDone:
	writetext BlaineFightDoneText
	waitbutton
	closetext
	end

SeafoamGymGuideScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue SeafoamGymGuideScript_TalkedToSeafoamGymGuideScript
	writetext SeafoamGymGuideWinText
	waitbutton
	closetext
	end

SeafoamGymGuideScript_TalkedToSeafoamGymGuideScript:
	writetext SeafoamGymGuideWinText2
	waitbutton
	closetext
	end

BlaineIntroText:
	text "BLAINE: So, how do"
	line "ya like my new GYM"
	cont "kid?"

	para "It feels just like"
	line "the old days!"

	para "Well, you wouldn't"
	line "know about that."

	para "Anyway, you didn't"
	line "come here to hear"
	cont "me talk, did you?"

	para "You came to battle"
	line "didn't you?"

	para "Ha! You'd better"
	line "have BURN HEAL!"
	done

BlaineWinLossText:
	text "BLAINE: Awesome."
	line "I've burned out…"

	para "You've earned"
	line "VOLCANOBADGE!"
	done

ReceivedVolcanoBadgeText:
	text "<PLAYER> received"
	line "VOLCANOBADGE."
	done

BlaineAfterBattleText:
	text "BLAINE: Sure, I"
	line "lost this time."

	para "But I'll be ready"
	line "the next time a"

	para "challenger from"
	line "JOHTO shows up!"
	done

BlaineFightDoneText:
	text "BLAINE: My fire"
	line "#MON will be"

	para "even stronger."
	line "Just you watch!"
	done

SeafoamGymGuideWinText:
	text "Hey there, champ!"

	para "You can either"
	line "face the trainers"

	para "or answer quiz"
	line "questions to open"
	cont "the doors."

	para "But either way, be"
	line "ready."

	para "BLAINE's FIRE"
	line "#MON are no"
	cont "joke."

	para "Good luck, champ!"
	done

SeafoamGymGuideWinText2:
	text "Way to go, champ!"

	para "You're well on"
	line "your way to being"

	para "the CHAMPION of"
	line "KANTO, not just"
	cont "JOHTO!"
	done

	text "999"
	done

SeafoamGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15, 17, CINNABAR_ISLAND, 2
	warp_event 16, 17, CINNABAR_ISLAND, 2

	def_coord_events

	def_bg_events
	bg_event 14, 15, BGEVENT_READ, SeafoamGymGymStatueScript
	bg_event 17, 15, BGEVENT_READ, SeafoamGymGymStatueScript
	bg_event 13, 7, BGEVENT_UP, SeafoamGymApricornQuizScript
	bg_event 7, 1, BGEVENT_UP, SeafoamGymTM28QuizScript
	bg_event 7, 7, BGEVENT_UP, SeafoamGymOldAmberQuizScript
	bg_event 1, 13, BGEVENT_UP, SeafoamGymZigzagoonQuizScript
	bg_event 1, 7, BGEVENT_UP, SeafoamGymStevenStoneQuizScript

	def_object_events
	object_event 4, 3, SPRITE_BLAINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SeafoamGymBlaineScript, -1
	object_event 18, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SeafoamGymGuideScript, -1
	object_event 4, 8, SPRITE_SCIENTIST, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SeafoamGymScientistChallengeScript, -1
	object_event 4, 14, SPRITE_SCIENTIST, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SeafoamGymSilphEmployeeScript, -1
	object_event 10, 8, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SeafoamGymOptionalBattleScript, -1
	object_event 10, 2, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SeafoamGymHeatedBattleScript, -1
	object_event 16, 8, SPRITE_SCIENTIST, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SeafoamGymFossilTrainerScript, -1

SeafoamGymGymStatueScript:
	jumptext SeafoamGymGymStatueText

SeafoamGymGymStatueText:
	text "CINNABAR ISLAND"
	line "GYM"

	para "LEADER: BLAINE"
	done

SeafoamGymApricornQuizScript:
	opentext
	checkevent EVENT_EXPLODING_TRAP_1
	iftrue SeafoamGymApricornDoorOpenScript
	writetext SeafoamGymQuizIntroText
	promptbutton
	writetext SeafoamGymApricornQuestionText
	yesorno
	iftrue SeafoamGymApricornWrongScript
	writetext SeafoamGymCorrectAnswerText
	waitbutton
	setevent EVENT_EXPLODING_TRAP_1
	playsound SFX_ENTER_DOOR
	changeblock 15, 7, 13
	reanchormap 0
	closetext
	end

SeafoamGymApricornWrongScript:
	playsound SFX_WRONG
	writetext SeafoamGymWrongAnswerText
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement SEAFOAMGYM_SCIENTIST3, SeafoamGymTrainerStepsLeftMovement
	waitsfx
	scall SeafoamGymFossilTrainerScript
	applymovement SEAFOAMGYM_SCIENTIST3, SeafoamGymTrainerReturnsMovement
	end

SeafoamGymApricornDoorOpenScript:
	writetext SeafoamGymDoorAlreadyOpenText
	waitbutton
	closetext
	end

SeafoamGymDoorAlreadyOpenText:
	text "The door is open"
	line "already!"
	done

SeafoamGymQuizIntroText:
	text "#MON Quiz!"

	para "Get it right and"
	line "move forward,"

	para "get it wrong and"
	line "face a trainer!"
	done

SeafoamGymApricornQuestionText:
	text "Do APRICORNS grow"
	line "during Winter?"
	done

SeafoamGymCorrectAnswerText:
	text "Correct!"
	done

SeafoamGymWrongAnswerText:
	text "Wrong!"
	done

SeafoamGymTrainerStepsLeftMovement:
	step LEFT
	step LEFT
	step_end

SeafoamGymTrainerReturnsMovement:
	step RIGHT
	step RIGHT
	turn_head DOWN
	step_end

SeafoamGymFossilTrainerScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue SeafoamGymFossilTrainerDefeatedScript
	checkevent EVENT_EXPLODING_TRAP_6
	iftrue SeafoamGymFossilTrainerDefeatedScript
	writetext SeafoamGymFormerLabWorkerText
	waitbutton
	loadtrainer SCIENTIST, SCIENTIST_JIM
	winlosstext SeafoamGymFossilTrainerBeatenText, 0
	startbattle
	reloadmapafterbattle
	setevent EVENT_EXPLODING_TRAP_6
	setevent EVENT_EXPLODING_TRAP_1
	playsound SFX_ENTER_DOOR
	changeblock 15, 7, 13
	reanchormap 0
	closetext
	end

SeafoamGymFossilTrainerDefeatedScript:
	writetext SeafoamGymFossilTrainerWonText
	waitbutton
	closetext
	end

SeafoamGymFormerLabWorkerText:
	text "I used to work in"
	line "the LAB here."

	para "You know, before"
	line "that whole"
	cont "volcano thing…"
	done

SeafoamGymFossilTrainerBeatenText:
	text "You made a fossil"
	line "out of me!"
	done

SeafoamGymFossilTrainerWonText:
	text "I'm not surprised"
	line "that I lost."

	para "I was never that"
	line "serious with"
	cont "battling."
	done

SeafoamGymFossilTrainerAfterBattleText:
	text "with"
	cont "battling."
	done

SeafoamGymTM28QuizScript:
	opentext
	checkevent EVENT_EXPLODING_TRAP_2
	iftrue SeafoamGymTM28DoorOpenScript
	writetext SeafoamGymTM28QuestionText
	yesorno
	iftrue SeafoamGymTM28WrongScript
	writetext SeafoamGymCorrectAnswerText
	waitbutton
	setevent EVENT_EXPLODING_TRAP_2
	playsound SFX_ENTER_DOOR
	changeblock 9, 7, 13
	reanchormap 0
	closetext
	end

SeafoamGymTM28WrongScript:
	playsound SFX_WRONG
	writetext SeafoamGymWrongAnswerText
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement SEAFOAMGYM_COOLTRAINER_M2, SeafoamGymTrainerStepsLeftMovement
	waitsfx
	scall SeafoamGymHeatedBattleScript
	applymovement SEAFOAMGYM_COOLTRAINER_M2, SeafoamGymTrainerReturnsMovement
	end

SeafoamGymTM28DoorOpenScript:
	writetext SeafoamGymDoorAlreadyOpenText
	waitbutton
	closetext
	end

SeafoamGymTM28QuestionText:
	text "Does TM28 contain"
	line "TOMBSTONER?"
	done

SeafoamGymHeatedBattleScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue SeafoamGymHeatedBattleAfterScript
	checkevent EVENT_EXPLODING_TRAP_7
	iftrue SeafoamGymHeatedBattleAfterScript
	writetext SeafoamGymHeatedBattleIntroText
	waitbutton
	loadtrainer GENTLEMAN, GENTLEMAN_HUGH
	winlosstext SeafoamGymHeatedBattleBeatenText, 0
	startbattle
	reloadmapafterbattle
	setevent EVENT_EXPLODING_TRAP_7
	setevent EVENT_EXPLODING_TRAP_2
	playsound SFX_ENTER_DOOR
	changeblock 9, 7, 13
	reanchormap 0
	closetext
	end

SeafoamGymHeatedBattleAfterScript:
	writetext SeafoamGymHeatedBattleAfterBattleText
	waitbutton
	closetext
	end

SeafoamGymHeatedBattleIntroText:
	text "Nothing like a"
	line "heated battle to"

	para "get your blood"
	line "pumping!"
	done

SeafoamGymHeatedBattleBeatenText:
	text "Oh, that's hot!"
	line "That's hot!"
	done

SeafoamGymHeatedBattleAfterBattleText:
	text "You sure are one"
	line "hot-shot trainer."
	done

SeafoamGymOldAmberQuizScript:
	opentext
	checkevent EVENT_EXPLODING_TRAP_3
	iftrue SeafoamGymOldAmberDoorOpenScript
	writetext SeafoamGymOldAmberQuestionText
	yesorno
	iffalse SeafoamGymOldAmberWrongScript
	writetext SeafoamGymCorrectAnswerText
	waitbutton
	setevent EVENT_EXPLODING_TRAP_3
	playsound SFX_ENTER_DOOR
	changeblock 9, 13, 13
	reanchormap 0
	closetext
	end

SeafoamGymOldAmberWrongScript:
	playsound SFX_WRONG
	writetext SeafoamGymWrongAnswerText
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement SEAFOAMGYM_COOLTRAINER_M, SeafoamGymTrainerStepsLeftMovement
	waitsfx
	scall SeafoamGymOptionalBattleScript
	applymovement SEAFOAMGYM_COOLTRAINER_M, SeafoamGymTrainerReturnsMovement
	end

SeafoamGymOldAmberDoorOpenScript:
	writetext SeafoamGymDoorAlreadyOpenText
	waitbutton
	closetext
	end

SeafoamGymOldAmberQuestionText:
	text "Does OLD AMBER"
	line "become AERODACTYL"
	cont "when revived?"
	done

SeafoamGymOptionalBattleScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue SeafoamGymOptionalBattleAfterScript
	checkevent EVENT_EXPLODING_TRAP_8
	iftrue SeafoamGymOptionalBattleAfterScript
	writetext SeafoamGymOptionalBattleIntroText
	waitbutton
	loadtrainer GENTLEMAN, GENTLEMAN_GRANT
	winlosstext SeafoamGymOptionalBattleBeatenText, 0
	startbattle
	reloadmapafterbattle
	setevent EVENT_EXPLODING_TRAP_8
	setevent EVENT_EXPLODING_TRAP_3
	playsound SFX_ENTER_DOOR
	changeblock 9, 13, 13
	reanchormap 0
	closetext
	end

SeafoamGymOptionalBattleAfterScript:
	writetext SeafoamGymOptionalBattleAfterBattleText
	waitbutton
	closetext
	end

SeafoamGymOptionalBattleIntroText:
	text "You don't have to"
	line "battle us if you"

	para "get the questions"
	line "right."
	done

SeafoamGymOptionalBattleBeatenText:
	text "Still love a"
	line "battle, though."
	done

SeafoamGymOptionalBattleAfterBattleText:
	text "Go on ahead, kid."
	done

SeafoamGymZigzagoonQuizScript:
	opentext
	checkevent EVENT_EXPLODING_TRAP_4
	iftrue SeafoamGymZigzagoonDoorOpenScript
	writetext SeafoamGymZigzagoonQuestionText
	yesorno
	iffalse SeafoamGymZigzagoonWrongScript
	writetext SeafoamGymCorrectAnswerText
	waitbutton
	setevent EVENT_EXPLODING_TRAP_4
	playsound SFX_ENTER_DOOR
	changeblock 3, 13, 13
	reanchormap 0
	closetext
	end

SeafoamGymZigzagoonWrongScript:
	playsound SFX_WRONG
	writetext SeafoamGymWrongAnswerText
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement SEAFOAMGYM_SCIENTIST2, SeafoamGymTrainerStepsLeftMovement
	waitsfx
	scall SeafoamGymSilphEmployeeScript
	applymovement SEAFOAMGYM_SCIENTIST2, SeafoamGymTrainerReturnsMovement
	end

SeafoamGymZigzagoonDoorOpenScript:
	writetext SeafoamGymDoorAlreadyOpenText
	waitbutton
	closetext
	end

SeafoamGymZigzagoonQuestionText:
	text "ZIGZAGOONS love to"
	line "PICKUP random"
	cont "items."

	para "Can they find"
	line "NUGGETS using this"
	cont "ability?"
	done

SeafoamGymSilphEmployeeScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue SeafoamGymSilphEmployeeAfterScript
	checkevent EVENT_EXPLODING_TRAP_9
	iftrue SeafoamGymSilphEmployeeAfterScript
	writetext SeafoamGymSilphEmployeeIntroText
	waitbutton
	loadtrainer SCIENTIST, SCIENTIST_TED
	winlosstext SeafoamGymSilphEmployeeBeatenText, 0
	startbattle
	reloadmapafterbattle
	setevent EVENT_EXPLODING_TRAP_9
	setevent EVENT_EXPLODING_TRAP_4
	playsound SFX_ENTER_DOOR
	changeblock 3, 13, 13
	reanchormap 0
	closetext
	end

SeafoamGymSilphEmployeeAfterScript:
	writetext SeafoamGymBurnedOutText
	waitbutton
	closetext
	end

SeafoamGymSilphEmployeeIntroText:
	text "I used to work for"
	line "SILPH CO."

	para "Really! I helped"
	line "develop the MASTER"
	cont "BALL!"
	done

SeafoamGymSilphEmployeeBeatenText:
	text "Maybe I should've"
	line "developed a better"
	cont "training method."
	done

SeafoamGymBurnedOutText:
	text "I burned out…"
	done

SeafoamGymStevenStoneQuizScript:
	opentext
	checkevent EVENT_EXPLODING_TRAP_5
	iftrue SeafoamGymStevenStoneDoorOpenScript
	writetext SeafoamGymStevenStoneQuestionText
	yesorno
	iftrue SeafoamGymStevenStoneWrongScript
	writetext SeafoamGymCorrectAnswerText
	waitbutton
	setevent EVENT_EXPLODING_TRAP_5
	playsound SFX_ENTER_DOOR
	changeblock 3, 7, 13
	reanchormap 0
	closetext
	end

SeafoamGymStevenStoneWrongScript:
	playsound SFX_WRONG
	writetext SeafoamGymWrongAnswerText
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement SEAFOAMGYM_SCIENTIST, SeafoamGymTrainerStepsLeftMovement
	waitsfx
	scall SeafoamGymScientistChallengeScript
	applymovement SEAFOAMGYM_SCIENTIST, SeafoamGymTrainerReturnsMovement
	end

SeafoamGymStevenStoneDoorOpenScript:
	writetext SeafoamGymDoorAlreadyOpenText
	waitbutton
	closetext
	end

SeafoamGymStevenStoneQuestionText:
	text "Is STEVEN STONE"
	line "the LEADER of the"
	cont "VIRIDIAN CITY GYM?"
	done

SeafoamGymScientistChallengeScript:
	faceplayer
	opentext
	checkflag ENGINE_VOLCANOBADGE
	iftrue SeafoamGymScientistAfterScript
	checkevent EVENT_EXPLODING_TRAP_10
	iftrue SeafoamGymScientistAfterScript
	writetext SeafoamGymScientistChallengeText
	waitbutton
	loadtrainer SCIENTIST, SCIENTIST_DWIGHT
	winlosstext SeafoamGymScientistBeatenText, 0
	startbattle
	reloadmapafterbattle
	setevent EVENT_EXPLODING_TRAP_10
	setevent EVENT_EXPLODING_TRAP_5
	playsound SFX_ENTER_DOOR
	changeblock 3, 7, 13
	reanchormap 0
	closetext
	end

SeafoamGymScientistAfterScript:
	writetext SeafoamGymScientistAfterBattleText
	waitbutton
	closetext
	end

SeafoamGymScientistChallengeText:
	text "You're going to"
	line "beat me? False."

	para "I have the better"
	line "strategy and"
	cont "#MON."
	done

SeafoamGymScientistBeatenText:
	text "You blinded me"
	line "with science."
	done

SeafoamGymScientistAfterBattleText:
	text "I must have made a"
	line "miscalculation."
	done

SeafoamGymCheckQuizDoorsScript:
	scall SeafoamGymCheckApricornDoorScript
	scall SeafoamGymCheckTM28DoorScript
	scall SeafoamGymCheckOldAmberDoorScript
	scall SeafoamGymCheckZigzagoonDoorScript
	scall SeafoamGymCheckStevenStoneDoorScript
	endcallback

SeafoamGymFinishDoorCheckScript:
	end

SeafoamGymCheckApricornDoorScript:
	checkevent EVENT_EXPLODING_TRAP_1
	iffalse SeafoamGymFinishDoorCheckScript
	changeblock 15, 7, 13
	end

SeafoamGymCheckTM28DoorScript:
	checkevent EVENT_EXPLODING_TRAP_2
	iffalse SeafoamGymFinishDoorCheckScript
	changeblock 9, 7, 13
	end

SeafoamGymCheckOldAmberDoorScript:
	checkevent EVENT_EXPLODING_TRAP_3
	iffalse SeafoamGymFinishDoorCheckScript
	changeblock 9, 13, 13
	end

SeafoamGymCheckZigzagoonDoorScript:
	checkevent EVENT_EXPLODING_TRAP_4
	iffalse SeafoamGymFinishDoorCheckScript
	changeblock 3, 13, 13
	end

SeafoamGymCheckStevenStoneDoorScript:
	checkevent EVENT_EXPLODING_TRAP_5
	iffalse SeafoamGymFinishDoorCheckScript
	changeblock 3, 7, 13
	end
