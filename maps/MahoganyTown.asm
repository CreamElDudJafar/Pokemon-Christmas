DEF MAHOGANYTOWN_RAGECANDYBAR_PRICE EQU 300

	object_const_def
	const MAHOGANYTOWN_POKEFAN_M
	const MAHOGANYTOWN_GRAMPS
	const MAHOGANYTOWN_FISHER
	const MAHOGANYTOWN_LASS

MahoganyTown_MapScripts:
	def_scene_scripts
	scene_script MahoganyTownNoop1Scene, SCENE_MAHOGANYTOWN_TRY_RAGECANDYBAR
	scene_script MahoganyTownNoop2Scene, SCENE_MAHOGANYTOWN_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, MahoganyTownFlypointCallback

MahoganyTownNoop1Scene:
	end

MahoganyTownNoop2Scene:
	end

MahoganyTownFlypointCallback:
	setflag ENGINE_FLYPOINT_MAHOGANY
	endcallback

MahoganyTownTryARageCandyBarScript:
	showemote EMOTE_SHOCK, MAHOGANYTOWN_POKEFAN_M, 15
	applymovement MAHOGANYTOWN_POKEFAN_M, MahoganyTownRageCandyBarMerchantBlocksYouMovement
	follow PLAYER, MAHOGANYTOWN_POKEFAN_M
	applymovement PLAYER, MahoganyTownPlayerStepLeftMovement
	stopfollow
	turnobject PLAYER, RIGHT
	scall RageCandyBarMerchantScript
	applymovement MAHOGANYTOWN_POKEFAN_M, MahoganyTownRageCandyBarMerchantReturnsMovement
	end

	faceplayer

RageCandyBarMerchantScript:
	checkevent EVENT_CLEARED_ROCKET_HIDEOUT
	iftrue RageCandyBarMerchantScript_ClearedRocketHideout
	scall RageCandyBarMerchantScript_SellRageCandyBars
	end

RageCandyBarMerchantScript_ClearedRocketHideout:
	opentext
	writetext RageCandyBarMerchantSoldOutText
	waitbutton
	closetext
	end

RageCandyBarMerchantScript_SellRageCandyBars:
	opentext
	writetext RageCandyBarMerchantTryOneText
	special PlaceMoneyTopRight
	yesorno
	iffalse RageCandyBarMerchantScript_Refused
	checkmoney YOUR_MONEY, MAHOGANYTOWN_RAGECANDYBAR_PRICE
	ifequal HAVE_LESS, RageCandyBarMerchantScript_NotEnoughMoney
	giveitem RAGECANDYBAR, 1
	iffalse RageCandyBarMerchantScript_NoRoom
	waitsfx
	playsound SFX_TRANSACTION
	takemoney YOUR_MONEY, MAHOGANYTOWN_RAGECANDYBAR_PRICE
	special PlaceMoneyTopRight
	writetext RageCandyBarMerchantSavorItText
	waitbutton
	closetext
	end

RageCandyBarMerchantScript_NotEnoughMoney:
	writetext RageCandyBarMerchantNotEnoughMoneyText
	waitbutton
	closetext
	end

RageCandyBarMerchantScript_Refused:
	writetext RageCandyBarMerchantRefusedText
	waitbutton
	closetext
	end

RageCandyBarMerchantScript_NoRoom:
	writetext RageCandyBarMerchantNoRoomText
	waitbutton
	closetext
	end

MahoganyTownGrampsScript:
	faceplayer
	opentext
	checkevent EVENT_CLEARED_ROCKET_HIDEOUT
	iftrue MahoganyTownGrampsScript_ClearedRocketHideout
	writetext MahoganyTownGrampsText
	waitbutton
	closetext
	end

MahoganyTownGrampsScript_ClearedRocketHideout:
	writetext MahoganyTownGrampsText_ClearedRocketHideout
	waitbutton
	closetext
	end

MahoganyTownFisherScript:
	jumptextfaceplayer MahoganyTownFisherText

MahoganyTownLassScript:
	jumptextfaceplayer MahoganyTownLassText

MahoganyTownSign:
	jumptext MahoganyTownSignText

MahoganyTownRagecandybarSign:
	jumptext MahoganyTownRagecandybarSignText

MahoganyGymSign:
	jumptext MahoganyGymSignText

MahoganyTownPokecenterSign:
	jumpstd PokecenterSignScript

MahoganyTownMartSign: ; unreferenced
	jumpstd MartSignScript

MahoganyTownPlayerStepLeftMovement:
	step LEFT
	step_end

MahoganyTownRageCandyBarMerchantBlocksYouMovement:
	step RIGHT
	step DOWN
	turn_head LEFT
	step_end

MahoganyTownRageCandyBarMerchantReturnsMovement:
	step UP
	turn_head DOWN
	step_end

RageCandyBarMerchantTryOneText:
	text "Hi, sonny boy! I"
	line "see you're new in"
	cont "MAHOGANY TOWN."

	para "Since you're new,"
	line "you should try a"

	para "yummy RAGECANDY-"
	line "BAR!"

	para "Right now, it can"
	line "be yours for just"
	cont "¥{d:MAHOGANYTOWN_RAGECANDYBAR_PRICE}! Want one?"
	done

RageCandyBarMerchantSavorItText:
	text "Good! Savor it!"
	done

RageCandyBarMerchantNotEnoughMoneyText:
	text "You don't have"
	line "enough money."
	done

RageCandyBarMerchantRefusedText:
	text "Oh, fine then…"
	done

RageCandyBarMerchantNoRoomText:
	text "You don't have"
	line "room for this."
	done

RageCandyBarMerchantSoldOutText:
	text "RAGECANDYBAR's"
	line "sold out."

	para "I'm packing up."
	line "Don't bother me,"
	cont "sonny boy."
	done

MahoganyTownGrampsText:
	text "Are you off to see"
	line "the GYARADOS ram-"
	cont "page at the LAKE?"
	done

MahoganyTownGrampsText_ClearedRocketHideout:
	text "MAGIKARP have"
	line "returned to LAKE"
	cont "OF RAGE."

	para "That should be"
	line "good news for the"
	cont "anglers there."
	done

MahoganyTownFisherText:
	text "Since you came"
	line "this far, take the"

	para "time to do some"
	line "sightseeing."

	para "You should head"
	line "north and check"

	para "out LAKE OF RAGE"
	line "right now."
	done

MahoganyTownLassText:
	text "Visit Grandma's"
	line "shop. She sells"

	para "stuff that nobody"
	line "else has."
	done

MahoganyTownSignText:
	text "MAHOGANY TOWN"

	para "Welcome to the"
	line "Home of the Ninja"
	done

MahoganyTownRagecandybarSignText:
	text "While Visiting"
	line "MAHOGANY TOWN, Try"
	cont "a RAGECANDYBAR!"
	done

MahoganyGymSignText:
	text "MAHOGANY TOWN"
	line "#MON GYM"
	cont "LEADER: PRYCE"

	para "The Teacher of"
	line "Winter's Harshness"
	done

MahoganyTown_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 11,  7, MAHOGANY_MART_1F, 1
	warp_event 17,  7, MAHOGANY_RED_GYARADOS_SPEECH_HOUSE, 1
	warp_event 6, 14, MAHOGANY_GYM, 1
	warp_event 15, 13, MAHOGANY_POKECENTER_1F, 1
	warp_event  9,  1, ROUTE_43_MAHOGANY_GATE, 3

	def_coord_events
	coord_event 1, 1, SCENE_MAHOGANYTOWN_TRY_RAGECANDYBAR, MahoganyTownTryARageCandyBarScript
	coord_event 1, 2, SCENE_MAHOGANYTOWN_TRY_RAGECANDYBAR, MahoganyTownTryARageCandyBarScript

	def_bg_events
	bg_event 14, 8, BGEVENT_READ, MahoganyTownSign
	bg_event  9,  7, BGEVENT_READ, MahoganyTownRagecandybarSign
	bg_event 4, 14, BGEVENT_READ, MahoganyGymSign
	bg_event 16, 13, BGEVENT_READ, MahoganyTownPokecenterSign

	def_object_events
	object_event 12, 2, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MahoganyTownMoveTutorScript, EVENT_MAHOGANY_TOWN_POKEFAN_M_BLOCKS_EAST
	object_event  6,  9, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MahoganyTownGrampsScript, -1
	object_event 6, 15, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, MahoganyTownFisherScript, EVENT_LAKE_OF_RAGE_RED_GYARADOS
	object_event 13, 13, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MahoganyTownLassScript, -1

MahoganyTownMoveTutorScript:
	faceplayer
	setval 82
	callasm GetTutorMoveName
	opentext
	writetext MahoganyTownMoveTutorOfferText
	yesorno
	iffalse MahoganyTownDeclineMoveTutorScript
	writetext MahoganyTownMoveTutorCostText
	yesorno
	iffalse MahoganyTownDeclineMoveTutorScript
	checkitem HEART_SCALE
	iffalse MahoganyTownChooseMoveScript
	writetext MahoganyTownMoveTutorChoosePokemonText
	promptbutton
	waitsfx
	special BillsGrandfather
	iffalse MahoganyTownDeclineMoveTutorScript
	ifequal CHARMANDER, MahoganyTownLearnMoveScript
	ifequal CHARMELEON, MahoganyTownLearnMoveScript
	ifequal CHARIZARD, MahoganyTownLearnMoveScript
	ifequal GROWLITHE, MahoganyTownLearnMoveScript
	ifequal ARCANINE, MahoganyTownLearnMoveScript
	ifequal GYARADOS, MahoganyTownLearnMoveScript
	ifequal LAPRAS, MahoganyTownLearnMoveScript
	ifequal AERODACTYL, MahoganyTownLearnMoveScript
	ifequal DRATINI, MahoganyTownLearnMoveScript
	ifequal DRAGONAIR, MahoganyTownLearnMoveScript
	ifequal DRAGONITE, MahoganyTownLearnMoveScript
	ifequal TOTODILE, MahoganyTownLearnMoveScript
	ifequal CROCONAW, MahoganyTownLearnMoveScript
	ifequal FERALIGATR, MahoganyTownLearnMoveScript
	ifequal HOUNDOUR, MahoganyTownLearnMoveScript
	ifequal HOUNDOOM, MahoganyTownLearnMoveScript
	ifequal KINGDRA, MahoganyTownLearnMoveScript
	writetext MahoganyTownMoveTutorCannotLearnText

MahoganyTownFinishTutorScript:
	waitbutton
	closetext
	end

MahoganyTownLearnMoveScript:
	callasm CheckAlreadyKnowsTutorMove
	iftrue MahoganyTownFinishTutorScript
	callasm FindEmptyTutorMoveSlot
	iftrue MahoganyTownReplaceMoveScript
	playsound SFX_SLOT_MACHINE_START
	pause 48
	callasm TeachTutorMove
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	pause 10
	special FadeInFromBlack
	opentext
	writetext MahoganyTownMoveTutorLearnedMoveText
	takeitem HEART_SCALE, 1
	playsound SFX_1ST_PLACE
	special WaitSFX
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	promptbutton
	writetext MahoganyTownMoveTutorFarewellText
	waitbutton
	closetext
	end

MahoganyTownDeclineMoveTutorScript:
	writetext MahoganyTownMoveTutorDeclinedText
	waitbutton
	closetext
	end

MahoganyTownChooseMoveScript:
	writetext MahoganyTownNoHeartScaleText
	waitbutton
	closetext
	end

MahoganyTownReplaceMoveScript:
	writetext MahoganyTownMoveTutorWantsToLearnText
	yesorno
	iffalse MahoganyTownStopLearningScript
	callasm LoadTutorMenuGFX
	disappear MAHOGANYTOWN_POKEFAN_M
	callasm ChooseTutorMoveToForget
	callasm ReplaceTutorMove
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	appear MAHOGANYTOWN_POKEFAN_M
	closetext
	faceplayer
	pause 10
	special FadeInFromBlack
	opentext
	writetext MahoganyTownMoveTutorForgotMoveText
	takeitem HEART_SCALE, 1
	playsound SFX_1ST_PLACE
	special WaitSFX
	promptbutton
	writetext MahoganyTownMoveTutorFarewellText
	waitbutton
	closetext
	end

MahoganyTownStopLearningScript:
	writetext MahoganyTownMoveTutorStopLearningText
	yesorno
	iffalse MahoganyTownReplaceMoveScript
	writetext MahoganyTownMoveTutorDeclinedText
	waitbutton
	closetext
	end

MahoganyTownMoveTutorOfferText:
	text "Hello, I am a"
	line "MOVE TUTOR."

	para "Want me to teach"
	line "@"
	text_ram wStringBuffer5
	text " to"
	cont "one of your"
	cont "#MON?"
	done

MahoganyTownMoveTutorDeclinedText:
	text "That's too bad."

	para "Come back if you"
	line "change your mind."
	done

MahoganyTownMoveTutorChoosePokemonText:
	text "Choose a #MON!"
	done

MahoganyTownNoHeartScaleText:
	text "I'm sorry, you"
	line "don't have a"
	cont "HEART SCALE…"
	done

MahoganyTownMoveTutorCostText:
	text "It will cost you a"
	line "HEART SCALE for me"
	cont "to teach a skill."

	para "Is that ok?"
	done

MahoganyTownMoveTutorCannotLearnText:
	text_ram wStringBuffer3
	text_start
	line "cannot learn"
	cont "@"
	text_ram wStringBuffer5
	text "!"
	done

MahoganyTownMoveTutorFarewellText:
	text "Come back to see"
	line "me any time!"
	done

MahoganyTownMoveTutorLearnedMoveText:
	text_ram wStringBuffer3
	text_start
	line "learned"
	cont "@"
	text_ram wStringBuffer5
	text "!"
	done

MahoganyTownMoveTutorForgotMoveText:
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

MahoganyTownMoveTutorWantsToLearnText:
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

MahoganyTownMoveTutorStopLearningText:
	text "Stop learning"
	line "@"
	text_ram wStringBuffer5
	text "?"
	done
