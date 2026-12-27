	object_const_def
	const LORELEISROOM_LORELEI

LoreleisRoom_MapScripts:
	def_scene_scripts
	scene_script LoreleisRoomLockDoorScene, SCENE_LORELEISROOM_LOCK_DOOR
	scene_script LoreleisRoomNoopScene, SCENE_LORELEISROOM_NOOP

	def_callbacks
	callback MAPCALLBACK_TILES, LoreleisRoomDoorsCallback

LoreleisRoomLockDoorScene:
	sdefer LoreleisRoomDoorLocksBehindYouScript
	end

LoreleisRoomNoopScene:
	end

LoreleisRoomDoorsCallback:
	checkevent EVENT_LORELEIS_ROOM_ENTRANCE_CLOSED
	iffalse LoreleisRoomDoorsCallback_KeepEntranceOpen
	changeblock 4, 14, 42

LoreleisRoomDoorsCallback_KeepEntranceOpen:
	checkevent EVENT_LORELEIS_ROOM_EXIT_OPEN
	iffalse LoreleisRoomDoorsCallback_KeepExitClosed
	changeblock 4, 2, 22

LoreleisRoomDoorsCallback_KeepExitClosed:
	endcallback

LoreleisRoomDoorLocksBehindYouScript:
	applymovement PLAYER, LoreleisRoom_EnterMovement
	reanchormap 133
	playsound SFX_STRENGTH
	earthquake 80
	changeblock 4, 14, 42
	refreshmap
	closetext
	setscene SCENE_LORELEISROOM_NOOP
	setevent EVENT_LORELEIS_ROOM_ENTRANCE_CLOSED
	waitsfx
	end

LoreleiScript_Battle:
	faceplayer
	opentext
	checkevent EVENT_BEAT_ELITE_4_LORELEI
	iftrue LoreleiScript_AfterBattle
	writetext LoreleiScript_LoreleiBeforeText
	waitbutton
	closetext
	winlosstext LoreleiScript_BattleBeatenText, 0
	loadtrainer LORELEI, LORELEI1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_ELITE_4_LORELEI
	opentext
	writetext LoreleiDefeatText
	waitbutton
	closetext
	playsound SFX_ENTER_DOOR
	changeblock 4, 2, 22
	refreshmap
	closetext
	setevent EVENT_LORELEIS_ROOM_EXIT_OPEN
	waitsfx
	end

LoreleiScript_AfterBattle:
	writetext LoreleiDefeatText
	waitbutton
	closetext
	end

LoreleisRoom_EnterMovement:
	step UP
	step UP
	step UP
	step UP
	step_end

LoreleiScript_LoreleiBeforeText:
	text "Welcome to #MON"
	line "LEAGUE, <PLAYER>!"

	para "Allow me to intro-"
	line "duce myself. "

	para "I am LORELEI of"
	line "the ELITE FOUR!"

	para "No one can best me"
	line "when it comes to"
	cont "icy #MON."

	para "Freezing moves are"
	line "powerful."

	para "Your #MON will"
	line "be at my mercy"
	cont "when they are"
	cont "frozen solid!"

	para "Hahaha! "

	para "Are you ready? "
	done

LoreleiScript_BattleBeatenText:
	text "That shouldn't "
	line "happen…"
	done

LoreleiDefeatText:
	text "You're better than"
	line "I thought!"

	para "Go on ahead."

	para "You only got a"
	line "taste of the"
	cont "#MON LEAGUE's"
	cont "power!"
	done

LoreleisRoom_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5, 17, INDIGO_PLATEAU_POKECENTER_1F, 4
	warp_event  4,  2, KOGAS_ROOM, 1
	warp_event  5,  2, KOGAS_ROOM, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  7, SPRITE_LORELEI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, LoreleiScript_Battle, -1
