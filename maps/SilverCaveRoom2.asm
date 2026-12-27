	object_const_def
	const SILVERCAVEROOM2_SLOWPOKE
	const SILVERCAVEROOM2_LUGIA
	const SILVERCAVEROOM2_YOUNGSTER
	const SILVERCAVEROOM2_LASS
	const SILVERCAVEROOM2_TEACHER
	const SILVERCAVEROOM2_ROCKET
	const SILVERCAVEROOM2_POKEFAN_M

SilverCaveRoom2_MapScripts:
	def_scene_scripts
	scene_script SilverCaveRoom2HideGuardianScript, SCENE_SILVERCAVEROOM2_HIDE_GUARDIAN
	scene_script SilverCaveRoom2NoopScript, SCENE_SILVERCAVEROOM2_NOOP

	def_callbacks

SilverCaveRoom2_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 8, 5, SILVER_CAVE_ROOM_1, 2
	warp_event 15, 13, OLIVINE_LIGHTHOUSE_4F, 3
	warp_event 5, 28, WHIRL_ISLAND_SW, 1
	warp_event 19, 34, WHIRL_ISLAND_NE, 1
	warp_event 9, 38, WHIRL_ISLAND_CAVE, 1

	def_coord_events
	coord_event 10, 17, SCENE_SILVERCAVEROOM2_HIDE_GUARDIAN, SilverCaveRoom2RoughWaterScript
	coord_event 11, 17, SCENE_SILVERCAVEROOM2_HIDE_GUARDIAN, SilverCaveRoom2RoughWaterScript

	def_bg_events
	bg_event 14, 14, BGEVENT_READ, SilverCaveRoom2BeachShackSignScript
	bg_event 18, 20, BGEVENT_READ, SilverCaveRoom2PlaceOrbsScript

	def_object_events
	object_event 17, 20, SPRITE_SLOWPOKE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveRoom2SlowkingHasOrbsScript, -1
	object_event 18, 20, SPRITE_LUGIA, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_BEAT_FALKNER
	object_event 3, 9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveRoom2TalkingSlowkingScript, -1
	object_event 21, 23, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 2, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveRoom2LegendWarningScript, -1
	object_event 8, 14, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 2, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveRoom2FestivalFanScript, -1
	object_event 15, 18, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveRoom2FestivalLegendScript, -1
	object_event 15, 23, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveRoom2CostumeScript, -1

SilverCaveRoom2NoopScript:
	end

SilverCaveRoom2SlowkingNeedsHelpText:
	text "SLOWKING: I could"
	line "use pants."
	done

SilverCaveRoom2SlowkingGreetingText:
	text "SLOWKING: Oh great"
	line "trainer!"

	para "The legend has"
	line "foretold of your"
	cont "arrival!"

	para "As the chosen one,"
	line "you must travel to"

	para "each of the three"
	line "islands South of"
	cont "this beach."

	para "You must collect"
	line "an orb from each"

	para "of the three"
	line "shrines, and bring"
	cont "them back here."

	para "Only then will the"
	line "GREAT GUARDIAN"

	para "restore balance to"
	line "the world!"
	done

SilverCaveRoom2SlowkingMissingOrbsText:
	text "SLOWKING: You have"
	line "not collected all"
	cont "the orbs yet!"

	para "You can do it, oh"
	line "Chosen One!"
	done

SilverCaveRoom2SlowkingHasOrbsText:
	text "SLOWKING: You have"
	line "collected all the"
	cont "orbs!"

	para "Now, place them in"
	line "the shrine here."
	done

SilverCaveRoom2SlowkingGuardianText:
	text "SLOWKING: The"
	line "GREAT GUARDIAN"
	cont "actually made an"
	cont "appearance!"

	para "It has been many"
	line "years since this"

	para "happened at the"
	line "festival!"

	para "<PLAYER>, you"
	line "are indeed a very"
	cont "skilled trainer!"

	para "I pray you will"
	line "never forget this"
	cont "day!"
	done

SilverCaveRoom2FestivalLegendText:
	text "So, I thought this"
	line "was a costume type"
	cont "deal."

	para "This is awkward."
	done

SilverCaveRoom2LegendWarningText:
	text "Don't let this"
	line "legend scare you,"

	para "it's all just for"
	line "the festival!"
	done

SilverCaveRoom2SawLugiaText:
	text "Wow! Was that"
	line "LUGIA?"

	para "That's amazing!"
	done

SilverCaveRoom2TalkingSlowkingText:
	text "I've never seen a"
	line "talking SLOWKING"
	cont "before. "

	para "I guess there's a"
	line "first time for"
	cont "everything though!"
	done

SilverCaveRoom2BeachShackSignText:
	text "BEACH SHACK "
	done

SilverCaveRoom2ShackFragmentText:
	text "ck."
	done

SilverCaveRoom2CostumeText:
	text "Is that guy really"
	line "dressed like TEAM"
	cont "ROCKET?"

	para "That's not even"
	line "funny."
	done

SilverCaveRoom2FestivalFanText:
	text "I love the Legend"
	line "Festival!"

	para "It's so much fun"
	line "every year."
	done

SilverCaveRoom2ShrineDescriptionText:
	text "It's a shrine in"
	line "honor of the GREAT"
	cont "GUARDIAN of the"
	cont "seas."
	done

SilverCaveRoom2OrbSlotsText:
	text "There are three"
	line "slots for the orbs"
	cont "but I don't have"
	cont "all of them yet."
	done

SilverCaveRoom2PlacedOrbsText:
	text "<PLAYER> placed"
	line "the orbs into the"
	cont "shrine."
	done

SilverCaveRoom2SlowkingLugiaAppearsText:
	text "SLOWKING: Oh my!"
	line "Can it be!"
	done

SilverCaveRoom2LugiaCryText:
	text "LUGIA: Gyaas!"
	done

SilverCaveRoom2RoughWaterText:
	text "The water is rough"
	line "and discouraging. "

	para "I don't want to go"
	line "out in all that!  "
	done

SilverCaveRoom2FestivalLegendScript:
	jumptextfaceplayer SilverCaveRoom2FestivalLegendText

SilverCaveRoom2LegendWarningScript:
	faceplayer
	checkevent EVENT_BEAT_SWIMMERM_KIRK
	iftrue SilverCaveRoom2SawLugiaScript
	jumptext SilverCaveRoom2LegendWarningText

SilverCaveRoom2SawLugiaScript:
	jumptext SilverCaveRoom2SawLugiaText

SilverCaveRoom2TalkingSlowkingScript:
	jumptextfaceplayer SilverCaveRoom2TalkingSlowkingText

SilverCaveRoom2BeachShackSignScript:
	jumptext SilverCaveRoom2BeachShackSignText

SilverCaveRoom2CostumeScript:
	jumptextfaceplayer SilverCaveRoom2CostumeText

SilverCaveRoom2FestivalFanScript:
	jumptextfaceplayer SilverCaveRoom2FestivalFanText

SilverCaveRoom2RoughWaterScript:
	opentext
	writetext SilverCaveRoom2RoughWaterText
	waitbutton
	closetext
	applymovement PLAYER, SilverCaveRoom2PlayerStepsUpMovement
	end

SilverCaveRoom2PlayerStepsUpMovement:
	step UP
	step_end

SilverCaveRoom2SlowkingHasOrbsScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_SAGE_NICO
	iffalse SilverCaveRoom2SlowkingNeedsHelpScript
	checkevent EVENT_BEAT_SWIMMERM_KIRK
	iftrue SilverCaveRoom2SlowkingGuardianScript
	checkevent EVENT_BEAT_SWIMMERM_BERKE
	iffalse SilverCaveRoom2SlowkingGreetingScript
	checkevent EVENT_ICE_PATH_B1F_IRON
	iffalse SilverCaveRoom2SlowkingMissingOrbsScript
	checkevent EVENT_BEAT_SAGE_CHOW
	iffalse SilverCaveRoom2SlowkingMissingOrbsScript
	checkevent EVENT_BEAT_SAGE_EDMOND
	iffalse SilverCaveRoom2SlowkingMissingOrbsScript
	writetext SilverCaveRoom2SlowkingHasOrbsText
	waitbutton
	closetext
	end

SilverCaveRoom2SlowkingNeedsHelpScript:
	writetext SilverCaveRoom2SlowkingNeedsHelpText
	waitbutton
	closetext
	end

SilverCaveRoom2SlowkingGuardianScript:
	writetext SilverCaveRoom2SlowkingGuardianText
	waitbutton
	closetext
	end

SilverCaveRoom2SlowkingGreetingScript:
	writetext SilverCaveRoom2SlowkingGreetingText
	waitbutton
	closetext
	setevent EVENT_BEAT_SWIMMERM_BERKE
	setscene SCENE_SILVERCAVEROOM2_NOOP
	end

SilverCaveRoom2SlowkingMissingOrbsScript:
	writetext SilverCaveRoom2SlowkingMissingOrbsText
	waitbutton
	closetext
	end

SilverCaveRoom2PlaceOrbsScript:
	opentext
	checkevent EVENT_BEAT_SWIMMERM_KIRK
	iftrue SilverCaveRoom2InspectShrineScript
	checkevent EVENT_BEAT_SWIMMERM_BERKE
	iffalse SilverCaveRoom2InspectShrineScript
	checkevent EVENT_ICE_PATH_B1F_IRON
	iffalse SilverCaveRoom2CheckOrbSlotsScript
	checkevent EVENT_BEAT_SAGE_CHOW
	iffalse SilverCaveRoom2CheckOrbSlotsScript
	checkevent EVENT_BEAT_SAGE_EDMOND
	iffalse SilverCaveRoom2CheckOrbSlotsScript
	writetext SilverCaveRoom2PlacedOrbsText
	waitbutton
	takeitem BLUE_ORB, 1
	takeitem YELLOW_ORB, 1
	takeitem RED_ORB, 1
	closetext
	earthquake 2
	appear SILVERCAVEROOM2_LUGIA
	opentext
	writetext SilverCaveRoom2SlowkingLugiaAppearsText
	waitbutton
	cry LUGIA
	writetext SilverCaveRoom2LugiaCryText
	waitbutton
	closetext
	setlasttalked -1
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon LUGIA, 40
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_SWIMMERM_KIRK
	disappear SILVERCAVEROOM2_LUGIA
	end

SilverCaveRoom2InspectShrineScript:
	writetext SilverCaveRoom2ShrineDescriptionText
	waitbutton
	closetext
	end

SilverCaveRoom2CheckOrbSlotsScript:
	writetext SilverCaveRoom2OrbSlotsText
	waitbutton
	closetext

SilverCaveRoom2EndShrineSceneScript:
	end

SilverCaveRoom2HideGuardianScript:
	disappear SILVERCAVEROOM2_LUGIA
	checkevent EVENT_BEAT_SAGE_NICO
	iftrue SilverCaveRoom2EndShrineSceneScript
	disappear SILVERCAVEROOM2_LASS
	disappear SILVERCAVEROOM2_ROCKET
	disappear SILVERCAVEROOM2_POKEFAN_M
	end
