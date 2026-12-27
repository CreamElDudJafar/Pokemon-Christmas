	object_const_def
	const ECRUTEAKPOKECENTER1F_NURSE
	const ECRUTEAKPOKECENTER1F_POKEFAN_M
	const ECRUTEAKPOKECENTER1F_COOLTRAINER_M
	const ECRUTEAKPOKECENTER1F_ROCKER
	const ECRUTEAKPOKECENTER1F_NEIGHBOR

EcruteakPokecenter1F_MapScripts:
	def_scene_scripts
	scene_script EcruteakPokecenter1FMeetBillScene, SCENE_ECRUTEAKPOKECENTER1F_MEET_BILL
	scene_script EcruteakPokecenter1FNoopScene,     SCENE_ECRUTEAKPOKECENTER1F_NOOP

	def_callbacks

EcruteakPokecenter1FMeetBillScene:
	sdefer EcruteakPokecenter1FBillArrivesScript
	end

EcruteakPokecenter1FNoopScene:
	end

EcruteakPokecenter1FBillArrivesScript:
	appear ECRUTEAKPOKECENTER1F_NEIGHBOR
	waitsfx
	applymovement ECRUTEAKPOKECENTER1F_NEIGHBOR, EcruteakPokecenter1FBillMovement1
	applymovement PLAYER, EcruteakPokecenter1FPlayerMovement1
	turnobject ECRUTEAKPOKECENTER1F_NURSE, UP
	pause 10
	turnobject ECRUTEAKPOKECENTER1F_NURSE, DOWN
	pause 30
	turnobject ECRUTEAKPOKECENTER1F_NURSE, UP
	pause 10
	turnobject ECRUTEAKPOKECENTER1F_NURSE, DOWN
	pause 20
	turnobject ECRUTEAKPOKECENTER1F_NEIGHBOR, DOWN
	pause 10
	opentext
	writetext EcruteakPokecenter1F_BillText1
	promptbutton
	writetext EcruteakPokecenter1F_BillText2
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	applymovement ECRUTEAKPOKECENTER1F_NEIGHBOR, EcruteakPokecenter1FBillMovement2
	playsound SFX_EXIT_BUILDING
	disappear ECRUTEAKPOKECENTER1F_NEIGHBOR
	clearevent EVENT_MET_BILL
	setflag ENGINE_TIME_CAPSULE
	setscene SCENE_ECRUTEAKPOKECENTER1F_NOOP
	waitsfx
	end

EcruteakPokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

EcruteakPokecenter1FPokefanMScript:
	jumptextfaceplayer EcruteakPokecenter1FPokefanMText

EcruteakPokecenter1FGymGuideScript:
	jumptextfaceplayer EcruteakPokecenter1FGymGuideText

EcruteakPokecenter1FBillMovement1:
	step UP
	step UP
	step UP
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head UP
	step_end

EcruteakPokecenter1FBillMovement2:
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

EcruteakPokecenter1FPlayerMovement1:
	step UP
	step UP
	step UP
	step_end

EcruteakPokecenter1F_BillText1:
	text "Hi, <PLAYER>!"

	para "I figured I could"
	line "find you in here."

	para "I have something"
	line "for you!"
	done

	text "! "
	done

EcruteakPokecenter1F_BillText2:
	text "That came from "
	line "SINNOH. "

	para "You can use it to"
	line "evolve an EEVEE"
	cont "into a GLACEON. "

	para "It will say NOT"
	line "ABLE, but use it"
	cont "anyway! "
	done

EcruteakPokecenter1FBillFarewellScript:
	writetext EcruteakPokecenter1FGoodLuckText
	waitbutton
	closetext
	end

EcruteakPokecenter1FGoodLuckText:
	text "Good luck on your"
	line "journey, <PLAYER>!"
	done

EcruteakPokecenter1FPhoneCallScript:
	jumptextfaceplayer EcruteakPokecenter1FPhoneCallText

EcruteakPokecenter1FPhoneCallText:
	text "I just got a call"
	line "from my girlfriend"
	cont "on ROUTE 30."

	para "Some 'JOEY' guy"
	line "keeps trying to"
	cont "flirt with her!"
	done

EcruteakPokecenter1FPokefanMText:
	text "The way the KIMONO"
	line "GIRLS dance is"

	para "marvelous. Just"
	line "like the way they"
	cont "use their #MON."
	done

EcruteakPokecenter1FCooltrainerFText:
	text "MORTY, the GYM"
	line "LEADER, is soooo"
	cont "cool."

	para "His #MON are"
	line "really tough too."
	done

EcruteakPokecenter1FGymGuideText:
	text "I just installed"
	line "the latest build"

	para "of PIPLUP OS on my"
	line "laptop!"
	done

EcruteakPokecenter1FConspiracyText:
	text "nspir-"
	line "acy. I know it!"
	done

EcruteakPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 5, 7, ECRUTEAK_CITY, 11
	warp_event 6, 7, ECRUTEAK_CITY, 11
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakPokecenter1FNurseScript, -1
	object_event 0, 2, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakPokecenter1FPokefanMScript, -1
	object_event 2, 6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakPokecenter1FPhoneCallScript, -1
	object_event 11, 5, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_BROWN, OBJECTTYPE_SCRIPT, 0, EcruteakPokecenter1FGymGuideScript, -1
	object_event 8, 4, SPRITE_NEIGHBOR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, EcruteakPokecenter1FBillConversationScript, EVENT_BEAT_SWIMMERF_KARA

EcruteakPokecenter1FBillConversationScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_SWIMMERF_KARA
	iftrue EcruteakPokecenter1FBillFarewellScript
	writetext EcruteakPokecenter1F_BillText1
	promptbutton
	verbosegiveitem HEART_SCALE, 1
	iffalse EcruteakPokecenter1FMissingPokemonScript
	writetext EcruteakPokecenter1FHaveYouSeenText
	waitbutton
	setevent EVENT_BEAT_SWIMMERF_KARA
	closetext
	end

EcruteakPokecenter1FMissingPokemonScript:
	writetext EcruteakPokecenter1FMissingPokemonText
	waitbutton
	closetext
	end

EcruteakPokecenter1FHaveYouSeenText:
	text "Not sure if you've"
	line "seen one of those"

	para "before, but that's"
	line "a HEART SCALE!"

	para "MOVE TUTORS will"
	line "teach one of your"

	para "#MON a new move"
	line "in exchange for"
	cont "one of those."

	para "Pretty handy, huh?"
	done

EcruteakPokecenter1FMissingPokemonText:
	text "Oh, I guess you"
	line "don't have any"
	cont "room for this."

	para "I'll wait here!"
	done
