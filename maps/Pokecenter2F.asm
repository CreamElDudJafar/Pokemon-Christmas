	object_const_def
	const POKECENTER2F_BEAUTY
	const POKECENTER2F_BEAUTY2
	const POKECENTER2F_BEAUTY3
	const POKECENTER2F_GENTLEMAN
	const POKECENTER2F_RED
	const POKECENTER2F_COOLTRAINER_M

Pokecenter2F_MapScripts:
	def_scene_scripts
	scene_script Pokecenter2FCheckMysteryGiftScene, SCENE_POKECENTER2F_CHECK_MYSTERY_GIFT
	scene_script Pokecenter2FLeaveTradeCenterScene, SCENE_POKECENTER2F_LEAVE_TRADE_CENTER
	scene_script Pokecenter2FLeaveColosseumScene,   SCENE_POKECENTER2F_LEAVE_COLOSSEUM
	scene_script Pokecenter2FLeaveTimeCapsuleScene, SCENE_POKECENTER2F_LEAVE_TIME_CAPSULE

	def_callbacks

Pokecenter2FCheckMysteryGiftScene:
	special CheckMysteryGift
	ifequal 0, Pokecenter2FCheckMysteryGiftScene_done
	clearevent EVENT_MYSTERY_GIFT_DELIVERY_GUY
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	iftrue Pokecenter2FCheckMysteryGiftScene_done
	sdefer Pokecenter2F_AppearMysteryGiftDeliveryGuy

Pokecenter2FCheckMysteryGiftScene_done:
	end

Pokecenter2FLeaveTradeCenterScene:
	sdefer Script_LeftCableTradeCenter
	end

Pokecenter2FLeaveColosseumScene:
	sdefer Script_LeftCableColosseum
	end

Pokecenter2FLeaveTimeCapsuleScene:
	sdefer Script_LeftTimeCapsule
	end

Pokecenter2F_AppearMysteryGiftDeliveryGuy:
	appear POKECENTER2F_GENTLEMAN
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_2
	end

Script_TradeCenterClosed:
	faceplayer
	opentext
	writetext Text_TradeRoomClosed
	waitbutton
	closetext
	end

Script_BattleRoomClosed:
	faceplayer
	opentext
	writetext Text_BattleRoomClosed
	waitbutton
	closetext
	end

	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iffalse Script_TradeCenterClosed
	special SetBitsForLinkTradeRequest
	opentext
	writetext Text_TradeReceptionistIntro
	yesorno
	iffalse LinkReceptionistScript_Trade_AbortLink
	writetext Text_PleaseWait
	special WaitForLinkedFriend
	iffalse LinkReceptionistScript_Trade_FriendNotReady
	writetext Text_MustSaveGame
	yesorno
	iffalse LinkReceptionistScript_Trade_DidNotSave
	special TryQuickSave
	iffalse LinkReceptionistScript_Trade_DidNotSave
	writetext Text_PleaseWait
	special CheckLinkTimeout_Receptionist
	iffalse LinkReceptionistScript_Trade_LinkTimedOut
	readmem wOtherPlayerLinkMode
	iffalse LinkReceptionistScript_Trade_LinkedToFirstGen
	special CheckBothSelectedSameRoom
	iffalse LinkReceptionistScript_Trade_IncompatibleRooms
	writetext Text_PleaseComeIn
	waitbutton
	closetext
	applymovementlasttalked Pokecenter2FMovementData_ReceptionistWalksUpAndLeft_LookRight
	applymovement PLAYER, Pokecenter2FMovementData_PlayerTakesThreeStepsUp
	warpcheck
	end

LinkReceptionistScript_Trade_FriendNotReady:
	special WaitForOtherPlayerToExit
	writetext YourFriendIsNotReadyText
	closetext
	end

LinkReceptionistScript_Trade_LinkedToFirstGen:
	special FailedLinkToPast
	writetext Text_CantLinkToThePast
	special CloseLink
	closetext
	end

LinkReceptionistScript_Trade_IncompatibleRooms:
	writetext Text_IncompatibleRooms
	special CloseLink
	closetext
	end

LinkReceptionistScript_Trade_LinkTimedOut:
	writetext Text_LinkTimedOut
	sjump LinkReceptionistScript_Trade_AbortLink

LinkReceptionistScript_Trade_DidNotSave:
	writetext Text_PleaseComeAgain

LinkReceptionistScript_Trade_AbortLink:
	special WaitForOtherPlayerToExit
	closetext
	end
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iffalse Script_BattleRoomClosed
	special SetBitsForBattleRequest
	opentext
	writetext Text_BattleReceptionistIntro
	yesorno
	iffalse LinkReceptionistScript_Battle_AbortLink
	writetext Text_PleaseWait
	special WaitForLinkedFriend
	iffalse LinkReceptionistScript_Battle_FriendNotReady
	writetext Text_MustSaveGame
	yesorno
	iffalse LinkReceptionistScript_Battle_DidNotSave
	special TryQuickSave
	iffalse LinkReceptionistScript_Battle_DidNotSave
	writetext Text_PleaseWait
	special CheckLinkTimeout_Receptionist
	iffalse LinkReceptionistScript_Battle_LinkTimedOut
	readmem wOtherPlayerLinkMode
	iffalse LinkReceptionistScript_Battle_LinkedToFirstGen
	special CheckBothSelectedSameRoom
	iffalse LinkReceptionistScript_Battle_IncompatibleRooms
	writetext Text_PleaseComeIn
	waitbutton
	closetext
	applymovementlasttalked Pokecenter2FMovementData_ReceptionistWalksUpAndLeft_LookRight
	applymovement PLAYER, Pokecenter2FMovementData_PlayerTakesThreeStepsUp
	warpcheck
	end

LinkReceptionistScript_Battle_FriendNotReady:
	special WaitForOtherPlayerToExit
	writetext YourFriendIsNotReadyText
	closetext
	end

LinkReceptionistScript_Battle_LinkedToFirstGen:
	special FailedLinkToPast
	writetext Text_CantLinkToThePast
	special CloseLink
	closetext
	end

LinkReceptionistScript_Battle_IncompatibleRooms:
	writetext Text_IncompatibleRooms
	special CloseLink
	closetext
	end

LinkReceptionistScript_Battle_LinkTimedOut:
	writetext Text_LinkTimedOut
	sjump LinkReceptionistScript_Battle_AbortLink

LinkReceptionistScript_Battle_DidNotSave:
	writetext Text_PleaseComeAgain

LinkReceptionistScript_Battle_AbortLink:
	special WaitForOtherPlayerToExit
	closetext
	end

Script_TimeCapsuleClosed:
	faceplayer
	opentext
	writetext Text_TimeCapsuleClosed
	waitbutton
	closetext
	end

LinkReceptionistScript_TimeCapsule:
	checkevent EVENT_MET_BILL
	iftrue Script_TimeCapsuleClosed
	checkflag ENGINE_TIME_CAPSULE
	iftrue Script_TimeCapsuleClosed
	special SetBitsForTimeCapsuleRequest
	faceplayer
	opentext
	writetext Text_TimeCapsuleReceptionistIntro
	yesorno
	iffalse LinkReceptionistScript_TimeCapsule_Cancel
	special CheckTimeCapsuleCompatibility
	ifequal 1, LinkReceptionistScript_TimeCapsule_MonTooNew
	ifequal 2, LinkReceptionistScript_TimeCapsule_MonMoveTooNew
	ifequal 3, LinkReceptionistScript_TimeCapsule_MonHasMail
	writetext Text_PleaseWait
	special WaitForLinkedFriend
	iffalse LinkReceptionistScript_TimeCapsule_FriendNotReady
	writetext Text_MustSaveGame
	yesorno
	iffalse LinkReceptionistScript_TimeCapsule_DidNotSave
	special TryQuickSave
	iffalse LinkReceptionistScript_TimeCapsule_DidNotSave
	writetext Text_PleaseWait
	special CheckLinkTimeout_Receptionist
	iffalse LinkReceptionistScript_TimeCapsule_LinkTimedOut
	readmem wOtherPlayerLinkMode
	iffalse LinkReceptionistScript_TimeCapsule_OK
	special CheckBothSelectedSameRoom
	writetext Text_IncompatibleRooms
	special CloseLink
	closetext
	end

LinkReceptionistScript_TimeCapsule_OK:
	special EnterTimeCapsule
	writetext Text_PleaseComeIn
	waitbutton
	closetext
	readvar VAR_FACING
	ifequal LEFT, LinkReceptionistScript_TimeCapsule_FacingLeft
	ifequal RIGHT, LinkReceptionistScript_TimeCapsule_FacingRight
	applymovementlasttalked Pokecenter2FMovementData_ReceptionistStepsLeftLooksDown
	applymovement PLAYER, Pokecenter2FMovementData_PlayerTakesTwoStepsUp
	warpcheck
	end

LinkReceptionistScript_TimeCapsule_FriendNotReady:
	special WaitForOtherPlayerToExit
	writetext YourFriendIsNotReadyText
	closetext
	end

LinkReceptionistScript_TimeCapsule_LinkTimedOut:
	writetext Text_LinkTimedOut
	sjump LinkReceptionistScript_TimeCapsule_Cancel

LinkReceptionistScript_TimeCapsule_DidNotSave:
	writetext Text_PleaseComeAgain

LinkReceptionistScript_TimeCapsule_Cancel:
	special WaitForOtherPlayerToExit
	closetext
	end

LinkReceptionistScript_TimeCapsule_MonTooNew:
	writetext Text_RejectNewMon
	closetext
	end

LinkReceptionistScript_TimeCapsule_MonMoveTooNew:
	writetext Text_RejectMonWithNewMove
	closetext
	end

LinkReceptionistScript_TimeCapsule_MonHasMail:
	writetext Text_RejectMonWithMail
	closetext
	end

LinkReceptionistScript_TimeCapsule_FacingLeft:
	applymovementlasttalked Pokecenter2FMovementData_ReceptionistStepsLeftLooksDown
	applymovement PLAYER, Pokecenter2FMovementData_PlayerWalksLeftAndUp
	warpcheck
	end

LinkReceptionistScript_TimeCapsule_FacingRight:
	applymovementlasttalked Pokecenter2FMovementData_ReceptionistStepsRightLooksDown
	applymovement PLAYER, Pokecenter2FMovementData_PlayerWalksRightAndUp
	warpcheck
	end

Script_LeftCableTradeCenter:
	special WaitForOtherPlayerToExit
	applymovement POKECENTER2F_BEAUTY, Pokecenter2FMovementData_ReceptionistStepsRightLooksDown_3
	applymovement PLAYER, Pokecenter2FMovementData_PlayerTakesThreeStepsDown
	applymovement POKECENTER2F_BEAUTY, Pokecenter2FMovementData_ReceptionistStepsRightAndDown
	setscene SCENE_POKECENTER2F_CHECK_MYSTERY_GIFT
	setmapscene TRADE_CENTER, SCENE_TRADECENTER_INITIALIZE
	end

Script_LeftCableColosseum:
	special WaitForOtherPlayerToExit
	applymovement POKECENTER2F_BEAUTY2, Pokecenter2FMovementData_ReceptionistStepsRightLooksDown_3
	applymovement PLAYER, Pokecenter2FMovementData_PlayerTakesThreeStepsDown
	applymovement POKECENTER2F_BEAUTY2, Pokecenter2FMovementData_ReceptionistStepsRightAndDown
	setscene SCENE_POKECENTER2F_CHECK_MYSTERY_GIFT
	setmapscene COLOSSEUM, SCENE_COLOSSEUM_INITIALIZE
	end

Script_LeftTimeCapsule:
	special WaitForOtherPlayerToExit
	applymovement POKECENTER2F_BEAUTY3, Pokecenter2FMovementData_ReceptionistStepsLeftLooksRight
	applymovement PLAYER, Pokecenter2FMovementData_PlayerTakesTwoStepsDown
	applymovement POKECENTER2F_BEAUTY3, Pokecenter2FMovementData_ReceptionistStepsRightLooksDown_2
	setscene SCENE_POKECENTER2F_CHECK_MYSTERY_GIFT
	setmapscene TIME_CAPSULE, SCENE_TIMECAPSULE_INITIALIZE
	end

Pokecenter2FLinkRecordSign:
	reanchormap 0
	special DisplayLinkRecord
	closetext
	end

Pokecenter2FOfficerScript:
	faceplayer
	opentext
	special NameRater
	waitbutton
	closetext
	end

	writetext Text_MysteryGiftDeliveryGuy_Intro
	yesorno
	iffalse Pokecenter2FOfficerScript_RefusedGift
	writetext Text_MysteryGiftDeliveryGuy_HereYouGo
	promptbutton
	waitsfx
	special GetMysteryGiftItem
	iffalse Pokecenter2FOfficerScript_BagIsFull
	itemnotify
	setevent EVENT_MYSTERY_GIFT_DELIVERY_GUY
	writetext Text_MysteryGiftDeliveryGuy_Outro
	waitbutton
	closetext
	end

Pokecenter2FOfficerScript_BagIsFull:
	writetext Text_MysteryGiftDeliveryGuy_NoRoom
	waitbutton
	closetext
	end

Pokecenter2FOfficerScript_RefusedGift:
	writetext Text_MysteryGiftDeliveryGuy_SaidNo
	waitbutton
	closetext
	end

Pokecenter2FMovementData_ReceptionistWalksUpAndLeft_LookRight:
	slow_step UP
Pokecenter2FMovementData_ReceptionistStepsLeftLooksDown:
	slow_step LEFT
	turn_head DOWN
	step_end

Pokecenter2FMovementData_ReceptionistStepsRightLooksDown:
	slow_step RIGHT
	turn_head DOWN
	step_end

Pokecenter2FMovementData_PlayerTakesThreeStepsUp:
	step UP
Pokecenter2FMovementData_PlayerTakesTwoStepsUp:
	step UP
	step UP
	step_end

Pokecenter2FMovementData_PlayerWalksLeftAndUp:
	step LEFT
	step UP
	step_end

Pokecenter2FMovementData_PlayerWalksRightAndUp:
	step RIGHT
	step UP
	step_end

Pokecenter2FMovementData_PlayerTakesThreeStepsDown:
	step DOWN
	step DOWN
	step DOWN
	step_end

Pokecenter2FMovementData_PlayerTakesTwoStepsDown:
	step DOWN
	step DOWN
	step_end

Pokecenter2FMovementData_ReceptionistStepsRightAndDown:
	slow_step RIGHT
	slow_step DOWN
	step_end

Pokecenter2FMovementData_ReceptionistStepsRightLooksDown_2:
	slow_step RIGHT
	turn_head DOWN
	step_end

Pokecenter2FMovementData_ReceptionistStepsRightLooksDown_3:
	slow_step UP
	slow_step LEFT
	turn_head RIGHT
	step_end

Pokecenter2FMovementData_ReceptionistStepsLeftLooksRight:
	slow_step LEFT
	turn_head RIGHT
	step_end

Text_BattleReceptionistIntro:
	text "Welcome to CABLE"
	line "CLUB COLOSSEUM."

	para "You may battle a"
	line "friend here."

	para "Would you like to"
	line "battle?"
	done

Text_TradeReceptionistIntro:
	text "Welcome to CABLE"
	line "CLUB TRADE CENTER."

	para "You may trade your"
	line "#MON here with"
	cont "a friend."

	para "Would you like to"
	line "trade?"
	done

Text_TimeCapsuleReceptionistIntro:
	text "Welcome to the"
	line "PAL PARK's TIME"
	cont "MACHINE. "

	para "This machine lets"
	line "you go back in"
	cont "time to trade your"
	cont "#MON."

	para "Do you want to"
	line "trade? "
	done

YourFriendIsNotReadyText:
	text "Your friend is not"
	line "ready."
	prompt

Text_MustSaveGame:
	text "Before opening the"
	line "link, you must"
	cont "save your game."
	done

Text_PleaseWait:
	text "Please wait."
	done

Text_LinkTimedOut:
	text "The link has been"
	line "closed because of"
	cont "inactivity."

	para "Please contact"
	line "your friend and"
	cont "come again."
	prompt

Text_PleaseComeAgain:
	text "Please come again."
	prompt

Text_PleaseComeInDuplicate: ; unreferenced
	text "Please come in."
	prompt

Text_TemporaryStagingInLinkRoom: ; unreferenced
	text "We'll put you in"
	line "the link room for"
	cont "the time being."
	done

Text_CantLinkToThePast:
	text "You can't link to"
	line "the past here."
	prompt

Text_IncompatibleRooms:
	text "Your friend chose"
	line "a different room."
	prompt

Text_PleaseComeIn:
	text "Please come in."
	done

Text_PleaseEnter: ; unreferenced
	text "Please enter."
	prompt

Text_RejectNewMon:
	text "Sorry--@"
	text_ram wStringBuffer1
	text_start
	line "can't be taken."
	prompt

Text_RejectMonWithNewMove:
	text "You can't take the"
	line "@"
	text_ram wStringBuffer1
	text " with a"
	cont "@"
	text_ram wStringBuffer2
	text "."
	prompt

Text_RejectMonWithMail:
	text "You can't take the"
	line "@"
	text_ram wStringBuffer1
	text " that"
	cont "has MAIL with you."
	prompt

Text_TimeCapsuleClosed:
	text "I'm sorry--the"
	line "TIME MACHINE is"
	cont "being adjusted."
	done

Text_TradeRoomClosed:
	text "I'm sorry--the"
	line "TRADE MACHINE is"
	cont "being adjusted."
	done

Text_BattleRoomClosed:
	text "I'm sorry--the"
	line "BATTLE MACHINE is"
	cont "being adjusted."
	done

Text_MysteryGiftDeliveryGuy_Intro:
	text "Hello! You're"
	line "<PLAYER>, right?"

	para "I have some-"
	line "thing for you."
	done

Text_MysteryGiftDeliveryGuy_HereYouGo:
	text "Here you go!"
	done

Text_MysteryGiftDeliveryGuy_Outro:
	text "We hope to serve"
	line "you again."
	done

Text_MysteryGiftDeliveryGuy_NoRoom:
	text "Oh, you have no"
	line "room for this."

	para "Stop by here any"
	line "time to pick it up"

	para "when its more"
	line "convenient."
	done

Text_MysteryGiftDeliveryGuy_SaidNo:
	text "No? That's very"
	line "strange…"
	done

Pokecenter2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 0, 7, POKECENTER_2F, 255
	warp_event  5,  0, TRADE_CENTER, 1
	warp_event  9,  0, COLOSSEUM, 1
	warp_event 14, 0, TIME_CAPSULE, 1
	warp_event 15, 0, SILVER_CAVE_ROOM_2, 2

	def_coord_events

	def_bg_events
	bg_event 0, 0, BGEVENT_READ, Pokecenter2FLinkRecordSign

	def_object_events
	object_event 5, 2, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Script_TradeCenterClosed, -1
	object_event 9, 2, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Script_BattleRoomClosed, -1
	object_event 15, 3, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, LinkReceptionistScript_TimeCapsule, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event 5, 5, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Pokecenter2FOfficerScript, -1
	object_event 15, 2, SPRITE_RED, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BLUE, OBJECTTYPE_SCRIPT, 0, Pokecenter2FMateoGreetingScript, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event 8, 6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Pokecenter2FMoveDeleterScript, -1

Pokecenter2FMateoGreetingText:
	text "MATEO: What's up,"
	line "<PLAYER>?"

	para "I put this GLOBAL"
	line "TERMINAL in so you"
	cont "guys can trade if"
	cont "you like."

	para "Plus it gives us a"
	line "place to hang out,"

	para "since its too cold"
	line "to really enjoy"
	cont "the beach. "
	done

Pokecenter2FMoveDeleterScript:
	faceplayer
	opentext
	special MoveDeletion
	waitbutton
	closetext
	end

Pokecenter2FMateoGreetingScript:
	jumptextfaceplayer Pokecenter2FMateoGreetingText
