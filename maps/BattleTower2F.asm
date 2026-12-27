BattleTower2F_MapScripts:
	def_scene_scripts

	def_callbacks

	end
	jumptextfaceplayer BattleTower2FSuperNerdText

BattleTower2FTeacherScript:
	faceplayer
	opentext
	checkflag ENGINE_RISINGBADGE
	iftrue BattleTower2FTeacherScript_Rockets
	writetext BattleTower2FTeacherText
	waitbutton
	closetext
	end

BattleTower2FTeacherScript_Rockets:
	writetext BattleTower2FTeacherText_Rockets
	waitbutton
	closetext
	end

	opentext
	writetext RadioTowerJigglypuffText
	cry JIGGLYPUFF
	waitbutton
	closetext
	end

BattleTower2FBlackBelt1Script:
	jumptextfaceplayer BattleTower2FBlackBelt1Text

BattleTower2FBlackBelt2Script:
	jumptextfaceplayer BattleTower2FBlackBelt2Text

	trainer GRUNTM, GRUNTM_4, EVENT_BEAT_ROCKET_GRUNTM_4, GruntM4SeenText, GruntM4BeatenText, 0, TrainerGruntM4_Script

TrainerGruntM4_Script:
	endifjustbattled
	opentext
	writetext GruntM4AfterBattleText
	waitbutton
	closetext
	end
	trainer GRUNTM, GRUNTM_5, EVENT_BEAT_ROCKET_GRUNTM_5, GruntM5SeenText, GruntM5BeatenText, 0, TrainerGruntM5_Script

TrainerGruntM5_Script:
	endifjustbattled
	opentext
	writetext GruntM5AfterBattleText
	waitbutton
	closetext
	end
	trainer GRUNTM, GRUNTM_6, EVENT_BEAT_ROCKET_GRUNTM_6, GruntM6SeenText, GruntM6BeatenText, 0, TrainerGruntM6_Script

TrainerGruntM6_Script:
	endifjustbattled
	opentext
	writetext GruntM6AfterBattleText
	waitbutton
	closetext
	end
	trainer GRUNTF, GRUNTF_2, EVENT_BEAT_ROCKET_GRUNTF_2, GruntF2SeenText, GruntF2BeatenText, 0, TrainerGruntF2_Script

TrainerGruntF2_Script:
	endifjustbattled
	opentext
	writetext GruntF2AfterBattleText
	waitbutton
	closetext
	end
	jumptext BattleTower2FSalesSignText
	jumptext BattleTower2FOaksPKMNTalkSignText
	jumptext BattleTower2FPokemonRadioSignText
	jumpstd MagazineBookshelfScript

BattleTower2FSuperNerdText:
	text "You can listen to"
	line "the radio any-"
	cont "where. Tune in!"
	done

BattleTower2FTeacherText:
	text "The BATTLE TOWER "
	line "isn't actually "
	cont "open yet. "
	done

BattleTower2FTeacherText_Rockets:
	text "Check it out! The"
	line "BATTLE TOWER is"
	cont "finally open!  "
	done

RadioTowerJigglypuffText:
	text "JIGGLYPUFF:"
	line "Jiggly…"
	done

BattleTower2FBlackBelt1Text:
	text "Sorry. Authorized"
	line "personnel only"
	cont "beyond this point."

	para "Sorry for the"
	line "inconvenience, but"

	para "the TOWER is still"
	line "being adjusted."
	done

BattleTower2FBlackBelt2Text:
	text "One morning, I saw"
	line "a MAGIKARP in my"
	cont "pajamas."

	para "How it got in my"
	line "pajamas I'll never"
	cont "know!"
	done

GruntM4SeenText:
	text "Yeah, TEAM ROCKET"
	line "was disbanded"
	cont "again this summer."

	para "But we're making a"
	line "comeback here! "
	done

GruntM4BeatenText:
	text "Gwah! Don't get"
	line "cute!"
	done

GruntM4AfterBattleText:
	text "We won't let you"
	line "ruin our plans"
	cont "for our comeback!"
	done

GruntM5SeenText:
	text "We're TEAM ROCKET,"
	line "the exploiters of"
	cont "#MON!"

	para "We love being"
	line "evil! Scared?"
	done

GruntM5BeatenText:
	text "You think you're a"
	line "hero?"
	done

GruntM5AfterBattleText:
	text "We're not always"
	line "evil. We just do"
	cont "whatever we like."
	done

GruntM6SeenText:
	text "Hey, hey! Keep out"
	line "of our way!"
	done

GruntM6BeatenText:
	text "Arggh. I give up."
	done

GruntM6AfterBattleText:
	text "Our EXECUTIVES are"
	line "trying to take"
	cont "this place over."

	para "They have some big"
	line "plan. I wonder"
	cont "what that is?"
	done

GruntF2SeenText:
	text "Hahaha!"

	para "How boring."
	line "It was far too"

	para "easy to take over"
	line "this place!"

	para "Come on, keep me"
	line "amused!"
	done

GruntF2BeatenText:
	text "Wh-who are you?"
	done

GruntF2AfterBattleText:
	text "You beat me, and"
	line "I won't forget it!"
	done

BattleTower2FSalesSignText:
	text "2F SALES"
	done

BattleTower2FOaksPKMNTalkSignText:
	text "PROF.OAK'S #MON"
	line "TALK"

	para "The Hottest Show"
	line "on the Air!"
	done

BattleTower2FPokemonRadioSignText:
	text "Anywhere, Anytime"
	line "#MON Radio"
	done

BattleTower2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 8, 7, BATTLE_TOWER_1F, 3
	warp_event 9, 7, BATTLE_TOWER_1F, 4
	warp_event 3, 0, BATTLE_TOWER_3F, 1
	warp_event 15, 0, BATTLE_TOWER_WAREHOUSE, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 8, 1, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FReceptionistScript, -1
	object_event 23, 6, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FPracticeFanScript, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 15, 1, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FBlackBelt1Script, -1
	object_event 23, 5, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FBlackBelt1Script, EVENT_RADIO_TOWER_BLACKBELT_BLOCKS_STAIRS
	object_event 4, 4, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FBlackBelt2Script, -1
	object_event 12, 5, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FTeacherScript, -1

BattleTower2FReceptionistScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SECRETPOTION_FROM_PHARMACY
	iftrue BattleTower2FReceptionOpenScript
	writetext BattleTower2FReceptionClosedText
	waitbutton
	closetext
	end

BattleTower2FReceptionOpenScript:
	writetext BattleTower2FReceptionOpenText
	waitbutton
	closetext
	end

BattleTower2FReceptionClosedText:
	text "Hello! Welcome to"
	line "the BATTLE TOWER!"

	para "Unfortunately, we"
	line "aren't open for"
	cont "battles yet."

	para "Sorry! You should"
	line "come back later."
	done

BattleTower2FReceptionOpenText:
	text "Hello! Welcome to"
	line "the BATTLE TOWER!"

	para "Upstairs you will"
	line "find several"

	para "PRACTICE BATTLE"
	line "MACHINES."

	para "If you can win the"
	line "match, you'll"

	para "receive COINS as a"
	line "prize!"
	done

BattleTower2FRocketWelcomeText:
	text "Haha! Hey kid!"
	line "Welcome to ROCKET"
	cont "BATTLE TOWER!"
	done

BattleTower2FPracticeFanScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SECRETPOTION_FROM_PHARMACY
	iftrue BattleTower2FPracticeAvailableScript
	writetext BattleTower2FPracticeUnavailableText
	waitbutton
	closetext
	end

BattleTower2FPracticeAvailableScript:
	writetext BattleTower2FPracticeAvailableText
	waitbutton
	closetext
	end

BattleTower2FPracticeUnavailableText:
	text "The BATTLE TOWER"
	line "isn't ready for"
	cont "battles yet."

	para "I hope it opens"
	line "soon!"
	done

BattleTower2FPracticeAvailableText:
	text "Yeah! The BATTLE"
	line "TOWER is open!"

	para "I love that your"
	line "#MON still earn"

	para "experience during"
	line "practice battles."
	done
