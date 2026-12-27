BattleTower3F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, BattleTower3FCardKeyShutterCallback

BattleTower3FCardKeyShutterCallback:
	checkevent EVENT_USED_THE_CARD_KEY_IN_THE_RADIO_TOWER
	iftrue BattleTower3FCardKeyShutterCallback_Change
	endcallback

BattleTower3FCardKeyShutterCallback_Change:
	changeblock 14, 2, 42
	changeblock 14, 4, 1
	endcallback

BattleTower3FSuperNerdScript:
	jumptextfaceplayer BattleTower3FSuperNerdText

BattleTower3FGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue BattleTower3FGymGuideScript_NoRockets
	writetext BattleTower3FGymGuideText_Rockets
	waitbutton
	closetext
	end

BattleTower3FGymGuideScript_NoRockets:
	writetext BattleTower3FGymGuideText
	waitbutton
	closetext
	end

BattleTower3FCooltrainerFScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SUNNY_DAY_FROM_RADIO_TOWER
	iftrue BattleTower3FAlreadyGotSunnyDayScript
	writetext BattleTower3FCooltrainerFYoureMyHeroText
	promptbutton
	verbosegiveitem TM_SUNNY_DAY
	iffalse BattleTower3FBagFullScript
	writetext BattleTower3FCooltrainerFItsSunnyDayText
	waitbutton
	closetext
	setevent EVENT_GOT_SUNNY_DAY_FROM_RADIO_TOWER
	end

BattleTower3FAlreadyGotSunnyDayScript:
	writetext BattleTower3FCooltrainerFYouWereMarvelousText
	waitbutton
	closetext
	end

BattleTower3FBagFullScript:
	closetext
	end

	promptbutton
	verbosegiveitem TM_SUNNY_DAY
	iffalse BattleTower3FCooltrainerFScript_NoRoom
	writetext BattleTower3FCooltrainerFItsSunnyDayText
	waitbutton
	closetext
	setevent EVENT_GOT_SUNNY_DAY_FROM_RADIO_TOWER
	end
	writetext BattleTower3FCooltrainerFYouWereMarvelousText
	waitbutton

BattleTower3FCooltrainerFScript_NoRoom:
	closetext
	end

TrainerGruntM7:
	trainer GRUNTM, GRUNTM_7, EVENT_BEAT_ROCKET_GRUNTM_7, GruntM7SeenText, GruntM7BeatenText, 0, TrainerGruntM7Script

TrainerGruntM7Script:
	endifjustbattled
	opentext
	writetext GruntM7AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntM8:
	trainer GRUNTM, GRUNTM_8, EVENT_BEAT_ROCKET_GRUNTM_8, GruntM8SeenText, GruntM8BeatenText, 0, TrainerGruntM8Script

TrainerGruntM8Script:
	endifjustbattled
	opentext
	writetext GruntM8AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntM9:
	trainer GRUNTM, GRUNTM_9, EVENT_BEAT_ROCKET_GRUNTM_9, GruntM9SeenText, GruntM9BeatenText, 0, TrainerGruntM9Script

TrainerGruntM9Script:
	endifjustbattled
	opentext
	writetext GruntM9AfterBattleText
	waitbutton
	closetext
	end

TrainerScientistMarc:
	trainer SCIENTIST, MARC, EVENT_BEAT_SCIENTIST_MARC, ScientistMarcSeenText, ScientistMarcBeatenText, 0, TrainerScientistMarcScript

TrainerScientistMarcScript:
	endifjustbattled
	opentext
	writetext ScientistMarcAfterBattleText
	waitbutton
	closetext
	end

CardKeySlotScript:
	opentext
	writetext BattleTower3FCardKeySlotText
	waitbutton
	checkevent EVENT_USED_THE_CARD_KEY_IN_THE_RADIO_TOWER
	iftrue CardKeySlotScript_UsedCardKey
	checkitem CARD_KEY
	iftrue CardKeySlotScript_HaveCardKey

CardKeySlotScript_UsedCardKey:
	closetext
	end

CardKeySlotScript_HaveCardKey:
	writetext InsertedTheCardKeyText
	waitbutton
	setevent EVENT_USED_THE_CARD_KEY_IN_THE_RADIO_TOWER
	playsound SFX_ENTER_DOOR
	changeblock 14, 2, 42
	changeblock 14, 4, 1
	refreshmap
	closetext
	waitsfx
	end

	jumptext BattleTower3FPersonnelSignText
	jumptext BattleTower3FPokemonMusicSignText

BattleTower3FSuperNerdText:
	text "These PRACTICE"
	line "BATTLE MACHINES"
	cont "are pretty cool."

	para "I hear some dude"
	line "named DR. MASON"
	cont "invented them!"
	done

BattleTower3FGymGuideText_Rockets:
	text "To trainers, #-"
	line "MON are their"
	cont "beloved partners."

	para "It's terrible how"
	line "TEAM ROCKET is"

	para "trying to control"
	line "#MON."
	done

BattleTower3FGymGuideText:
	text "Certain #MON"
	line "come out only at"
	cont "certain times of"
	cont "day. "

	para "I have to train"
	line "around the clock"
	cont "to catch 'em all!"
	done

BattleTower3FCooltrainerFPleaseSaveDirectorText:
	text "The TEAM ROCKET"
	line "boss has locked"
	cont "himself in. "

	para "But the CHAIRMAN"
	line "can open it."

	para "He's up on the"
	line "top floor. "

	para "Please save him!"
	done

BattleTower3FCooltrainerFIsDirectorSafeText:
	text "Is the CHAIRMAN"
	line "safe?"
	done

BattleTower3FCooltrainerFYoureMyHeroText:
	text "Ever wish you"
	line "could change the"

	para "weather so that it"
	line "wasn't cold?"
	done

BattleTower3FCooltrainerFItsSunnyDayText:
	text "It's SUNNY DAY."
	line "It powers up fire-"
	cont "type moves for a"
	cont "while."
	done

BattleTower3FCooltrainerFYouWereMarvelousText:
	text "You were simply"
	line "marvelous!"
	done

GruntM7SeenText:
	text "I've been given"
	line "strict orders."

	para "I'm to crush any-"
	line "one who challenges"
	cont "TEAM ROCKET!"
	done

GruntM7BeatenText:
	text "What?!"
	done

GruntM7AfterBattleText:
	text "I failed in my"
	line "duties…"

	para "I'll be docked pay"
	line "for this…"
	done

GruntM8SeenText:
	text "It feels great"
	line "ordering #MON"
	cont "to commit crimes."
	done

GruntM8BeatenText:
	text "You're kidding!"
	done

GruntM8AfterBattleText:
	text "I feel lousy over"
	line "losing!"

	para "Darn it! I hate"
	line "useless #MON!"
	done

GruntM9SeenText:
	text "How did the shut-"
	line "ter open? Did you"

	para "have something to"
	line "do with this?"
	done

GruntM9BeatenText:
	text "I'm done for!"
	done

GruntM9AfterBattleText:
	text "What?! You made it"
	line "past our men in"
	cont "the STORE ROOM?"

	para "How could you? "
	done

ScientistMarcSeenText:
	text "An unknown child"
	line "wandering here?"

	para "Who are you?"
	done

ScientistMarcBeatenText:
	text "Tch! I took you"
	line "too lightly!"
	done

ScientistMarcAfterBattleText:
	text "I can steal all"
	line "the #MON I need"
	cont "out here!"

	para "Trainers keep on"
	line "comin!"
	done

BattleTower3FCardKeySlotText:
	text "It's the CARD KEY"
	line "slot."
	done

InsertedTheCardKeyText:
	text "<PLAYER> inserted"
	line "the CARD KEY."
	done

BattleTower3FPersonnelSignText:
	text "2F LOUNGE   "
	done

BattleTower3FPokemonMusicSignText:
	text "Enjoy slacking "
	line "with #MON! "
	done

BattleTower3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 3, 0, BATTLE_TOWER_2F, 3
	warp_event 1, 0, BATTLE_TOWER_4F, 2
	warp_event 20, 0, BATTLE_TOWER_4F, 4

	def_coord_events

	def_bg_events
	bg_event 6, 1, BGEVENT_READ, BattleTowerScientistMachineScript
	bg_event 10, 1, BGEVENT_READ, BattleTowerRocketMachineScript
	bg_event 21, 1, BGEVENT_UP, CardKeySlotScript

	def_object_events
	object_event 7, 2, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, BattleTower3FSuperNerdScript, -1
	object_event  3,  4, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BattleTower3FGymGuideScript, -1
	object_event 11,  3, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, BattleTower3FCooltrainerFScript, -1
	object_event 23, 2, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGruntM7, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 23, 3, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM8, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 23, 4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM9, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 23, 5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 5, TrainerScientistMarc, EVENT_RADIO_TOWER_ROCKET_TAKEOVER

BattleTowerScientistMachineScript:
	opentext
	checkflag ENGINE_RISINGBADGE
	iffalse BattleTowerPracticeMachineLockedScript
	checkitem COIN_CASE
	iffalse BattleTowerPracticeMachineLockedScript
	writetext BattleTowerPracticePromptText
	yesorno
	iffalse BattleTowerDeclinePracticeScript
	winlosstext BattleTowerPracticeWinText, BattleTowerPracticeLossText
	loadtrainer SCIENTIST, SCIENTIST_SIM
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	iffalse BattleTowerAwardCoinsScript
	special HealParty
	reloadmap
	end

BattleTowerPracticeMachineLockedScript:
	writetext BattleTowerPracticeMachineText
	waitbutton
	closetext
	end

BattleTowerDeclinePracticeScript:
	closetext
	end

BattleTowerAwardCoinsScript:
	special HealParty
	opentext
	writetext BattleTowerReceivedCoinsText
	givecoins 10
	waitbutton
	reloadmap
	end

BattleTowerReceivedCoinsText:
	text "Received 10 coins!"
	done

BattleTowerPracticeMachineText:
	text "It's a Practice"
	line "Battle Machine!"
	done

BattleTowerPracticePromptText:
	text "It's a Practice"
	line "Battle Machine!"

	para "Want to have a"
	line "Practice Battle?"
	done

BattleTowerPracticeWinText:
	text "Congratulations on"
	line "winning a Practice"
	cont "Battle!"
	done

BattleTowerPracticeLossText:
	text "Better luck next"
	line "time! Please play"
	cont "again."
	done

BattleTowerRocketMachineScript:
	opentext
	checkflag ENGINE_RISINGBADGE
	iffalse BattleTowerPracticeMachineLockedScript
	checkitem COIN_CASE
	iffalse BattleTowerPracticeMachineLockedScript
	writetext BattleTowerPracticePromptText
	yesorno
	iffalse BattleTowerDeclinePracticeScript
	winlosstext BattleTowerPracticeWinText, BattleTowerPracticeLossText
	loadtrainer GRUNTF, GRUNTF_SIM
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	iffalse BattleTowerAwardCoinsScript
	special HealParty
	reloadmap
	end
