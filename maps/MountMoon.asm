	object_const_def
	const MOUNTMOON_RIVAL
	const MOUNTMOON_POKEFAN_M

MountMoon_MapScripts:
	def_scene_scripts
	scene_script MountMoonRivalEncounterScene, SCENE_MOUNTMOON_RIVAL_BATTLE
	scene_script MountMoonNoopScene,           SCENE_MOUNTMOON_NOOP

	def_callbacks

MountMoonRivalEncounterScene:
	sdefer MountMoonRivalBattleScript
	end

MountMoonNoopScene:
	end

MountMoonRivalBattleScript:
	turnobject PLAYER, UP
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	applymovement MOUNTMOON_RIVAL, MountMoonRivalBattleScriptMovement
	playmusic MUSIC_LASS_ENCOUNTER
	opentext
	writetext MountMoonRivalTextBefore
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue MountMoonRivalBattleScript_Totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue MountMoonRivalBattleScript_Chikorita
	winlosstext MountMoonRivalTextWin, MountMoonRivalTextLoss
	setlasttalked MOUNTMOON_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump MountMoonRivalBattleScript_FinishBattle

MountMoonRivalBattleScript_Totodile:
	winlosstext MountMoonRivalTextWin, MountMoonRivalTextLoss
	setlasttalked MOUNTMOON_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump MountMoonRivalBattleScript_FinishBattle

MountMoonRivalBattleScript_Chikorita:
	winlosstext MountMoonRivalTextWin, MountMoonRivalTextLoss
	setlasttalked MOUNTMOON_RIVAL
	loadtrainer RIVAL1, RIVAL1_2_TOTODILE
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump MountMoonRivalBattleScript_FinishBattle

MountMoonRivalBattleScript_FinishBattle:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext MountMoonRivalTextAfter
	waitbutton
	closetext
	turnobject PLAYER, UP
	turnobject PLAYER, UP
	applymovement MOUNTMOON_RIVAL, MountMoonRivalWalksNortheastMovement
	disappear MOUNTMOON_RIVAL
	setscene SCENE_MOUNTMOON_NOOP
	setevent EVENT_BEAT_RIVAL_IN_MT_MOON
	playmapmusic
	end

MountMoonRivalBattleScriptMovement:
	step DOWN
	step DOWN
	step DOWN
	step_end

MountMoonRivalWalksNortheastMovement:
	step UP
	step UP
	step UP
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

MountMoonRivalTextBefore:
	text "<PLAYER>! How's it"
	line "going? "

	para "Wow, look at all"
	line "those BADGES! "

	para "You seem to be"
	line "doing pretty well"
	cont "here in KANTO. "

	para "Since we're both"
	line "here, how about we"
	cont "have a battle? "
	done

MountMoonRivalTextWin:
	text "Hmm, guess I need"
	line "more training"
	cont "still. "

	para "But that's okay"
	line "though! "

	para "I'm not giving up"
	line "just yet! "
	done

MountMoonRivalTextAfter:
	text "Looks like you"
	line "won, <PLAYER>!"

	para "I've still got a"
	line "long way to go as"
	cont "a trainer."

	para "But I'm not a"
	line "quitter!"

	para "I'll keep training"
	line "and one day I'll"
	cont "be as strong as"
	cont "you are!"

	para "See you later,"
	line "<PLAYER>!"
	done

MountMoonRivalTextLoss:
	text "Whew, that was a"
	line "great battle!"

	para "Well, I'm off to"
	line "PEWTER CITY to"

	para "have the MUSEUM"
	line "check out this"
	cont "fossil I found."

	para "See ya!"
	done

MountMoon_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 3, 33, ROUTE_3, 1
	warp_event 37, 29, ROUTE_4, 1
	warp_event 5, 25, MOUNT_MOON, 7
	warp_event 29, 17, MOUNT_MOON, 8
	warp_event 3, 5, MOUNT_MOON_SQUARE, 1
	warp_event 19, 5, MOUNT_MOON_SQUARE, 2
	warp_event 3, 3, MOUNT_MOON, 3
	warp_event 19, 3, MOUNT_MOON, 4

	def_coord_events
	coord_event 13, 17, SCENE_MOUNTMOON_NOOP, MountMoonCheckMovementScript

	def_bg_events

	def_object_events
	object_event 3, 29, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_MT_MOON_RIVAL
	object_event 12, 14, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MountMoonLuckyDayScript, -1

MountMoonCheckMovementScript:
	readvar VAR_MOVEMENT
	ifequal 1, MountMoonNoopScript
	applymovement PLAYER, MountMoonPlayerStepsDownMovement
	end

MountMoonNoopScript:
	end

MountMoonPlayerStepsDownMovement:
	step DOWN
	step_end

MountMoonLuckyDayScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_BLACKGLASSES_IN_DARK_CAVE
	iftrue MountMoonFossilResearchScript
	writetext MountMoonLuckyDayText
	promptbutton
	verbosegiveitem OLD_AMBER, 1
	iffalse MountMoonEndConversationScript
	setevent EVENT_GOT_BLACKGLASSES_IN_DARK_CAVE
	writetext MountMoonFossilResearchText
	waitbutton
	closetext
	end

MountMoonFossilResearchScript:
	writetext MountMoonFossilResearchText
	waitbutton
	closetext
	end

MountMoonEndConversationScript:
	closetext
	end

MountMoonLuckyDayText:
	text "Hey kid! Today is"
	line "your lucky day!"

	para "I found a lot of"
	line "fossilized amber"
	cont "here, but I can't"
	cont "carry all of it."

	para "So, here you go!"
	line "Have some OLD"
	cont "AMBER!"
	done

MountMoonFossilResearchText:
	text "I've heard that"
	line "scientists can"

	para "sometimes clone"
	line "#MON from old"
	cont "fossils like this."
	done
