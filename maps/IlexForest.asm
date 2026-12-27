	object_const_def
	const ILEXFOREST_KURT
	const ILEXFOREST_BUG_CATCHER
	const ILEXFOREST_YOUNGSTER
	const ILEXFOREST_FARFETCHD4
	const ILEXFOREST_FARFETCHD5
	const ILEXFOREST_FARFETCHD6
	const ILEXFOREST_LASS
	const ILEXFOREST_BUG_CATCHER2
	const ILEXFOREST_POKE_BALL
	const ILEXFOREST_SILVER_TROPHY
	const ILEXFOREST_YOUNGSTER2
	const ILEXFOREST_BLACK_BELT
	const ILEXFOREST_LASS2
	const ILEXFOREST_POKE_BALL2

IlexForestCharcoalApprenticeScript:
	faceplayer
	opentext
	checkevent EVENT_HERDED_FARFETCHD
	iftrue .DoneFarfetchd
	writetext IlexForestApprenticeIntroText
	waitbutton
	closetext
	end

.DoneFarfetchd:
	writetext IlexForestApprenticeAfterText
	waitbutton
	closetext
	end

FarfetchdPosition1:
	faceplayer
	opentext
	writetext Text_ItsTheMissingPokemon
	promptbutton
	writetext Text_Kwaaaa
	cry FARFETCH_D
	waitbutton
	closetext
	applymovement ILEXFOREST_KURT, MovementData_Farfetchd_Pos1_Pos2
	appear ILEXFOREST_BUG_CATCHER
	pause 5
	disappear ILEXFOREST_KURT
	end

FarfetchdPosition2:
	scall FarfetchdCryAndCheckFacing
	ifequal DOWN, .Position2_Down
	applymovement ILEXFOREST_BUG_CATCHER, MovementData_Farfetchd_Pos2_Pos3
	appear ILEXFOREST_YOUNGSTER
	pause 5
	disappear ILEXFOREST_BUG_CATCHER
	end

.Position2_Down:
	applymovement ILEXFOREST_BUG_CATCHER, MovementData_Farfetchd_Pos2_Pos8
	appear ILEXFOREST_BUG_CATCHER2
	pause 5
	disappear ILEXFOREST_BUG_CATCHER
	end

FarfetchdPosition3:
	scall FarfetchdCryAndCheckFacing
	ifequal LEFT, .Position3_Left
	applymovement ILEXFOREST_YOUNGSTER, MovementData_Farfetchd_Pos3_Pos4
	appear ILEXFOREST_FARFETCHD4
	pause 5
	disappear ILEXFOREST_YOUNGSTER
	end

.Position3_Left:
	applymovement ILEXFOREST_YOUNGSTER, MovementData_Farfetchd_Pos3_Pos2
	appear ILEXFOREST_BUG_CATCHER
	pause 5
	disappear ILEXFOREST_YOUNGSTER
	end

FarfetchdPosition4:
	scall FarfetchdCryAndCheckFacing
	ifequal UP, .Position4_Up
	applymovement ILEXFOREST_FARFETCHD4, MovementData_Farfetchd_Pos4_Pos5
	appear ILEXFOREST_FARFETCHD5
	pause 5
	disappear ILEXFOREST_FARFETCHD4
	end

.Position4_Up:
	applymovement ILEXFOREST_FARFETCHD4, MovementData_Farfetchd_Pos4_Pos3
	appear ILEXFOREST_YOUNGSTER
	pause 5
	disappear ILEXFOREST_FARFETCHD4
	end

FarfetchdPosition5:
	scall FarfetchdCryAndCheckFacing
	ifequal UP, .Position5_Up
	ifequal LEFT, .Position5_Left
	ifequal RIGHT, .Position5_Right
	applymovement ILEXFOREST_FARFETCHD5, MovementData_Farfetchd_Pos5_Pos6
	appear ILEXFOREST_FARFETCHD6
	pause 5
	disappear ILEXFOREST_FARFETCHD5
	end

.Position5_Left:
	applymovement ILEXFOREST_FARFETCHD5, MovementData_Farfetchd_Pos5_Pos7
	appear ILEXFOREST_LASS
	pause 5
	disappear ILEXFOREST_FARFETCHD5
	end

.Position5_Up:
	applymovement ILEXFOREST_FARFETCHD5, MovementData_Farfetched_Pos5_Pos4_Up
	appear ILEXFOREST_FARFETCHD4
	pause 5
	disappear ILEXFOREST_FARFETCHD5
	end

.Position5_Right:
	applymovement ILEXFOREST_FARFETCHD5, MovementData_Farfetched_Pos5_Pos4_Right
	appear ILEXFOREST_FARFETCHD4
	pause 5
	disappear ILEXFOREST_FARFETCHD5
	end

FarfetchdPosition6:
	scall FarfetchdCryAndCheckFacing
	ifequal RIGHT, .Position6_Right
	applymovement ILEXFOREST_FARFETCHD6, MovementData_Farfetched_Pos6_Pos7
	appear ILEXFOREST_LASS
	pause 5
	disappear ILEXFOREST_FARFETCHD6
	end

.Position6_Right:
	applymovement ILEXFOREST_FARFETCHD6, MovementData_Farfetched_Pos6_Pos5
	appear ILEXFOREST_FARFETCHD5
	pause 5
	disappear ILEXFOREST_FARFETCHD6
	end

FarfetchdPosition7:
	scall FarfetchdCryAndCheckFacing
	ifequal DOWN, .Position7_Down
	ifequal LEFT, .Position7_Left
	applymovement ILEXFOREST_LASS, MovementData_Farfetched_Pos7_Pos8
	appear ILEXFOREST_BUG_CATCHER2
	pause 5
	disappear ILEXFOREST_LASS
	end

.Position7_Left:
	applymovement ILEXFOREST_LASS, MovementData_Farfetched_Pos7_Pos6
	appear ILEXFOREST_FARFETCHD6
	pause 5
	disappear ILEXFOREST_LASS
	end

.Position7_Down:
	applymovement ILEXFOREST_LASS, MovementData_Farfetched_Pos7_Pos5
	appear ILEXFOREST_FARFETCHD5
	pause 5
	disappear ILEXFOREST_LASS
	end

FarfetchdPosition8:
	scall FarfetchdCryAndCheckFacing
	ifequal UP, .Position8_Up
	ifequal LEFT, .Position8_Left
	ifequal RIGHT, .Position8_Right
	applymovement ILEXFOREST_BUG_CATCHER2, MovementData_Farfetched_Pos8_Pos9
	appear ILEXFOREST_POKE_BALL
	pause 5
	disappear ILEXFOREST_BUG_CATCHER2
	end

.Position8_Right:
	applymovement ILEXFOREST_BUG_CATCHER2, MovementData_Farfetched_Pos8_Pos7
	appear ILEXFOREST_LASS
	pause 5
	disappear ILEXFOREST_BUG_CATCHER2
	end

.Position8_Up:
.Position8_Left:
	applymovement ILEXFOREST_BUG_CATCHER2, MovementData_Farfetched_Pos8_Pos2
	appear ILEXFOREST_BUG_CATCHER
	pause 5
	disappear ILEXFOREST_BUG_CATCHER2
	end

FarfetchdPosition9:
	scall FarfetchdCryAndCheckFacing
	ifequal DOWN, .Position9_Down
	ifequal RIGHT, .Position9_Right
	applymovement ILEXFOREST_POKE_BALL, MovementData_Farfetched_Pos9_Pos10
	appear ILEXFOREST_SILVER_TROPHY
	pause 5
	disappear ILEXFOREST_POKE_BALL
	appear ILEXFOREST_BLACK_BELT
	setevent EVENT_CHARCOAL_KILN_BOSS
	setevent EVENT_HERDED_FARFETCHD
	end

.Position9_Right:
	applymovement ILEXFOREST_POKE_BALL, MovementData_Farfetched_Pos9_Pos8_Right
	appear ILEXFOREST_BUG_CATCHER2
	pause 5
	disappear ILEXFOREST_POKE_BALL
	end

.Position9_Down:
	applymovement ILEXFOREST_POKE_BALL, MovementData_Farfetched_Pos9_Pos8_Down
	appear ILEXFOREST_BUG_CATCHER2
	pause 5
	disappear ILEXFOREST_POKE_BALL
	end

FarfetchdPosition10:
	faceplayer
	opentext
	writetext Text_Kwaaaa
	cry FARFETCH_D
	waitbutton
	closetext
	end

FarfetchdCryAndCheckFacing:
	faceplayer
	opentext
	writetext Text_Kwaaaa
	cry FARFETCH_D
	waitbutton
	closetext
	readvar VAR_FACING
	end

IlexForestCharcoalMasterScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HM01_CUT
	iftrue IlexForestCharcoalMasterScript_AlreadyGotCut
	writetext Text_CharcoalMasterIntro
	promptbutton
	verbosegiveitem HM_CUT
	setevent EVENT_GOT_HM01_CUT
	writetext Text_CharcoalMasterOutro
	waitbutton
	closetext
	setevent EVENT_ILEX_FOREST_APPRENTICE
	end

IlexForestCharcoalMasterScript_AlreadyGotCut:
	writetext Text_CharcoalMasterTalkAfter
	waitbutton
	closetext
	end

IlexForestSignpost:
	jumptext IlexForestSignpostText

	jumptext Text_IlexForestShrine

MovementData_Farfetchd_Pos1_Pos2:
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	step_end

MovementData_Farfetchd_Pos2_Pos3:
	big_step UP
	big_step UP
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step DOWN
	step_end

MovementData_Farfetchd_Pos2_Pos8:
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	step_end

MovementData_Farfetchd_Pos3_Pos4:
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	step_end

MovementData_Farfetchd_Pos3_Pos2:
	big_step UP
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step LEFT
	step_end

MovementData_Farfetchd_Pos4_Pos5:
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	step_end

MovementData_Farfetchd_Pos4_Pos3:
	big_step LEFT
	jump_step LEFT
	big_step LEFT
	big_step LEFT
	step_end

MovementData_Farfetchd_Pos5_Pos6:
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	big_step DOWN
	step_end

MovementData_Farfetchd_Pos5_Pos7:
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step LEFT
	step_end

MovementData_Farfetched_Pos5_Pos4_Up:
	big_step UP
	big_step UP
	big_step UP
	big_step RIGHT
	big_step UP
	step_end

MovementData_Farfetched_Pos5_Pos4_Right:
	big_step RIGHT
	turn_head UP
	step_sleep 1
	turn_head DOWN
	step_sleep 1
	turn_head UP
	step_sleep 1
	big_step DOWN
	big_step DOWN
	fix_facing
	jump_step UP
	step_sleep 8
	step_sleep 8
	remove_fixed_facing
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	step_end

MovementData_Farfetched_Pos6_Pos7:
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step UP
	big_step UP
	big_step RIGHT
	big_step UP
	big_step UP
	step_end

MovementData_Farfetched_Pos6_Pos5:
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	step_end

MovementData_Farfetched_Pos7_Pos8:
	big_step UP
	big_step UP
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step LEFT
	step_end

MovementData_Farfetched_Pos7_Pos6:
	big_step DOWN
	big_step DOWN
	big_step LEFT
	big_step DOWN
	big_step DOWN
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	step_end

MovementData_Farfetched_Pos7_Pos5:
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	step_end

MovementData_Farfetched_Pos8_Pos9:
	big_step DOWN
	big_step LEFT
	big_step DOWN
	big_step DOWN
	big_step DOWN
	step_end

MovementData_Farfetched_Pos8_Pos7:
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	step_end

MovementData_Farfetched_Pos8_Pos2:
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	step_end

MovementData_Farfetched_Pos9_Pos10:
	big_step LEFT
	big_step LEFT
	fix_facing
	jump_step RIGHT
	step_sleep 8
	step_sleep 8
	remove_fixed_facing
	big_step LEFT
	big_step LEFT
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	step_end

MovementData_Farfetched_Pos9_Pos8_Right:
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	step_end

MovementData_Farfetched_Pos9_Pos8_Down:
	big_step LEFT
	big_step LEFT
	fix_facing
	jump_step RIGHT
	step_sleep 8
	step_sleep 8
	remove_fixed_facing
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	step_end

IlexForestApprenticeIntroText:
	text "Oh, man… My boss"
	line "is going to be"
	cont "steaming…"

	para "The FARFETCH'D"
	line "that CUTS trees"

	para "for charcoal took"
	line "off on me."

	para "I can't go looking"
	line "for it here in the"
	cont "ILEX FOREST."

	para "It's too big, dark"
	line "and scary for me…"
	done

IlexForestApprenticeAfterText:
	text "Wow! Thanks a"
	line "whole bunch!"

	para "My boss's #MON"
	line "won't obey me be-"
	cont "cause I don't have"
	cont "a BADGE."
	done

Text_ItsTheMissingPokemon:
	text "It's the missing"
	line "#MON!"
	done

Text_Kwaaaa:
	text "FARFETCH'D: Kwaa!"
	done

Text_CharcoalMasterIntro:
	text "Hey, I heard you"
	line "saved all those"

	para "DELIBIRD back in"
	line "AZALEA."

	para "As a token of my"
	line "appreciation, I"
	cont "want you to have"
	cont "this HM."
	done

Text_CharcoalMasterOutro:
	text "That's the CUT HM."
	line "Teach that to a"

	para "#MON to clear"
	line "small trees."

	para "Of course, you"
	line "have to have the"

	para "GYM BADGE from"
	line "AZALEA to use it."
	done

Text_CharcoalMasterTalkAfter:
	text "You should look "
	line "around in the"
	cont "forest. "

	para "People drop items"
	line "here all the time"
	cont "around here! "
	done

IlexForestSignpostText:
	text "ILEX FOREST is"
	line "so overgrown with"

	para "trees that you"
	line "can't see the sky."

	para "Please watch out"
	line "for items that may"
	cont "have been dropped."
	done

Text_IlexForestShrine:
	text "ILEX FOREST"
	line "SHRINE…"

	para "It's in honor of"
	line "the forest's"
	cont "protector…"
	done

IlexForestHeadbuttGuyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM02_HEADBUTT
	iftrue IlexForestHeadbuttGuyScript_AlreadyGotHeadbutt
	writetext Text_HeadbuttIntro
	promptbutton
	verbosegiveitem TM_HEADBUTT
	iffalse IlexForestHeadbuttGuyScript_BagFull
	setevent EVENT_GOT_TM02_HEADBUTT

IlexForestHeadbuttGuyScript_AlreadyGotHeadbutt:
	writetext Text_HeadbuttOutro
	waitbutton

IlexForestHeadbuttGuyScript_BagFull:
	closetext
	end

IlexForestRevive:
	itemball REVIVE
	hiddenitem ETHER, EVENT_ILEX_FOREST_HIDDEN_ETHER

IlexForestHiddenSuperPotion:
	hiddenitem SUPER_POTION, EVENT_ILEX_FOREST_HIDDEN_SUPER_POTION

IlexForestHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_ILEX_FOREST_HIDDEN_FULL_HEAL

IlexForestBoulder: ; unreferenced
	jumpstd StrengthBoulderScript

Text_HeadbuttIntro:
	text "Oh, you're a"
	line "travelling trainer"
	cont "aren't you?"

	para "This TM should"
	line "come in handy for"
	cont "you! "
	done

Text_HeadbuttOutro:
	text "TM02 is HEADBUTT. "

	para "Shake those small"
	line "trees, and #MON"
	cont "fall out!  "
	done

IlexForestBrightpowder:
	itemball BRIGHTPOWDER

IlexForest_MapScripts:
IlexForest_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  1,  5, ROUTE_34_ILEX_FOREST_GATE, 3
	warp_event 13, 46, ILEX_FOREST_AZALEA_GATE, 1
	warp_event 13, 47, ILEX_FOREST_AZALEA_GATE, 2

	def_coord_events

	def_bg_events
	bg_event  3, 17, BGEVENT_READ, IlexForestSignpost
	bg_event 27, 38, BGEVENT_READ, IlexForestMossRockScript
	bg_event 26, 12, BGEVENT_ITEM, IlexForestHiddenSuperPotion
	bg_event 7, 6, BGEVENT_ITEM, IlexForestHiddenFullHeal
	bg_event  8, 22, BGEVENT_READ, IlexForestShrineScript

	def_object_events
	object_event 8, 24, SPRITE_KURT, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BEAT_FALKNER
	object_event 17, 29, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherNick, -1
	object_event 5, 43, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerYoungsterJames, -1
	object_event 29, 55, SPRITE_BIRD, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, FarfetchdPosition4, -1
	object_event 28, 55, SPRITE_BIRD, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, FarfetchdPosition5, -1
	object_event 27, 55, SPRITE_BIRD, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, FarfetchdPosition6, -1
	object_event 3, 18, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerLassSarah, -1
	object_event 26, 1, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherZach, -1
	object_event 17, 7, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, IlexForestBrightpowder, EVENT_ILEX_FOREST_FARFETCHD_1
	object_event 8, 22, SPRITE_SILVER_TROPHY, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_OW_GREEN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BEAT_FALKNER
	object_event 9, 17, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, IlexForestMoveTutorScript, -1
	object_event 6, 28, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, IlexForestCharcoalMasterScript, EVENT_ILEX_FOREST_APPRENTICE
	object_event 8, 6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerLassMelody, -1
	object_event 20, 32, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, IlexForestRevive, EVENT_ILEX_FOREST_REVIVE

IlexForestShrineScript:
	opentext
	checkevent EVENT_BEAT_SWIMMERM_GEORGE
	iftrue IlexForestInspectShrineScript
	checkevent EVENT_BEAT_SWIMMERM_CHARLIE
	iffalse IlexForestInspectShrineScript
	checkitem GS_BALL
	iffalse IlexForestInspectShrineScript
	writetext IlexForestShrineSignText
	waitbutton
	closetext
	takeitem GS_BALL, 1
	cry CELEBI
	appear ILEXFOREST_SILVER_TROPHY
	opentext
	writetext IlexForestPlayerSurprisedText
	waitbutton
	closetext
	setlasttalked -1
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon CELEBI, 30
	startbattle
	disappear ILEXFOREST_SILVER_TROPHY
	appear ILEXFOREST_KURT
	reloadmapafterbattle
	turnobject PLAYER, DOWN
	opentext
	writetext IlexForestKurtCongratulationsText
	waitbutton
	closetext
	disappear ILEXFOREST_KURT
	setevent EVENT_BEAT_SWIMMERM_GEORGE
	end

IlexForestInspectShrineScript:
	writetext Text_IlexForestShrine
	waitbutton
	closetext
	end

IlexForestShrineSignText:
	text "ILEX FOREST"
	line "SHRINE"

	para "It's in honor of"
	line "the forest's"
	cont "protector."

	para "Hey!"

	para "It looks like the"
	line "GS BALL would fit"
	cont "in this slot."

	para "<PLAYER> put the"
	line "GS BALL inside the"
	cont "shrine."
	done

IlexForestPlayerSurprisedText:
	text "<PLAYER>: !"
	done

IlexForestKurtCongratulationsText:
	text "KURT: <PLAYER>!"
	line "You did it!"

	para "You have restored"
	line "balance to ILEX"
	cont "FOREST."

	para "We cannot thank"
	line "you enough for"
	cont "setting things"
	cont "right."

	para "But I need to get"
	line "inside from the"
	cont "cold."

	para "Take care,"
	line "<PLAYER>!"

	para "KURT used an"
	line "ESCAPE ROPE."
	done

IlexForestMoveTutorScript:
	faceplayer
	setval MEGAHORN
	callasm GetTutorMoveName
	opentext
	writetext IlexForestMoveTutorOfferText
	yesorno
	iffalse IlexForestDeclineMoveTutorScript
	writetext IlexForestMoveTutorCostText
	yesorno
	iffalse IlexForestDeclineMoveTutorScript
	checkitem HEART_SCALE
	iffalse IlexForestChooseMoveScript
	writetext IlexForestMoveTutorChoosePokemonText
	promptbutton
	waitsfx
	special BillsGrandfather
	iffalse IlexForestDeclineMoveTutorScript
	ifequal NIDOKING, IlexForestLearnMoveScript
	ifequal RAPIDASH, IlexForestLearnMoveScript
	ifequal RHYHORN, IlexForestLearnMoveScript
	ifequal RHYDON, IlexForestLearnMoveScript
	ifequal GOLDEEN, IlexForestLearnMoveScript
	ifequal SEAKING, IlexForestLearnMoveScript
	ifequal HERACROSS, IlexForestLearnMoveScript
	writetext IlexForestMoveTutorCannotLearnText

IlexForestFinishTutorScript:
	waitbutton
	closetext
	end

IlexForestLearnMoveScript:
	callasm CheckAlreadyKnowsTutorMove
	iftrue IlexForestFinishTutorScript
	callasm FindEmptyTutorMoveSlot
	iftrue IlexForestReplaceMoveScript
	playsound SFX_SLOT_MACHINE_START
	pause 48
	callasm TeachTutorMove
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	pause 10
	special FadeInFromBlack
	opentext
	writetext IlexForestMoveTutorLearnedMoveText
	takeitem HEART_SCALE, 1
	playsound SFX_1ST_PLACE
	special WaitSFX
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	promptbutton
	writetext IlexForestMoveTutorFarewellText
	waitbutton
	closetext
	end

IlexForestDeclineMoveTutorScript:
	writetext IlexForestMoveTutorDeclinedText
	waitbutton
	closetext
	end

IlexForestChooseMoveScript:
	writetext IlexForestNoHeartScaleText
	waitbutton
	closetext
	end

IlexForestReplaceMoveScript:
	writetext IlexForestMoveTutorWantsToLearnText
	yesorno
	iffalse IlexForestStopLearningScript
	callasm LoadTutorMenuGFX
	disappear ILEXFOREST_YOUNGSTER2
	callasm ChooseTutorMoveToForget
	callasm ReplaceTutorMove
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	appear ILEXFOREST_YOUNGSTER2
	closetext
	faceplayer
	pause 10
	special FadeInFromBlack
	opentext
	writetext IlexForestMoveTutorForgotMoveText
	takeitem HEART_SCALE, 1
	playsound SFX_1ST_PLACE
	special WaitSFX
	promptbutton
	writetext IlexForestMoveTutorFarewellText
	waitbutton
	closetext
	end

IlexForestStopLearningScript:
	writetext IlexForestMoveTutorStopLearningText
	yesorno
	iffalse IlexForestReplaceMoveScript
	writetext IlexForestMoveTutorDeclinedText
	waitbutton
	closetext
	end

IlexForestMoveTutorOfferText:
	text "Hello, I am a"
	line "MOVE TUTOR."

	para "Want me to teach"
	line "@"
	text_ram wStringBuffer5
	text " to"
	cont "one of your"
	cont "#MON?"
	done

IlexForestMoveTutorDeclinedText:
	text "That's too bad."

	para "Come back if you"
	line "change your mind."
	done

IlexForestMoveTutorChoosePokemonText:
	text "Choose a #MON!"
	done

IlexForestNoHeartScaleText:
	text "I'm sorry, you"
	line "don't have a"
	cont "HEART SCALE…"
	done

IlexForestMoveTutorCostText:
	text "It will cost you a"
	line "HEART SCALE for me"
	cont "to teach a skill."

	para "Is that ok?"
	done

IlexForestMoveTutorCannotLearnText:
	text_ram wStringBuffer3
	text_start
	line "cannot learn"
	cont "@"
	text_ram wStringBuffer5
	text "!"
	done

IlexForestMoveTutorFarewellText:
	text "Come back to see"
	line "me any time!"
	done

IlexForestMoveTutorLearnedMoveText:
	text_ram wStringBuffer3
	text_start
	line "learned"
	cont "@"
	text_ram wStringBuffer5
	text "!"
	done

IlexForestMoveTutorForgotMoveText:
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

IlexForestMoveTutorWantsToLearnText:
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

IlexForestMoveTutorStopLearningText:
	text "Stop learning"
	line "@"
	text_ram wStringBuffer5
	text "?"
	done

TrainerBugCatcherZachSeenText:
	text "I always feel like"
	line "somebody's watchin"
	cont "me!"
	done

TrainerBugCatcherZachBeatenText:
	text "These woods are"
	line "scary!"
	done

TrainerBugCatcherZachScript:
	endifjustbattled
	jumptextfaceplayer IlexForestOldLegendText

IlexForestOldLegendText:
	text "I heard there is"
	line "an old haunted"

	para "house in the woods"
	line "somewhere."

	para "This guy told me"
	line "he went there a"
	cont "few months ago."
	done

TrainerBugCatcherNickSeenText:
	text "The bugs won't"
	line "come out and play!"

	para "Play with me in"
	line "their place!"
	done

TrainerBugCatcherNickBeatenText:
	text "It's too cold!"
	done

TrainerBugCatcherNickScript:
	endifjustbattled
	jumptextfaceplayer IlexForestBugsWontPlayText

IlexForestBugsWontPlayText:
	text "The bugs won't"
	line "play 'cause it's"
	cont "too cold out!"
	done

TrainerYoungsterJamesSeenText:
	text "Hey, check out my"
	line "ZIGZAGOON!"
	done

TrainerYoungsterJamesBeatenText:
	text "Hmpf, you're just"
	line "jealous!"
	done

TrainerYoungsterJamesScript:
	endifjustbattled
	jumptextfaceplayer IlexForestWantsGardevoirText

IlexForestWantsGardevoirText:
	text "I wish I had a"
	line "GARDEVOIR though…"

	para "…Y'know, because"
	line "they're good."

	para "N-not because I"
	line "think they're"
	cont "pretty or anything"
	cont "like that!"
	done

TrainerLassSarahSeenText:
	text "Have you heard of"
	line "the legendary"

	para "#MON that lives"
	line "in these woods?"
	done

TrainerLassSarahBeatenText:
	text "I know it's here!"
	done

TrainerLassSarahScript:
	endifjustbattled
	jumptextfaceplayer IlexForestShrineLegendText

IlexForestShrineLegendText:
	text "I'm sure the"
	line "legends are true!"

	para "CELEBI lives in"
	line "this forest!"
	done

TrainerLassMelodySeenText:
	text "It's so dark in"
	line "here! I swear it"
	cont "makes it colder!"
	done

TrainerLassMelodyBeatenText:
	text "Darn, even that"
	line "battle didn't warm"
	cont "me up…"
	done

TrainerLassMelodyScript:
	endifjustbattled
	jumptextfaceplayer IlexForestShouldHaveDressedWarmerText

IlexForestShouldHaveDressedWarmerText:
	text "I should've worn"
	line "something warmer"
	cont "today…"
	done

TrainerBugCatcherZach:
	trainer BUG_CATCHER, BUG_CATCHER_ZACH, EVENT_BEAT_BUG_CATCHER_ZACH, TrainerBugCatcherZachSeenText, TrainerBugCatcherZachBeatenText, 0, TrainerBugCatcherZachScript

TrainerBugCatcherNick:
	trainer BUG_CATCHER, BUG_CATCHER_NICK, EVENT_BEAT_BUG_CATCHER_NICK, TrainerBugCatcherNickSeenText, TrainerBugCatcherNickBeatenText, 0, TrainerBugCatcherNickScript

TrainerYoungsterJames:
	trainer YOUNGSTER, YOUNGSTER_JAMES, EVENT_BEAT_YOUNGSTER_JAMES, TrainerYoungsterJamesSeenText, TrainerYoungsterJamesBeatenText, 0, TrainerYoungsterJamesScript

TrainerLassSarah:
	trainer LASS, LASS_SARAH, EVENT_BEAT_LASS_SARAH, TrainerLassSarahSeenText, TrainerLassSarahBeatenText, 0, TrainerLassSarahScript

TrainerLassMelody:
	trainer LASS, LASS_MELODY, EVENT_BEAT_LASS_MELODY, TrainerLassMelodySeenText, TrainerLassMelodyBeatenText, 0, TrainerLassMelodyScript

IlexForestMossRockScript:
	opentext
	writetext IlexForestMossRockText
	yesorno
	iffalse IlexForestCloseMossRockScript
	callasm EvolveWithNugget
	reloadmap

IlexForestCloseMossRockScript:
	closetext
	end

IlexForestMossRockText:
	text "It's a glowing,"
	line "moss covered rock."

	para "Expose a #MON"
	line "to it?"
	done
