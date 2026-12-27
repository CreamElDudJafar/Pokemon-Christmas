	object_const_def
	const OLIVINEPORT_SAGE
	const OLIVINEPORT_SAGE2
	const OLIVINEPORT_SAGE3
	const OLIVINEPORT_SAGE4
	const OLIVINEPORT_FISHING_GURU2
	const OLIVINEPORT_YOUNGSTER
	const OLIVINEPORT_COOLTRAINER_F

OlivinePort_MapScripts:
	def_scene_scripts
	scene_script OlivinePortNoopScene,      SCENE_OLIVINEPORT_ASK_ENTER_SHIP
	scene_script OlivinePortLeaveShipScene, SCENE_OLIVINEPORT_LEAVE_SHIP

	def_callbacks

OlivinePortNoopScene:
	end

OlivinePortLeaveShipScene:
	sdefer OlivinePortLeaveShipScript
	end

OlivinePortLeaveShipScript:
	applymovement PLAYER, OlivinePortLeaveFastShipMovement
	appear OLIVINEPORT_SAGE
	setscene SCENE_OLIVINEPORT_ASK_ENTER_SHIP
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	blackoutmod OLIVINE_CITY
	end

OlivinePortSailorAtGangwayScript:
	faceplayer
	opentext
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftrue OlivinePortAlreadyRodeScript
	writetext OlivinePortSailorGetOnBoardText
	waitbutton
	closetext
	turnobject OLIVINEPORT_SAGE, DOWN
	pause 10
	playsound SFX_EXIT_BUILDING
	disappear OLIVINEPORT_SAGE
	waitsfx
	applymovement PLAYER, OlivinePortEnterFastShipMovement
	playsound SFX_EXIT_BUILDING
	special FadeOutToWhite
	waitsfx
	checkevent EVENT_FAST_SHIP_FIRST_TIME
	iffalse OlivinePortSailorAtGangwayScript_FirstTime
	clearevent EVENT_FAST_SHIP_PASSENGERS_EASTBOUND
	setevent EVENT_FAST_SHIP_PASSENGERS_WESTBOUND
	clearevent EVENT_BEAT_COOLTRAINERM_SEAN
	clearevent EVENT_BEAT_COOLTRAINERF_CAROL
	clearevent EVENT_BEAT_GENTLEMAN_EDWARD
	clearevent EVENT_BEAT_BEAUTY_CASSIE
	clearevent EVENT_BEAT_PSYCHIC_RODNEY
	clearevent EVENT_BEAT_SUPER_NERD_SHAWN
	clearevent EVENT_BEAT_SAILOR_GARRETT
	clearevent EVENT_BEAT_FISHER_JONAH
	clearevent EVENT_BEAT_BLACKBELT_WAI

OlivinePortSailorAtGangwayScript_FirstTime:
	clearevent EVENT_FAST_SHIP_DESTINATION_OLIVINE
	appear OLIVINEPORT_SAGE
	setmapscene FAST_SHIP_1F, SCENE_FASTSHIP1F_ENTER_SHIP
	warp FAST_SHIP_1F, 25, 1
	end

OlivinePortAlreadyRodeScript:
	writetext OlivinePortCantBoardText
	waitbutton
	closetext
	end

OlivinePortWalkUpToShipScript:
	turnobject OLIVINEPORT_SAGE3, RIGHT
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftrue OlivinePortWalkUpToShipScript_skip
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue OlivinePortWalkUpToShipScript_skip
	turnobject PLAYER, LEFT
	opentext
	checkevent EVENT_FAST_SHIP_FIRST_TIME
	iffalse OlivinePortWalkUpToShipScript_FirstTime
	readvar VAR_WEEKDAY
	ifequal SUNDAY, OlivinePortWalkUpToShipScript_NextShipMonday
	ifequal SATURDAY, OlivinePortWalkUpToShipScript_NextShipMonday
	ifequal TUESDAY, OlivinePortWalkUpToShipScript_NextShipFriday
	ifequal WEDNESDAY, OlivinePortWalkUpToShipScript_NextShipFriday
	ifequal THURSDAY, OlivinePortWalkUpToShipScript_NextShipFriday

OlivinePortWalkUpToShipScript_FirstTime:
	writetext OlivinePortAskBoardText
	yesorno
	iffalse OlivinePortNotRidingMoveAwayScript
	writetext OlivinePortAskTicketText
	promptbutton
	checkitem S_S_TICKET
	iffalse OlivinePortWalkUpToShipScript_NoTicket
	writetext OlivinePortFlashTicketText
	waitbutton
	closetext
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	applymovement PLAYER, OlivinePortApproachFastShipFirstTimeMovement
	sjump OlivinePortSailorAtGangwayScript

OlivinePortWalkUpToShipScript_NoTicket:
	writetext OlivinePortNoTicketText
	waitbutton
	closetext
	applymovement PLAYER, OlivinePortCannotEnterFastShipMovement
	end

OlivinePortWalkUpToShipScript_NextShipMonday:
	writetext OlivinePortMondayShipText
	waitbutton
	closetext
	applymovement PLAYER, OlivinePortCannotEnterFastShipMovement
	end

OlivinePortWalkUpToShipScript_NextShipFriday:
	writetext OlivinePortFridayShipText
	waitbutton
	closetext
	applymovement PLAYER, OlivinePortCannotEnterFastShipMovement
	end

OlivinePortWalkUpToShipScript_skip:
	end

OlivinePortNotRidingScript:
	writetext OlivinePortComeAgainText
	waitbutton
	closetext
	end

OlivinePortNotRidingMoveAwayScript:
	writetext OlivinePortComeAgainText
	waitbutton
	closetext
	applymovement PLAYER, OlivinePortCannotEnterFastShipMovement
	end

	faceplayer
	opentext
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftrue OlivinePortAlreadyRodeScript
	checkevent EVENT_FAST_SHIP_FIRST_TIME
	iffalse OlivinePortSailorAfterHOFScript_FirstTime
	readvar VAR_WEEKDAY
	ifequal SUNDAY, OlivinePortSailorAfterHOFScript_NextShipMonday
	ifequal SATURDAY, OlivinePortSailorAfterHOFScript_NextShipMonday
	ifequal TUESDAY, OlivinePortSailorAfterHOFScript_NextShipFriday
	ifequal WEDNESDAY, OlivinePortSailorAfterHOFScript_NextShipFriday
	ifequal THURSDAY, OlivinePortSailorAfterHOFScript_NextShipFriday

OlivinePortSailorAfterHOFScript_FirstTime:
	writetext OlivinePortAskBoardText
	yesorno
	iffalse OlivinePortNotRidingScript
	writetext OlivinePortAskTicketText
	promptbutton
	checkitem S_S_TICKET
	iffalse OlivinePortSailorAfterHOFScript_NoTicket
	writetext OlivinePortFlashTicketText
	waitbutton
	closetext
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	readvar VAR_FACING
	ifequal RIGHT, OlivinePortSailorAfterHOFScript_Right
	applymovement PLAYER, OlivinePortApproachFastShipAfterHOFMovement
	sjump OlivinePortSailorAtGangwayScript

OlivinePortSailorAfterHOFScript_Right:
	applymovement PLAYER, OlivinePortApproachFastShipAfterHOFRightMovement
	sjump OlivinePortSailorAtGangwayScript

OlivinePortSailorAfterHOFScript_NoTicket:
	writetext OlivinePortNoTicketText
	waitbutton
	closetext
	end

OlivinePortSailorAfterHOFScript_NextShipMonday:
	writetext OlivinePortMondayShipText
	waitbutton
	closetext
	end

OlivinePortSailorAfterHOFScript_NextShipFriday:
	writetext OlivinePortFridayShipText
	waitbutton
	closetext
	end
	jumptextfaceplayer OlivinePortSailorBeforeHOFText

OlivinePortFishingGuru1Script:
	faceplayer
	opentext
	writetext OlivinePortFishingGuru1Text
	waitbutton
	closetext
	turnobject OLIVINEPORT_SAGE4, UP
	end

OlivinePortFishingGuru2Script:
	faceplayer
	opentext
	writetext OlivinePortFishingGuru2Text
	waitbutton
	closetext
	turnobject OLIVINEPORT_FISHING_GURU2, UP
	end

OlivinePortYoungsterScript:
	faceplayer
	opentext
	writetext OlivinePortYoungsterText
	waitbutton
	closetext
	turnobject OLIVINEPORT_YOUNGSTER, DOWN
	end

OlivinePortCooltrainerFScript:
	faceplayer
	opentext
	writetext OlivinePortCooltrainerFText
	waitbutton
	closetext
	turnobject OLIVINEPORT_COOLTRAINER_F, DOWN
	end

OlivinePortHiddenProtein:
	hiddenitem PROTEIN, EVENT_OLIVINE_PORT_HIDDEN_PROTEIN

OlivinePortEnterFastShipMovement:
	step DOWN
	step_end

OlivinePortLeaveFastShipMovement:
	step UP
	step_end

OlivinePortCannotEnterFastShipMovement:
	step RIGHT
	turn_head LEFT
	step_end

OlivinePortApproachFastShipFirstTimeMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

OlivinePortApproachFastShipAfterHOFMovement:
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

OlivinePortApproachFastShipAfterHOFRightMovement:
	step UP
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

OlivinePortSailorGetOnBoardText:
	text "We're departing"
	line "soon. Please get"
	cont "on board."
	done

OlivinePortCantBoardText:
	text "Sorry. You can't"
	line "board now."
	done

OlivinePortAskBoardText:
	text "Welcome to FAST"
	line "SHIP S.S.AQUA."

	para "Will you be board-"
	line "ing today?"
	done

OlivinePortAskTicketText:
	text "May I see your"
	line "S.S.TICKET?"
	done

OlivinePortPassengerQuestionText:
	text "ir?"
	done

OlivinePortComeAgainText:
	text "We hope to see you"
	line "again!"
	done

OlivinePortFlashTicketText:
	text "<PLAYER> flashed"
	line "the S.S.TICKET."

	para "That's it."
	line "Thank you!"
	done

OlivinePortPassengerReplyText:
	text "ir!"
	done

OlivinePortNoTicketText:
	text "<PLAYER> tried to"
	line "show the S.S."
	cont "TICKET…"

	para "…But no TICKET!"

	para "Sorry!"
	line "You may board only"

	para "if you have an"
	line "S.S.TICKET."
	done

OlivinePortMondayShipText:
	text "The FAST SHIP will"
	line "sail next Monday."
	done

OlivinePortFridayShipText:
	text "The FAST SHIP will"
	line "sail next Friday."
	done

OlivinePortFishingGuru1Text:
	text "We are dedicated"
	line "to studying the "

	para "Dragon #MON "
	line "that live here. "
	done

OlivinePortFishingGuru2Text:
	text "The DRAGON ELDER"
	line "is the only one"

	para "with the TM for"
	line "DRACO METEOR. "
	done

OlivinePortYoungsterText:
	text "S.S.AQUA uses jets"
	line "to skim over the"
	cont "waves!"
	done

OlivinePortCooltrainerFText:
	text "Dragon #MON are"
	line "rumored to be able"
	cont "to live forever."
	done

OlivinePortSailorBeforeHOFText:
	text "We don't want you"
	line "to fall into the"

	para "sea, so you're not"
	line "allowed in."
	done

OlivinePort_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 10, 13, DRAGONS_DEN_B1F, 2
	warp_event 11, 13, DRAGONS_DEN_B1F, 2

	def_coord_events
	coord_event 10, 20, SCENE_OLIVINEPORT_ASK_ENTER_SHIP, OlivinePortWalkUpToShipScript

	def_bg_events
	bg_event 16, 2, BGEVENT_ITEM, OlivinePortHiddenProtein

	def_object_events
	object_event 10, 2, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivinePortDragonMasterScript, -1
	object_event 8, 7, SPRITE_SAGE, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivinePortCooltrainerFScript, -1
	object_event 13, 9, SPRITE_SAGE, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivinePortFishingGuru2Script, -1
	object_event 13, 5, SPRITE_SAGE, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivinePortFishingGuru1Script, -1
	object_event 22, 20, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivinePortFishingGuru2Script, EVENT_OLIVINE_PORT_SPRITES_BEFORE_HALL_OF_FAME
	object_event 23, 20, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivinePortYoungsterScript, -1
	object_event 24, 20, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivinePortCooltrainerFScript, EVENT_OLIVINE_PORT_SPRITES_AFTER_HALL_OF_FAME

OlivinePortDragonMasterScript:
	faceplayer
	opentext
	checkevent EVENT_TEAM_ROCKET_BASE_B2F_ELECTRODE_1
	iftrue OlivinePortTestsCompleteScript
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue OlivinePortSecondChallengeScript
	checkevent EVENT_TEAM_ROCKET_BASE_B2F_ELECTRODE_2
	iftrue OlivinePortGiveDratiniScript
	checkevent EVENT_TEAM_ROCKET_BASE_B2F_ELECTRODE_3
	iftrue OlivinePortOfferDratiniScript
	checkflag ENGINE_RISINGBADGE
	iftrue OlivinePortCheckBadgeScript
	writetext OlivinePortMissingBadgeText
	waitbutton
	closetext
	end

OlivinePortCheckBadgeScript:
	writetext OlivinePortRisingBadgeText
	yesorno
	iffalse OlivinePortDeclineChallengeScript
	writetext OlivinePortChallengeAcceptedText
	waitbutton
	winlosstext OlivinePortPassedTestText, 0
	loadtrainer SAGE, SAGE_RYUUKI
	startbattle
	reloadmapafterbattle
	setevent EVENT_TEAM_ROCKET_BASE_B2F_ELECTRODE_3
	opentext

OlivinePortOfferDratiniScript:
	writetext OlivinePortDratiniOfferText
	promptbutton
	waitsfx
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, OlivinePortPartyFullScript
	writetext OlivinePortReceivedDratiniText
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke DRATINI, 30, NO_ITEM, 0
	scall OlivinePortCheckPartyCountScript
	special HealParty
	setevent EVENT_TEAM_ROCKET_BASE_B2F_ELECTRODE_2

OlivinePortGiveDratiniScript:
	writetext OlivinePortTakeCareOfDratiniText
	waitbutton
	closetext
	end

OlivinePortDeclineChallengeScript:
	writetext OlivinePortChallengeDeclinedText
	waitbutton
	closetext
	end

OlivinePortPartyFullScript:
	writetext OlivinePortPartyFullText
	waitbutton
	closetext
	end

OlivinePortCheckPartyCountScript:
	readvar VAR_PARTYCOUNT
	ifequal 2, OlivinePortTeachSecondMonScript
	ifequal 3, OlivinePortTeachThirdMonScript
	ifequal 4, OlivinePortTeachFourthMonScript
	ifequal 5, OlivinePortTeachFifthMonScript
	setval DRACO_METEOR
	writemem wPartyMon6Moves + 2
	end

OlivinePortTeachSecondMonScript:
	setval DRACO_METEOR
	writemem wPartyMon2Moves + 2
	end

OlivinePortTeachThirdMonScript:
	setval DRACO_METEOR
	writemem wPartyMon3Moves + 2
	end

OlivinePortTeachFourthMonScript:
	setval DRACO_METEOR
	writemem wPartyMon4Moves + 2
	end

OlivinePortTeachFifthMonScript:
	setval DRACO_METEOR
	writemem wPartyMon5Moves + 2
	end

OlivinePortSecondChallengeScript:
	writetext OlivinePortSecondChallengeText
	yesorno
	iffalse OlivinePortDeclineChallengeScript
	writetext OlivinePortSecondChallengeAcceptedText
	waitbutton
	winlosstext OlivinePortPassedSecondTestText, 0
	loadtrainer SAGE, SAGE_RYUUKI11
	startbattle
	reloadmapafterbattle
	opentext
	writetext OlivinePortSecondRewardText
	promptbutton
	verbosegiveitem TM_DRACO_METEOR
	writetext OlivinePortTMCompatibilityText
	setevent EVENT_TEAM_ROCKET_BASE_B2F_ELECTRODE_1
	waitbutton
	closetext
	end

OlivinePortTestsCompleteScript:
	writetext OlivinePortTestsCompleteText
	waitbutton
	closetext
	end

OlivinePortMissingBadgeText:
	text "I can see that you"
	line "are not a skilled"
	cont "Dragon user."

	para "Come back and see"
	line "me after you have"
	cont "the RISING BADGE."
	done

OlivinePortRisingBadgeText:
	text "I can tell from"
	line "the RISING BADGE"

	para "that you know"
	line "Dragons."

	para "I'd like to put"
	line "you to the test."

	para "See how you do in"
	line "battle with a"
	cont "Dragon master."

	para "What do you say?"
	done

OlivinePortChallengeAcceptedText:
	text "Admirable spirit,"
	line "let's see if it is"
	cont "enough for you."

	para "Let us begin."
	done

OlivinePortPassedTestText:
	text "You have proven"
	line "yourself worthy."

	para "I shall now reward"
	line "your efforts."
	done

OlivinePortDratiniOfferText:
	text "I would like to"
	line "bestow this gift"
	cont "upon you."

	para "It is a DRATINI"
	line "that I have taught"
	cont "DRACO METEOR."

	para "I trust you will"
	line "be a good trainer"
	cont "for it."
	done

OlivinePortReceivedDratiniText:
	text "<PLAYER> received a"
	line "DRATINI from the"
	cont "DRAGON ELDER!"
	done

OlivinePortTakeCareOfDratiniText:
	text "I trust that you"
	line "will take care of"
	cont "DRATINI."

	para "I have no more"
	line "tests for you at"
	cont "the moment."

	para "However, if you"
	line "return when you"
	cont "are stronger…"

	para "I might have"
	line "something for you"
	cont "then."
	done

OlivinePortChallengeDeclinedText:
	text "Hmm, I see. Very"
	line "well then."

	para "Come backk and see"
	line "me if you change"
	cont "your mind."
	done

OlivinePortPartyFullText:
	text "It appears you"
	line "have no room for"
	cont "my gift."

	para "Please come back"
	line "once you have room"
	cont "for it."
	done

OlivinePortSecondChallengeText:
	text "I can tell that"
	line "you are indeed"
	cont "stronger than the"
	cont "last time we met."

	para "If you can prove"
	line "yourself to me"
	cont "again, I have a"
	cont "gift for you."

	para "I will warn you, I"
	line "will use stronger"
	cont "#MON than the"
	cont "last time."

	para "Would you like to"
	line "take my test?"
	done

OlivinePortSecondChallengeAcceptedText:
	text "Excellent. Let us"
	line "begin."
	done

OlivinePortPassedSecondTestText:
	text "Once again, you"
	line "have proved your"
	cont "ability."

	para "You have earned"
	line "my final gift."
	done

OlivinePortSecondRewardText:
	text "As a reward for"
	line "your efforts, I"
	cont "would like to give"
	cont "you this TM."

	para "With it, you can"
	line "teach DRACO METEOR"
	cont "to your #MON."

	para "I trust you will"
	line "use it well."
	done

OlivinePortTMCompatibilityText:
	text "You might be"
	line "surprised to see"
	cont "which #MON can"
	cont "use that TM."

	para "The power of"
	line "Dragons is a"
	cont "mysterious thing…"
	done

OlivinePortTestsCompleteText:
	text "I have no further"
	line "tests for you."

	para "Go and show the"
	line "world the power"
	cont "of Dragons."
	done
