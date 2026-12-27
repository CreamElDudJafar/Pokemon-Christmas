	object_const_def
	const TRAINERHOUSEB1F_LASS
	const TRAINERHOUSEB1F_RED
	const TRAINERHOUSEB1F_SUPER_NERD
	const TRAINERHOUSEB1F_FISHER
	const TRAINERHOUSEB1F_RIVAL
	const TRAINERHOUSEB1F_SUPER_NERD2
	const TRAINERHOUSEB1F_LASS2
	const TRAINERHOUSEB1F_LINK_RECEPTIONIST

TrainerHouseB1F_MapScripts:
	def_scene_scripts
	scene_script TrainerHouseB1FCheckDailyBattleScript, SCENE_TRAINERHOUSEB1F_CHECK_DAILY_BATTLE

	def_callbacks

	end
	turnobject PLAYER, UP
	opentext
	checkflag ENGINE_FOUGHT_IN_TRAINER_HALL_TODAY
	iftrue TrainerHouseReceptionistScript_FoughtTooManyTimes
	writetext TrainerHouseB1FIntroText
	promptbutton
	special TrainerHouse
	iffalse TrainerHouseReceptionistScript_GetCal3Name
	gettrainername STRING_BUFFER_3, HIRO, HIRO2
	sjump TrainerHouseReceptionistScript_GotName

TrainerHouseReceptionistScript_GetCal3Name:
	gettrainername STRING_BUFFER_3, HIRO, HIRO3

TrainerHouseReceptionistScript_GotName:
	writetext TrainerHouseB1FYourOpponentIsText
	promptbutton
	writetext TrainerHouseB1FAskWantToBattleText
	yesorno
	iffalse TrainerHouseReceptionistScript_Declined
	setflag ENGINE_FOUGHT_IN_TRAINER_HALL_TODAY
	writetext TrainerHouseB1FGoRightInText
	waitbutton
	closetext
	applymovement PLAYER, Movement_EnterTrainerHouseBattleRoom
	opentext
	writetext TrainerHouseB1FCalBeforeText
	waitbutton
	closetext
	special TrainerHouse
	iffalse TrainerHouseReceptionistScript_NoSpecialBattle
	winlosstext TrainerHouseB1FCalBeatenText, 0
	setlasttalked TRAINERHOUSEB1F_RED
	loadtrainer HIRO, HIRO2
	startbattle
	reloadmapafterbattle
	iffalse TrainerHouseReceptionistScript_End

TrainerHouseReceptionistScript_NoSpecialBattle:
	winlosstext TrainerHouseB1FCalBeatenText, 0
	setlasttalked TRAINERHOUSEB1F_RED
	loadtrainer HIRO, HIRO3
	startbattle
	reloadmapafterbattle

TrainerHouseReceptionistScript_End:
	applymovement PLAYER, Movement_ExitTrainerHouseBattleRoom
	end

TrainerHouseReceptionistScript_Declined:
	writetext TrainerHouseB1FPleaseComeAgainText
	waitbutton
	closetext
	applymovement PLAYER, Movement_TrainerHouseTurnBack
	end

TrainerHouseReceptionistScript_FoughtTooManyTimes:
	writetext TrainerHouseB1FSecondChallengeDeniedText
	waitbutton
	closetext
	applymovement PLAYER, Movement_TrainerHouseTurnBack
	end

Movement_EnterTrainerHouseBattleRoom:
	step LEFT
	step_end
	step LEFT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step LEFT
	turn_head RIGHT
	step_end

Movement_ExitTrainerHouseBattleRoom:
	step UP
	step UP
	step UP
	step RIGHT
	step UP
	step UP
	step UP
	step UP
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

Movement_TrainerHouseTurnBack:
	step RIGHT
	step_end
	step_end

TrainerHouseB1FIntroText:
	text "Hi. Welcome to our"
	line "TRAINING HALL."

	para "You may battle a"
	line "trainer once per"
	cont "day."
	done

TrainerHouseB1FYourOpponentIsText:
	text_ram wStringBuffer3

TrainerHouseB1FTodaysOpponentText:
	text " is your"
	line "opponent today."
	done

TrainerHouseB1FAskWantToBattleText:
	text "Would you like to"
	line "battle?"
	done

TrainerHouseB1FGoRightInText:
	text "Please go right"
	line "through."

	para "You may begin"
	line "right away."
	done

TrainerHouseB1FPleaseComeAgainText:
	text "Sorry. Only those"
	line "trainers who will"

	para "be battling are"
	line "allowed to go in."
	done

TrainerHouseB1FSecondChallengeDeniedText:
	text "Oh, I'm sorry. "
	line "This would be your"

	para "second time today."
	line "You're permitted"

	para "to enter just once"
	line "a day."
	done

TrainerHouseB1FCalBeatenText:
	text "I lost…"
	line "Darn…"
	done

TrainerHouseB1FCalBeforeText:
	text "I traveled out"
	line "here just so I"
	cont "could battle you."
	done

TrainerHouseB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9,  4, TRAINER_HOUSE_1F, 3

	def_coord_events
	coord_event 7, 3, SCENE_TRAINERHOUSEB1F_CHECK_DAILY_BATTLE, TrainerHouseB1FReceptionistScript

	def_bg_events
	bg_event 1, 0, BGEVENT_READ, $40c8
	bg_event 4, 0, BGEVENT_READ, $40c8
	bg_event 5, 0, BGEVENT_READ, $40c8

	def_object_events
	object_event 7, 1, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, $406f, -1
	object_event 6, 7, SPRITE_RED, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, $406f, -1
	object_event 6, 8, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, $406f, -1
	object_event 6, 9, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, $406f, -1
	object_event 6, 10, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, $406f, -1
	object_event 6, 11, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, $406f, -1
	object_event 6, 12, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, $406f, -1
	object_event 6, 13, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, $406f, -1

TrainerHouseB1FReceptionistScript:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftrue TrainerHouseB1FLeavingScript
	turnobject PLAYER, UP
	opentext
	checkflag ENGINE_FOUGHT_IN_TRAINER_HALL_TODAY
	iftrue TrainerHouseB1FSecondChallengeDeniedScript
	writetext TrainerHouseB1FIntroText
	yesorno
	iffalse TrainerHouseB1FPleaseComeAgainScript
	writetext TrainerHouseB1FGoRightInText
	waitbutton
	closetext
	applymovement PLAYER, Movement_EnterTrainerHouseBattleRoom
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	end

	end

TrainerHouseB1FLeavingScript:
	checkflag ENGINE_FOUGHT_IN_TRAINER_HALL_TODAY
	iftrue TrainerHouseB1FNoopScript
	opentext
	writetext TrainerHouseB1FLeavingText
	yesorno
	iffalse TrainerHouseB1FCloseConversationScript
	clearevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	closetext
	applymovement PLAYER, Movement_TrainerHouseTurnBack
	end

	end

TrainerHouseB1FSecondChallengeDeniedScript:
	writetext TrainerHouseB1FSecondChallengeDeniedText
	waitbutton
	closetext
	applymovement PLAYER, Movement_TrainerHouseTurnBack
	end

TrainerHouseB1FPleaseComeAgainScript:
	writetext TrainerHouseB1FPleaseComeAgainText
	waitbutton
	closetext
	applymovement PLAYER, Movement_TrainerHouseTurnBack
	end

TrainerHouseB1FLeavingText:
	text "Are you leaving?"
	done

TrainerHouseB1FCloseConversationScript:
	closetext
	applymovement PLAYER, Movement_EnterTrainerHouseBattleRoom
	end

TrainerHouseB1FNoopScript:
	end

TrainerHouseB1FCheckDailyBattleScript:
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue TrainerHouseB1FHideOpponentScript
	scall TrainerHouseB1FSundayOpponentScript
	scall TrainerHouseB1FMondayOpponentScript
	scall TrainerHouseB1FTuesdayOpponentScript
	scall TrainerHouseB1FWednesdayOpponentScript
	scall TrainerHouseB1FThursdayOpponentScript
	scall TrainerHouseB1FFridayOpponentScript
	scall TrainerHouseB1FSaturdayOpponentScript
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	endcallback

TrainerHouseB1FSundayOpponentScript:
	readvar VAR_WEEKDAY
	ifequal SUNDAY, TrainerHouseB1FHideOpponentScript
	disappear TRAINERHOUSEB1F_RED
	end

TrainerHouseB1FHideOpponentScript:
	end

TrainerHouseB1FMondayOpponentScript:
	readvar VAR_WEEKDAY
	ifequal MONDAY, TrainerHouseB1FHideOpponentScript
	disappear TRAINERHOUSEB1F_SUPER_NERD
	end

TrainerHouseB1FTuesdayOpponentScript:
	readvar VAR_WEEKDAY
	ifequal TUESDAY, TrainerHouseB1FHideOpponentScript
	disappear TRAINERHOUSEB1F_FISHER
	end

TrainerHouseB1FWednesdayOpponentScript:
	readvar VAR_WEEKDAY
	ifequal WEDNESDAY, TrainerHouseB1FHideOpponentScript
	disappear TRAINERHOUSEB1F_RIVAL
	end

TrainerHouseB1FThursdayOpponentScript:
	readvar VAR_WEEKDAY
	ifequal THURSDAY, TrainerHouseB1FHideOpponentScript
	disappear TRAINERHOUSEB1F_SUPER_NERD2
	end

TrainerHouseB1FFridayOpponentScript:
	readvar VAR_WEEKDAY
	ifequal FRIDAY, TrainerHouseB1FHideOpponentScript
	disappear TRAINERHOUSEB1F_LASS2
	end

TrainerHouseB1FSaturdayOpponentScript:
	readvar VAR_WEEKDAY
	ifequal SATURDAY, TrainerHouseB1FHideOpponentScript
	disappear TRAINERHOUSEB1F_LINK_RECEPTIONIST
	end
