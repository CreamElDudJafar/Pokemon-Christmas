ViridianGym_MapScripts:
	def_scene_scripts

	def_callbacks

ViridianGymGiovanniScript:
	faceplayer
	opentext
	checkflag ENGINE_EARTHBADGE
	iftrue ViridianGymGiovanniScript_FightDone
	writetext LeaderGiovanniBeforeText
	waitbutton
	closetext
	winlosstext ViridianGymGiovanniScriptBeatenText, 0
	loadtrainer GIOVANNI, GIOVANNI1
	startbattle
	reloadmapafterbattle
	scall ViridianGymDefeatGiovanniScript
	opentext
	writetext Text_ReceivedEarthBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_EARTHBADGE
	writetext LeaderGiovanniAfterText
	waitbutton
	closetext
	end

ViridianGymGiovanniScript_FightDone:
	writetext LeaderGiovanniEpilogueText
	waitbutton
	closetext
	end

ViridianGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_GIOVANNI
	iftrue ViridianGymGuideScript_ViridianGymGuideWinScript
	writetext ViridianGymGuideText
	waitbutton
	closetext
	end

ViridianGymGuideScript_ViridianGymGuideWinScript:
	writetext ViridianGymGuideWinText
	waitbutton
	closetext
	end

ViridianGymStatue:
	checkflag ENGINE_EARTHBADGE
	iftrue ViridianGymStatue_Beaten
	jumpstd GymStatue1Script

ViridianGymStatue_Beaten:
	gettrainername STRING_BUFFER_4, GIOVANNI, GIOVANNI1
	jumpstd GymStatue2Script

LeaderGiovanniBeforeText:
	text "GIOVANNI: Didn't"
	line "expect to see me"
	cont "here, did you? "

	para "TEAM ROCKET may"
	line "be on the down-"
	cont "low, but we will"
	cont "return one day<DOT>"

	para "My plan is to "
	line "resurrect TEAM"

	para "ROCKET here in my"
	line "GYM<DOT> "

	para "I may have been "
	line "beaten by a child"

	para "before, but you "
	line "underestimate me"

	para "if you think it"
	line "will happen again<DOT>"

	para "I won't let you"
	line "stand in my way!"
	done

ViridianGymGiovanniScriptBeatenText:
	text "GIOVANNI: What!"
	line "How can this be?"

	para "I… I… Fine<DOT> "
	line "You earned it<DOT> "

	para "Take your EARTH"
	line "BADGE and leave<DOT> "
	done

Text_ReceivedEarthBadge:
	text "<PLAYER> received"
	line "EARTHBADGE."
	done

LeaderGiovanniAfterText:
	text "GIVOANNI: I'm"
	line "done with this<DOT> "

	para "Fool me once,"
	line "shame on me<DOT>"

	para "Fool me twice,"
	line "I won't get fooled"
	cont "again! "

	para "TEAM ROCKET is no"
	line "more forever<DOT> "
	done

LeaderGiovanniEpilogueText:
	text "GIOVANNI: Why? "
	line "Why me? "

	para "Why is it that a"
	line "kid always defeats"
	cont "me? "
	done

ViridianGymGuideText:
	text "Yo, CHAMP in"
	line "making!"

	para "This GYM mostly"
	line "uses the GROUND-"
	cont "type<DOT>"

	para "But more important"
	line "than that is to"
	cont "look out for these"
	cont "conveyer belts<DOT>"

	para "You'll be forced"
	line "to walk one way<DOT>"

	para "Good luck,"
	line "<PLAYER>!"
	done

ViridianGymGuideWinText:
	text "Way to go, champ! "

	para "You wiped out"
	line "GIOVANNI of TEAM"
	cont "ROCKET!"

	para "I'll bet that was"
	line "a pretty tough"
	cont "battle<DOT> "
	done

ViridianGym_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 16, 17, VIRIDIAN_CITY, 1
	warp_event 17, 17, VIRIDIAN_CITY, 1

	def_coord_events

	def_bg_events
	bg_event 15, 15, BGEVENT_READ, ViridianGymStatue
	bg_event 18, 15, BGEVENT_READ, ViridianGymStatue

	def_object_events
	object_event 2, 2, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianGymGiovanniScript, EVENT_VIRIDIAN_GYM_GIOVANNI
	object_event 19, 15, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ViridianGymGuideScript, EVENT_VIRIDIAN_GYM_GIOVANNI
	object_event 12, 7, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerBurglarScott, -1
	object_event 12, 11, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerCueBallTad, -1
	object_event 16, 9, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianGymRevive, EVENT_EXPLODING_TRAP_17
	object_event 10, 1, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerCueBallLiam, -1
	object_event 6, 5, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerBurglarRyan, -1
	object_event 3, 7, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGruntMScout, -1
	object_event 3, 16, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerBurglarChad, -1

TrainerBurglarChadSeenText:
	text "Looks like we've"
	line "got company!"
	done

TrainerBurglarChadBeatenText:
	text "Guess I wasn't"
	line "ready for the"
	cont "challenge."
	done

ViridianGymFindAWayText:
	text "Good luck finding"
	line "a way to the"
	cont "BOSS, kid! Ha!"
	done

TrainerBurglarChadScript:
	endifjustbattled
	jumptextfaceplayer ViridianGymFindAWayText

TrainerGruntMScoutSeenText:
	text "Remember me from"
	line "SOUTH ISLE?"
	done

TrainerGruntMScoutBeatenText:
	text "Gah! How could I"
	line "lose again after"
	cont "training here?!"
	done

ViridianGymTrainerDefeatedText:
	text "Sure, you beat me."

	para "But you'll never"
	line "defeat GIOVANNI!"
	done

TrainerGruntMScoutScript:
	endifjustbattled
	jumptextfaceplayer ViridianGymTrainerDefeatedText

TrainerBurglarRyanSeenText:
	text "Dead end!"
	done

TrainerBurglarRyanBeatenText:
	text "Looks like it was"
	line "a dead end for me,"
	cont "too!"
	done

ViridianGymConveyorBeltsText:
	text "Confused by these"
	line "conveyor belts?"

	para "Just ignore them!"
	done

TrainerBurglarRyanScript:
	endifjustbattled
	jumptextfaceplayer ViridianGymConveyorBeltsText

TrainerCueBallTadSeenText:
	text "It takes guts to"
	line "barge in here like"
	cont "this!"

	para "Let's see how that"
	line "does for ya!"
	done

TrainerCueBallTadBeatenText:
	text "…I'd say it worked"
	line "pretty well for"
	cont "you…"
	done

ViridianGymDontGetExcitedText:
	text "Don't get too"
	line "excited just"

	para "because you beat"
	line "me!"
	done

TrainerCueBallTadScript:
	endifjustbattled
	jumptextfaceplayer ViridianGymDontGetExcitedText

TrainerBurglarScottSeenText:
	text "This GYM is no"
	line "place for kids!"
	done

TrainerBurglarScottBeatenText:
	text "…OK, maybe you're"
	line "not a kid after"
	cont "all…"
	done

ViridianGymGoAheadText:
	text "Go on ahead, then."
	done

TrainerBurglarScottScript:
	endifjustbattled
	jumptextfaceplayer ViridianGymGoAheadText

TrainerCueBallLiamSeenText:
	text "Where do you think"
	line "you're going?"
	done

TrainerCueBallLiamBeatenText:
	text "GIOVANNI, eh?"

	para "Good luck with"
	line "that."
	done

ViridianGymFaceGiovanniText:
	text "Good luck facing"
	line "GIOVANNI."

	para "You'll need it."
	done

TrainerCueBallLiamScript:
	endifjustbattled
	jumptextfaceplayer ViridianGymFaceGiovanniText

TrainerBurglarChad:
	trainer BURGLAR, BURGLAR_CHAD, EVENT_EXPLODING_TRAP_11, TrainerBurglarChadSeenText, TrainerBurglarChadBeatenText, 0, TrainerBurglarChadScript

TrainerGruntMScout:
	trainer GRUNTM, GRUNTM_SCOUT, EVENT_EXPLODING_TRAP_12, TrainerGruntMScoutSeenText, TrainerGruntMScoutBeatenText, 0, TrainerGruntMScoutScript

TrainerBurglarRyan:
	trainer BURGLAR, BURGLAR_RYAN, EVENT_EXPLODING_TRAP_13, TrainerBurglarRyanSeenText, TrainerBurglarRyanBeatenText, 0, TrainerBurglarRyanScript

TrainerCueBallTad:
	trainer CUE_BALL, CUE_BALL_TAD, EVENT_EXPLODING_TRAP_14, TrainerCueBallTadSeenText, TrainerCueBallTadBeatenText, 0, TrainerCueBallTadScript

TrainerBurglarScott:
	trainer BURGLAR, BURGLAR_SCOTT, EVENT_EXPLODING_TRAP_15, TrainerBurglarScottSeenText, TrainerBurglarScottBeatenText, 0, TrainerBurglarScottScript

TrainerCueBallLiam:
	trainer CUE_BALL, CUE_BALL_LIAM, EVENT_EXPLODING_TRAP_16, TrainerCueBallLiamSeenText, TrainerCueBallLiamBeatenText, 0, TrainerCueBallLiamScript

ViridianGymRevive:
	itemball REVIVE

ViridianGymDefeatGiovanniScript:
	setevent EVENT_BEAT_GIOVANNI
	setevent EVENT_EXPLODING_TRAP_11
	setevent EVENT_EXPLODING_TRAP_12
	setevent EVENT_EXPLODING_TRAP_13
	setevent EVENT_EXPLODING_TRAP_14
	setevent EVENT_EXPLODING_TRAP_15
	setevent EVENT_EXPLODING_TRAP_16
	end
