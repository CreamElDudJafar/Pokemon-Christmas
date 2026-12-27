	object_const_def
	const RIVALSROOM_RIVAL
	const RIVALSROOM_TEACHER
	const RIVALSROOM_OAK

RivalsRoom_MapScripts:
	def_scene_scripts
	scene_script RivalsRoomLockDoorScene, SCENE_RIVALSROOM_LOCK_DOOR
	scene_script RivalsRoomNoopScene, SCENE_RIVALSROOM_APPROACH_RIVAL

	def_callbacks
	callback MAPCALLBACK_TILES, RivalsRoomDoorsCallback

RivalsRoomLockDoorScene:
	sdefer RivalsRoomDoorLocksBehindYouScript
	end

RivalsRoomNoopScene:
	end

RivalsRoomDoorsCallback:
	checkevent EVENT_RIVALS_ROOM_ENTRANCE_CLOSED
	iffalse RivalsRoomDoorsCallback_KeepEntranceOpen
	changeblock 4, 22, 52

RivalsRoomDoorsCallback_KeepEntranceOpen:
	checkevent EVENT_RIVALS_ROOM_EXIT_OPEN
	iffalse RivalsRoomDoorsCallback_KeepExitClosed
	changeblock 4, 0, 11

RivalsRoomDoorsCallback_KeepExitClosed:
	endcallback

RivalsRoomDoorLocksBehindYouScript:
	applymovement PLAYER, RivalsRoom_EnterMovement
	reanchormap 133
	playsound SFX_STRENGTH
	earthquake 80
	changeblock 4, 22, 52
	refreshmap
	closetext
	setscene SCENE_RIVALSROOM_APPROACH_RIVAL
	setevent EVENT_RIVALS_ROOM_ENTRANCE_CLOSED
	end

Script_ApproachRivalFromLeft:
	special FadeOutMusic
	applymovement PLAYER, MovementData_ApproachRivalFromLeft
	sjump RivalsRoomRivalScript

Script_ApproachRivalFromRight:
	special FadeOutMusic
	applymovement PLAYER, MovementData_ApproachRivalFromRight

RivalsRoomRivalScript:
	turnobject RIVALSROOM_RIVAL, LEFT
	opentext
	writetext RivalsRoomBattleIntroText
	waitbutton
	closetext
	winlosstext RivalsRoomBattleWinText, 0
	setlasttalked RIVALSROOM_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_CHAMPION_LANCE
	opentext
	writetext RivalsRoomRivalText
	waitbutton
	closetext
	playsound SFX_ENTER_DOOR
	changeblock 4, 0, 60
	refreshmap
	closetext
	setevent EVENT_RIVALS_ROOM_ENTRANCE_CLOSED
	musicfadeout MUSIC_BEAUTY_ENCOUNTER, 16
	pause 30
	showemote EMOTE_SHOCK, RIVALSROOM_RIVAL, 15
	turnobject RIVALSROOM_RIVAL, DOWN
	pause 10
	turnobject PLAYER, DOWN
	appear RIVALSROOM_TEACHER
	applymovement RIVALSROOM_TEACHER, RivalsRoomMovementData_MaryRushesIn
	opentext
	writetext RivalsRoomMaryOhNoOakText
	waitbutton
	closetext
	appear RIVALSROOM_OAK
	applymovement RIVALSROOM_OAK, RivalsRoomMovementData_OakWalksIn
	follow RIVALSROOM_TEACHER, RIVALSROOM_OAK
	applymovement RIVALSROOM_TEACHER, RivalsRoomMovementData_MaryYieldsToOak
	stopfollow
	turnobject RIVALSROOM_OAK, UP
	turnobject RIVALSROOM_RIVAL, LEFT
	opentext
	writetext RivalsRoomOakCongratulationsText
	waitbutton
	closetext
	applymovement RIVALSROOM_TEACHER, RivalsRoomMovementData_MaryInterviewChampion
	turnobject PLAYER, LEFT
	opentext
	writetext RivalsRoomMaryInterviewText
	waitbutton
	closetext
	applymovement RIVALSROOM_RIVAL, RivalsRoomMovementData_LancePositionsSelfToGuidePlayerAway
	turnobject PLAYER, UP
	opentext
	writetext RivalsRoomRivalText2
	waitbutton
	closetext
	follow RIVALSROOM_RIVAL, PLAYER
	turnobject RIVALSROOM_TEACHER, UP
	turnobject RIVALSROOM_OAK, UP
	applymovement RIVALSROOM_RIVAL, RivalsRoomMovementData_LanceLeadsPlayerToHallOfFame
	stopfollow
	playsound SFX_EXIT_BUILDING
	disappear RIVALSROOM_RIVAL
	applymovement PLAYER, RivalsRoomMovementData_PlayerExits
	playsound SFX_EXIT_BUILDING
	disappear PLAYER
	applymovement RIVALSROOM_TEACHER, RivalsRoomMovementData_MaryTriesToFollow
	showemote EMOTE_SHOCK, RIVALSROOM_TEACHER, 15
	opentext
	writetext RivalsRoomMaryNoInterviewText
	pause 30
	closetext
	applymovement RIVALSROOM_TEACHER, RivalsRoomMovementData_MaryRunsBackAndForth
	special FadeOutToWhite
	pause 15
	warp HALL_OF_FAME, 4, 13
	end

RivalsRoom_EnterMovement:
	step UP
	step UP
	step UP
	step UP
	step_end

MovementData_ApproachRivalFromLeft:
	step UP
	step UP
	step UP
	turn_head RIGHT
	step_end

MovementData_ApproachRivalFromRight:
	step UP
	step LEFT
	step UP
	step UP
	turn_head RIGHT
	step_end

RivalsRoomMovementData_MaryRushesIn:
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	turn_head DOWN
	step_end

RivalsRoomMovementData_OakWalksIn:
	step UP
	step UP
	step UP
	step_end

RivalsRoomMovementData_MaryYieldsToOak:
	step LEFT
	turn_head RIGHT
	step_end

RivalsRoomMovementData_MaryInterviewChampion:
	big_step UP
	turn_head RIGHT
	step_end

RivalsRoomMovementData_LancePositionsSelfToGuidePlayerAway:
	step UP
	step LEFT
	turn_head DOWN
	step_end

RivalsRoomMovementData_LanceLeadsPlayerToHallOfFame:
	step UP
	step_end

RivalsRoomMovementData_PlayerExits:
	step UP
	step_end

RivalsRoomMovementData_MaryTriesToFollow:
	step UP
	step RIGHT
	turn_head UP
	step_end

RivalsRoomMovementData_MaryRunsBackAndForth:
	big_step RIGHT
	big_step RIGHT
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step RIGHT
	big_step RIGHT
	big_step RIGHT
	big_step LEFT
	big_step LEFT
	turn_head UP
	step_end

RivalsRoomBattleIntroText:
	text "<RIVAL>: <PLAYER>!"
	line "It's you! "

	para "Isn't it so cool"
	line "that I became the"
	cont "CHAMPION? "

	para "I've really gotten"
	line "a lot stronger. "

	para "I'll show you what"
	line "I mean, let's go! "
	done

RivalsRoomBattleWinText:
	text "Looks like you win"
	line "again. "

	para "I'm not surprised,"
	line "though. "

	para "You've always been"
	line "an awesome #MON"
	cont "Trainer, you know."

	para "I'm glad we both"
	line "made it this far!"
	done

RivalsRoomRivalText:
	text "<RIVAL>: That was"
	line "a really great"
	cont "battle, <PLAYER>."

	para "As always, you've"
	line "shown that you"
	cont "really have what"
	cont "it takes."

	para "Come on, let me"
	line "take you to the"
	cont "HALL OF FAME!"

	para "…Wait, what's"
	line "going on now?"
	done

RivalsRoomMaryOhNoOakText:
	text "MARY: Oh, no!"
	line "It's all over!"

	para "PROF.OAK, if you"
	line "weren't so slow…"
	done

RivalsRoomOakCongratulationsText:
	text "PROF.OAK: Ah,"
	line "<PLAYER>!"

	para "It's been a long"
	line "while."

	para "You certainly look"
	line "more mature."

	para "Your conquest of"
	line "the LEAGUE is just"
	cont "fantastic!"

	para "Your dedication,"
	line "trust and love for"

	para "your #MON made"
	line "this happen."

	para "Your #MON were"
	line "outstanding too."

	para "Because they be-"
	line "lieved in you as a"

	para "trainer, they per-"
	line "severed."

	para "Congratulations,"
	line "<PLAYER>!"
	done

RivalsRoomMaryInterviewText:
	text "MARY: Let's inter-"
	line "view the brand new"
	cont "CHAMPION!"
	done

RivalsRoomRivalText2:
	text "<RIVAL>: Sorry,"
	line "we're kinda busy…"

	para "Anyway, <PLAYER>,"
	line "let's head on to"
	cont "the HALL OF FAME! "
	done

RivalsRoomMaryNoInterviewText:
	text "MARY: Oh, wait!"
	line "We haven't done"
	cont "the interview!"
	done

RivalsRoom_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 23, KARENS_ROOM, 3
	warp_event  5, 23, KARENS_ROOM, 4
	warp_event  4,  0, HALL_OF_FAME, 1
	warp_event  5,  0, HALL_OF_FAME, 2

	def_coord_events
	coord_event 4, 5, SCENE_RIVALSROOM_APPROACH_RIVAL, Script_ApproachRivalFromLeft
	coord_event 5, 5, SCENE_RIVALSROOM_APPROACH_RIVAL, Script_ApproachRivalFromRight

	def_bg_events

	def_object_events
	object_event 5, 2, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, RivalsRoomRivalScript, -1
	object_event  4,  7, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVALS_ROOM_OAK_AND_MARY
	object_event  4,  7, SPRITE_OAK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVALS_ROOM_OAK_AND_MARY
