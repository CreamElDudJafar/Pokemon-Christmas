BattleTower4F_MapScripts:
	def_scene_scripts

	def_callbacks

BattleTower4FFisherScript:
	jumptextfaceplayer BattleTower4FFisherText

BattleTower4FDJMaryScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_PINK_BOW_FROM_MARY
	iftrue BattleTower4FDJMaryScript_GotPinkBow
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue BattleTower4FDJMaryScript_ClearedRockets
	writetext BattleTower4FDJMaryText
	waitbutton
	closetext
	end

BattleTower4FDJMaryScript_ClearedRockets:
	writetext BattleTower4FDJMaryText_ClearedRockets
	promptbutton
	verbosegiveitem PINK_BOW, 1
	iffalse BattleTower4FDJMaryScript_NoRoom
	writetext BattleTower4FDJMaryText_GivePinkBow
	waitbutton
	closetext
	setevent EVENT_GOT_PINK_BOW_FROM_MARY
	end

BattleTower4FDJMaryScript_GotPinkBow:
	writetext BattleTower4FDJMaryText_After
	waitbutton

BattleTower4FDJMaryScript_NoRoom:
	closetext
	end

RadioTowerMeowth:
	opentext
	writetext RadioTowerMeowthText
	cry MEOWTH
	waitbutton
	closetext
	end

TrainerGruntM10:
	trainer GRUNTM, GRUNTM_10, EVENT_BEAT_ROCKET_GRUNTM_10, GruntM10SeenText, GruntM10BeatenText, 0, TrainerGruntM10Script

TrainerGruntM10Script:
	endifjustbattled
	opentext
	writetext GruntM10AfterBattleText
	waitbutton
	closetext
	end

TrainerExecutiveM2:
	trainer EXECUTIVEM, EXECUTIVEM_2, EVENT_BEAT_ROCKET_EXECUTIVEM_2, Executivem2SeenText, Executivem2BeatenText, 0, TrainerExecutiveM2Script

TrainerExecutiveM2Script:
	endifjustbattled
	opentext
	writetext Executivem2AfterBattleText
	waitbutton
	closetext
	end

	trainer GRUNTF, GRUNTF_4, EVENT_BEAT_ROCKET_GRUNTF_4, GruntF4SeenText, GruntF4BeatenText, 0, TrainerGruntF4_Script

TrainerGruntF4_Script:
	endifjustbattled
	opentext
	writetext GruntF4AfterBattleText
	waitbutton
	closetext
	end

TrainerScientistRich:
	trainer SCIENTIST, RICH, EVENT_BEAT_SCIENTIST_RICH, ScientistRichSeenText, ScientistRichBeatenText, 0, TrainerScientistRichScript

TrainerScientistRichScript:
	endifjustbattled
	opentext
	writetext ScientistRichAfterBattleText
	waitbutton
	closetext
	end

	jumptext BattleTower4FProductionSignText
	jumptext BattleTower4FStudio2SignText

BattleTower4FFisherText:
	text "You know, down on"
	line "SOUTH ISLE it's"
	cont "summer time! "

	para "That's just so"
	line "crazy to me, you"
	cont "know? "
	done

BattleTower4FDJMaryText:
	text "AALIYAH: I wish"
	line "the tower was"
	cont "open already."

	para "How long must I"
	line "wait?"
	done

BattleTower4FDJMaryText_ClearedRockets:
	text "AALIYAH: You're "
	line "amazing! "

	para "Will you please"
	line "take this as my"
	cont "thanks? "
	done

BattleTower4FDJMaryText_GivePinkBow:
	text "AALIYAH: It's just"
	line "great for #MON "

	para "with normal-type "
	line "moves. "
	done

BattleTower4FDJMaryText_After:
	text "AALIYAH: Follow me"
	line "on TWITTER! "

	para "Oh, you don't have"
	line "one?  "
	done

RadioTowerMeowthText:
	text "MEOWTH: Meowth…"
	done

GruntM10SeenText:
	text "You plan to rescue"
	line "the CHAIRMAN?"

	para "That won't be pos-"
	line "sible because I'm"
	cont "going to beat you!"
	done

GruntM10BeatenText:
	text "No! Unbelievable!"
	done

GruntM10AfterBattleText:
	text "I don't believe"
	line "it! I was beaten!"
	done

Executivem2SeenText:
	text "Stop! I'm known as"
	line "the TEAM ROCKET"
	cont "fortress!"

	para "You're not taking"
	line "another step!"
	done

Executivem2BeatenText:
	text "The fortress came"
	line "down!"
	done

Executivem2AfterBattleText:
	text "You've earned my"
	line "respect, so here's"
	cont "some advice."

	para "It's not too late."
	line "You can still turn"
	cont "back."
	done

GruntF4SeenText:
	text "Don't I think"
	line "#MON are cute?"

	para "I'll think my"
	line "#MON are cute--"

	para "after they beat"
	line "yours!"
	done

GruntF4BeatenText:
	text "Oh, no! They're so"
	line "useless!"
	done

GruntF4AfterBattleText:
	text "I love my"
	line "beautiful self!"

	para "Who cares about"
	line "#MON?"
	done

ScientistRichSeenText:
	text "This is legit."

	para "This BATTLE TOWER"
	line "will fulfill our"
	cont "grand design."
	done

ScientistRichBeatenText:
	text "Hmmm…"

	para "All grand plans"
	line "come with snags."
	done

ScientistRichAfterBattleText:
	text "Do you honestly"
	line "believe you can"
	cont "stop TEAM ROCKET?"
	done

BattleTower4FProductionSignText:
	text "3F LOUNGE    "
	done

BattleTower4FStudio2SignText:
	text "3F LOUNGE  "
	done

BattleTower4F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 3, 0, BATTLE_TOWER_5F, 1
	warp_event 1, 0, BATTLE_TOWER_3F, 2
	warp_event 20, 0, BATTLE_TOWER_5F, 2
	warp_event 22, 0, BATTLE_TOWER_3F, 3

	def_coord_events

	def_bg_events
	bg_event 6, 1, BGEVENT_READ, BattleTower4FFalknerPracticeMachineScript
	bg_event 10, 1, BGEVENT_READ, BattleTower4FLeafPracticeMachineScript

	def_object_events
	object_event 8, 5, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BattleTower4FFisherScript, -1
	object_event 3, 4, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, BattleTower4FDJMaryScript, -1
	object_event 2, 4, SPRITE_GROWLITHE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RadioTowerMeowth, -1
	object_event 23, 5, SPRITE_ROCKET, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM10, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 23, 3, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 2, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerExecutiveM2, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 3, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FBlackBelt1Script, -1
	object_event 23, 4, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerScientistRich, EVENT_RADIO_TOWER_ROCKET_TAKEOVER

BattleTower4FFalknerPracticeMachineScript:
	opentext
	checkflag ENGINE_RISINGBADGE
	iffalse BattleTowerPracticeMachineLockedScript
	checkitem COIN_CASE
	iffalse BattleTowerPracticeMachineLockedScript
	writetext BattleTowerPracticePromptText
	yesorno
	iffalse BattleTowerDeclinePracticeScript
	winlosstext BattleTowerPracticeWinText, BattleTowerPracticeLossText
	loadtrainer FALKNER, FALKNER_SIM
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	iffalse BattleTowerAwardCoinsScript
	special HealParty
	reloadmap
	end

BattleTower4FLeafPracticeMachineScript:
	opentext
	checkflag ENGINE_RISINGBADGE
	iffalse BattleTowerPracticeMachineLockedScript
	checkitem COIN_CASE
	iffalse BattleTowerPracticeMachineLockedScript
	writetext BattleTowerPracticePromptText
	yesorno
	iffalse BattleTowerDeclinePracticeScript
	winlosstext BattleTowerPracticeWinText, BattleTowerPracticeLossText
	loadtrainer LEAF, LEAF_SIM
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	iffalse BattleTowerAwardCoinsScript
	special HealParty
	reloadmap
	end
