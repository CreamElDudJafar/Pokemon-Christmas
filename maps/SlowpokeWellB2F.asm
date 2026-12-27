SlowpokeWellB2F_MapScripts:
	def_scene_scripts
	scene_const SCENE_SLOWPOKEWELLB2F_CHECK_MOVEMENT

	def_callbacks

SlowpokeWellB2FGymGuideScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_KINGS_ROCK_IN_SLOWPOKE_WELL
	iftrue SlowpokeWellB2FGymGuideScript_GotKingsRock
	writetext SlowpokeWellB2FGymGuideText
	promptbutton
	verbosegiveitem TM_HIDDEN_POWER
	iffalse SlowpokeWellB2FGymGuideScript_NoRoom
	setevent EVENT_GOT_KINGS_ROCK_IN_SLOWPOKE_WELL

SlowpokeWellB2FGymGuideScript_NoRoom:
	closetext
	end

SlowpokeWellB2FGymGuideScript_GotKingsRock:
	writetext SlowpokeWellB2FGymGuideText_GotKingsRock
	waitbutton
	closetext
	end

SlowpokeWellB2FTMRainDance:
	itemball TM_RAIN_DANCE

SlowpokeWellB2FGymGuideText:
	text "Meditating deep"
	line "underground has"
	cont "helped me to find"
	cont "inner strength."

	para "Your #MON can"
	line "find their inner"
	cont "strength as well."

	para "But unlike me, all"
	line "a #MON needs is"
	cont "a TM."

	para "Take this TM and"
	line "embrace the HIDDEN"
	cont "POWER."
	done

SlowpokeWellB2FGymGuideText_GotKingsRock:
	text "Through patience"
	line "and meditation,"

	para "I have learned"
	line "much about the"
	cont "ways of #MON."
	done

SlowpokeWellB2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 3, 31, SLOWPOKE_WELL_B1F, 2
	warp_event 35, 29, SLOWPOKE_WELL_B2F, 3
	warp_event 11, 9, SLOWPOKE_WELL_B2F, 2
	warp_event 37, 22, ELMS_LAB, 1

	def_coord_events
	coord_event 8, 23, SCENE_SLOWPOKEWELLB2F_CHECK_MOVEMENT, SlowpokeWellB2FCheckMovementScript

	def_bg_events

	def_object_events
	object_event 7, 28, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 2, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB2FMuddySlopeScript, -1
	object_event 22, 27, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SlowpokeWellB2FTMRainDance, EVENT_SLOWPOKE_WELL_B2F_TM_RAIN_DANCE
	object_event 19, 6, SPRITE_ELDER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB2FGymGuideScript, -1

SlowpokeWellB2FMuddySlopeScript:
	faceplayer
	opentext
	checkitem BICYCLE
	iftrue SlowpokeWellB2FBicycleHintScript
	writetext SlowpokeWellB2FMuddySlopeText
	waitbutton
	closetext
	end

SlowpokeWellB2FBicycleHintScript:
	writetext SlowpokeWellB2FBicycleHintText
	waitbutton
	closetext
	end

SlowpokeWellB2FMuddySlopeText:
	text "That muddy slope"
	line "is too steep!"

	para "A BICYCLE might be"
	line "fast enough to get"
	cont "up it, though!"
	done

SlowpokeWellB2FBicycleHintText:
	text "I bet your BICYCLE"
	line "would let you get"
	cont "up that slope!"
	done

SlowpokeWellB2FCheckMovementScript:
	readvar VAR_MOVEMENT
	ifequal 1, SlowpokeWellB2FNoopScript
	applymovement PLAYER, SlowpokeWellB2FPlayerStepsDownMovement
	end

SlowpokeWellB2FNoopScript:
	end

SlowpokeWellB2FPlayerStepsDownMovement:
	step DOWN
	step_end
