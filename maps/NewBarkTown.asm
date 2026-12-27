	object_const_def
	const NEWBARKTOWN_TEACHER
	const NEWBARKTOWN_FISHER
	const NEWBARKTOWN_NEIGHBOR

NewBarkTown_MapScripts:
	def_scene_scripts
	scene_script NewBarkTownIntroScene, SCENE_NEWBARKTOWN_INTRO
	scene_script NewBarkTownNoop2Scene, SCENE_NEWBARKTOWN_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, NewBarkTownFlypointCallback

	end

NewBarkTownNoop2Scene:
	end

NewBarkTownFlypointCallback:
	setflag ENGINE_FLYPOINT_NEW_BARK
	clearevent EVENT_FIRST_TIME_BANKING_WITH_MOM
	endcallback

	playmusic MUSIC_MOM
	turnobject NEWBARKTOWN_TEACHER, LEFT
	opentext
	writetext Text_WaitPlayer
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement NEWBARKTOWN_TEACHER, NewBarkTown_TeacherRunsToYouMovement1
	opentext
	writetext Text_WhatDoYouThinkYoureDoing
	waitbutton
	closetext
	follow NEWBARKTOWN_TEACHER, PLAYER
	applymovement NEWBARKTOWN_TEACHER, NewBarkTown_TeacherBringsYouBackMovement1
	stopfollow
	opentext
	writetext Text_ItsDangerousToGoAlone
	waitbutton
	closetext
	special RestartMapMusic
	end
	playmusic MUSIC_MOM
	turnobject NEWBARKTOWN_TEACHER, LEFT
	opentext
	writetext Text_WaitPlayer
	waitbutton
	closetext
	turnobject PLAYER, RIGHT
	applymovement NEWBARKTOWN_TEACHER, NewBarkTown_TeacherRunsToYouMovement2
	turnobject PLAYER, UP
	opentext
	writetext Text_WhatDoYouThinkYoureDoing
	waitbutton
	closetext
	follow NEWBARKTOWN_TEACHER, PLAYER
	applymovement NEWBARKTOWN_TEACHER, NewBarkTown_TeacherBringsYouBackMovement2
	stopfollow
	opentext
	writetext Text_ItsDangerousToGoAlone
	waitbutton
	closetext
	special RestartMapMusic
	end

NewBarkTownTeacherScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue NewBarkTownTeacherScript_MonIsAdorable
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue NewBarkTownTeacherScript_CallMom
	writetext Text_GearIsImpressive
	waitbutton
	closetext
	end

	writetext Text_GearIsImpressive
	waitbutton
	closetext
	end

NewBarkTownTeacherScript_MonIsAdorable:
	writetext Text_YourMonIsAdorable
	waitbutton
	closetext
	end

	writetext Text_TellMomIfLeaving
	waitbutton
	closetext
	end

NewBarkTownTeacherScript_CallMom:
	writetext Text_CallMomOnGear
	waitbutton
	closetext
	end

NewBarkTownFisherScript:
	jumptextfaceplayer Text_ElmDiscoveredNewMon

NewBarkTownSign:
	jumptext NewBarkTownSignText

NewBarkTownPlayersHouseSign:
	jumptext NewBarkTownPlayersHouseSignText

NewBarkTownElmsLabSign:
	jumptext NewBarkTownElmsLabSignText

	jumptext NewBarkTownElmsHouseSignText

MrChronoScript: ; unreferenced
	faceplayer
	opentext
	writetext MrChronoText
	special CheckPartyForMove
	closetext
	end

NewBarkTown_TeacherRunsToYouMovement1:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

NewBarkTown_TeacherRunsToYouMovement2:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head DOWN
	step_end

NewBarkTown_TeacherBringsYouBackMovement1:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head LEFT
	step_end

NewBarkTown_TeacherBringsYouBackMovement2:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head LEFT
	step_end
	turn_head UP
	step DOWN
	step_end
	turn_head UP
	fix_facing
	jump_step DOWN
	remove_fixed_facing
	step_end
	step RIGHT
	step_end

Text_GearIsImpressive:
	text "I heard you and"
	line "MEI were leaving"
	cont "to be trainers."

	para "Good luck!"
	done

Text_WaitPlayer:
	text "Wait, <PLAYER>!"
	done

Text_WhatDoYouThinkYoureDoing:
	text "What do you think"
	line "you're doing?"
	done

Text_ItsDangerousToGoAlone:
	text "It's dangerous to"
	line "go out without a"
	cont "#MON!"

	para "Wild #MON"
	line "jump out of the"

	para "grass on the way"
	line "to the next town."
	done

Text_YourMonIsAdorable:
	text "Oh! Your #MON"
	line "is adorable!"
	cont "I wish I had one!"
	done

Text_TellMomIfLeaving:
	text "Hi, <PLAYER>!"
	line "Leaving again?"

	para "You should tell"
	line "your mom if you"
	cont "are leaving."
	done

Text_CallMomOnGear:
	text "I heard you and"
	line "HIRO were leaving"
	cont "to be trainers."

	para "Good luck!"
	done

Text_ElmDiscoveredNewMon:
	text "Hey, <PLAYER>!"

	para "Happy Christmas!"
	done

NewBarkTownRivalText1:
	text "School's out! "
	line "It's Christmas!"
	cont "Hooray! "
	done

NewBarkTownRivalText2:
	text "…What are you"
	line "staring at?"
	done

NewBarkTownSignText:
	text "NEW BARK TOWN"

	para "The Town Where the"
	line "Winds of a New"
	cont "Beginning Blow"
	done

NewBarkTownPlayersHouseSignText:
	text "<PLAYER>'s House"
	done

NewBarkTownElmsLabSignText:
	text "ELM #MON LAB"
	done

NewBarkTownElmsHouseSignText:
	text "ELM'S HOUSE"
	done

MrChronoText:
	text "I'm MR.CHRONO."
	prompt

NewBarkTown_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 4, 3, ELMS_LAB, 1
	warp_event 13,  5, PLAYERS_HOUSE_1F, 1
	warp_event 3, 12, PLAYERS_NEIGHBORS_HOUSE, 1
	warp_event 8, 2, ELMS_HOUSE, 1
	warp_event 11, 15, NEW_BARK_HIRO_MEI_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event  8,  8, BGEVENT_READ, NewBarkTownSign
	bg_event 11,  5, BGEVENT_READ, NewBarkTownPlayersHouseSign
	bg_event 2, 4, BGEVENT_READ, NewBarkTownElmsLabSign
	bg_event 9, 15, BGEVENT_READ, NewBarkTownNeighborHouseSign

	def_object_events
	object_event 6, 6, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, NewBarkTownTeacherScript, -1
	object_event 10, 11, SPRITE_FISHER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, NewBarkTownFisherScript, -1
	object_event 8, 7, SPRITE_NEIGHBOR, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_OW_PINK, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_SECURITY_CAMERA_1

NewBarkTownNeighborHouseSign:
	opentext
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue NewBarkTownHiroHouseSign
	writetext NewBarkTownMeiHouseText
	waitbutton
	closetext
	end

NewBarkTownHiroHouseSign:
	writetext NewBarkTownHiroHouseText
	waitbutton
	closetext
	end

NewBarkTownMeiHouseText:
	text "MEI's House"
	done

NewBarkTownHiroHouseText:
	text "HIRO's House"
	done

	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext GoldenrodRivalSurprisedText
	waitbutton
	faceplayer
	writetext GoldenrodRivalBeforeText
	waitbutton
	winlosstext GoldenrodRivalBeatenText, GoldenrodRivalWonText
	setlasttalked 9
	loadtrainer RIVAL1, RIVAL1_1_TOTODILE
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	opentext
	writetext GoldenrodRivalAfterText
	waitbutton
	closetext
	turnobject 9, LEFT
	pause 15
	playsound SFX_WARP_TO
	disappear 9
	end

NewBarkTownIntroScene:
	sdefer NewBarkTownMeetNeighbor

NewBarkTownMeetNeighbor:
	applymovement PLAYER, NewBarkTownPlayerStepsDownMovement
	applymovement NEWBARKTOWN_NEIGHBOR, NewBarkTownNeighborApproachesMovement
	opentext
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue NewBarkTownHiroGreeting
	writetext NewBarkTownMeiGreetingText

NewBarkTownNeighborLeaves:
	waitbutton
	closetext
	applymovement NEWBARKTOWN_NEIGHBOR, NewBarkTownNeighborLeavesMovement
	disappear NEWBARKTOWN_NEIGHBOR
	setscene SCENE_NEWBARKTOWN_NOOP
	end

NewBarkTownHiroGreeting:
	writetext NewBarkTownHiroGreetingText
	sjump NewBarkTownNeighborLeaves

NewBarkTownMeiGreetingText:
	text "MEI: Oh, hi there"
	line "<PLAYER>!"

	para "I was just getting"
	line "my first #MON"
	cont "from PROF. ELM!"

	para "I'm really excited"
	line "to go on a journey"

	para "but I have to"
	line "convince my mom to"
	cont "let me go."

	para "Maybe I'll see you"
	line "around though!"

	para "See ya, <PLAYER>!"
	done

NewBarkTownHiroGreetingText:
	text "HIRO: Oh, hey"
	line "<PLAYER>!"

	para "Are you leaving on"
	line "a journey today?"

	para "I just got my"
	line "first #MON from"

	para "PROF. ELM, but I"
	line "still haven't"

	para "convinced my mom"
	line "to let me leave"
	cont "home yet."

	para "Hope I'll see you"
	line "around, though!"

	para "Later, <PLAYER>!"
	done

NewBarkTownPlayerStepsDownMovement:
	step DOWN
	step_end

NewBarkTownNeighborApproachesMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head UP
	step_end

NewBarkTownNeighborLeavesMovement:
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end
