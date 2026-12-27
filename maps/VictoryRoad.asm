	object_const_def
	const VICTORYROAD_NEIGHBOR
	const VICTORYROAD_POKE_BALL1
	const VICTORYROAD_POKE_BALL2
	const VICTORYROAD_POKE_BALL3
	const VICTORYROAD_POKE_BALL4
	const VICTORYROAD_POKE_BALL5

VictoryRoad_MapScripts:
	def_scene_scripts
	scene_script VictoryRoadNoop1Scene, SCENE_VICTORYROAD_RIVAL_BATTLE
	scene_script VictoryRoadNoop2Scene, SCENE_VICTORYROAD_NOOP

	def_callbacks

VictoryRoadNoop1Scene:
	end

VictoryRoadNoop2Scene:
	end

VictoryRoadRivalLeft:
	moveobject VICTORYROAD_NEIGHBOR, 18, 11
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear VICTORYROAD_NEIGHBOR
	applymovement VICTORYROAD_NEIGHBOR, VictoryRoadRivalBattleApproachMovement1
	scall VictoryRoadRivalChallengeScript
	applymovement VICTORYROAD_NEIGHBOR, VictoryRoadRivalBattleExitMovement1
	disappear VICTORYROAD_NEIGHBOR
	setscene SCENE_VICTORYROAD_NOOP
	playmapmusic
	end

VictoryRoadRivalRight:
	turnobject PLAYER, DOWN
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear VICTORYROAD_NEIGHBOR
	applymovement VICTORYROAD_NEIGHBOR, VictoryRoadRivalBattleApproachMovement2
	scall VictoryRoadRivalChallengeScript
	applymovement VICTORYROAD_NEIGHBOR, VictoryRoadRivalBattleExitMovement2
	disappear VICTORYROAD_NEIGHBOR
	setscene SCENE_VICTORYROAD_NOOP
	playmapmusic
	end

VictoryRoadRivalChallengeScript:
	turnobject PLAYER, DOWN
	playmusic MUSIC_LASS_ENCOUNTER
	opentext
	writetext VictoryRoadRivalChallengeText
	waitbutton
	closetext
	setevent EVENT_RIVAL_VICTORY_ROAD
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue VictoryRoadRivalBattleScript
	winlosstext VictoryRoadRivalDefeatText, VictoryRoadRivalVictoryText
	setlasttalked VICTORYROAD_NEIGHBOR
	loadtrainer MEI, MEI3
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump VictoryRoadRivalAfterBattleScript

	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump VictoryRoadRivalAfterBattleScript

VictoryRoadRivalBattleScript:
	winlosstext VictoryRoadRivalDefeatText, VictoryRoadRivalVictoryText
	setlasttalked VICTORYROAD_NEIGHBOR
	loadtrainer HIRO, HIRO3
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump VictoryRoadRivalAfterBattleScript

	winlosstext VictoryRoadRivalDefeatText, VictoryRoadRivalVictoryText
	setlasttalked VICTORYROAD_NEIGHBOR
	loadtrainer RIVAL1, RIVAL1_2_CYNDAQUIL
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	sjump VictoryRoadRivalAfterBattleScript

VictoryRoadRivalAfterBattleScript:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext VictoryRoadRivalAfterText
	waitbutton
	closetext
	end

VictoryRoadTMEarthquake:
	itemball TM_EARTHQUAKE

VictoryRoadMaxRevive:
	itemball MAX_REVIVE

VictoryRoadFullRestore:
	itemball FULL_RESTORE

VictoryRoadFullHeal:
	itemball FULL_HEAL

VictoryRoadXSpecial:
	itemball X_SPECIAL

VictoryRoadHiddenMaxPotion:
	hiddenitem MAX_POTION, EVENT_VICTORY_ROAD_HIDDEN_MAX_POTION

VictoryRoadHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_VICTORY_ROAD_HIDDEN_FULL_HEAL

VictoryRoadRivalBattleApproachMovement1:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

VictoryRoadRivalBattleApproachMovement2:
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

VictoryRoadRivalBattleExitMovement1:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

VictoryRoadRivalBattleExitMovement2:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step_end

VictoryRoadRivalChallengeText:
	text "<PLAYER>!"

	para "…Are you going to"
	line "take the #MON"
	cont "LEAGUE challenge?"

	para "That's great!"
	line "I'm on my way there"
	cont "too!"

	para "You want to have a"
	line "battle? I'm a lot"
	cont "stronger than I"
	cont "was last time!"

	para "Let's go!"
	done

VictoryRoadRivalDefeatText:
	text "…Darn, that didn't"
	line "cut it."

	para "I guess I still"
	line "need some more"
	cont "training before"
	cont "I'm ready."
	done

VictoryRoadRivalAfterText:
	text "Oh well, I'm not"
	line "giving up yet!"

	para "You know me, I'm"
	line "never one to give"
	cont "up that easily."

	para "I'll keep up my"
	line "training, and one"
	cont "day I'll be as"
	cont "strong as you are,"
	cont "<PLAYER>!"
	done

VictoryRoadRivalVictoryText:
	text "Hey! I won! "
	line "Looks like I'm on"

	para "the way to the"
	line "#MON LEAGUE"
	cont "after all! "

	para "See ya later, "
	line "<PLAYER>!"
	done

VictoryRoad_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 67, VICTORY_ROAD_GATE, 5
	warp_event  1, 49, VICTORY_ROAD, 3
	warp_event  1, 35, VICTORY_ROAD, 2
	warp_event 13, 31, VICTORY_ROAD, 5
	warp_event 13, 17, VICTORY_ROAD, 4
	warp_event 17, 33, VICTORY_ROAD, 7
	warp_event 17, 19, VICTORY_ROAD, 6
	warp_event  0, 11, VICTORY_ROAD, 9
	warp_event  0, 27, VICTORY_ROAD, 8
	warp_event 13,  5, ROUTE_23, 3

	def_coord_events
	coord_event 12,  8, SCENE_VICTORYROAD_RIVAL_BATTLE, VictoryRoadRivalLeft
	coord_event 13,  8, SCENE_VICTORYROAD_RIVAL_BATTLE, VictoryRoadRivalRight

	def_bg_events
	bg_event  3, 29, BGEVENT_ITEM, VictoryRoadHiddenMaxPotion
	bg_event  3, 65, BGEVENT_ITEM, VictoryRoadHiddenFullHeal

	def_object_events
	object_event 18, 13, SPRITE_NEIGHBOR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_VICTORY_ROAD
	object_event  3, 28, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadTMEarthquake, EVENT_VICTORY_ROAD_TM_EARTHQUAKE
	object_event 12, 48, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadMaxRevive, EVENT_VICTORY_ROAD_MAX_REVIVE
	object_event 18, 29, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadFullRestore, EVENT_VICTORY_ROAD_FULL_RESTORE
	object_event 15, 48, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadFullHeal, EVENT_VICTORY_ROAD_FULL_HEAL
	object_event  7, 38, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, VictoryRoadXSpecial, EVENT_VICTORY_ROAD_X_SPECIAL
