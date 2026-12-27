	object_const_def
	const ECRUTEAKCITY_FISHER
	const ECRUTEAKCITY_GRAMPS2
	const ECRUTEAKCITY_YOUNGSTER
	const ECRUTEAKCITY_FISHER2
	const ECRUTEAKCITY_LASS
	const ECRUTEAKCITY_GRAMPS

EcruteakCity_MapScripts:
	def_scene_scripts
	scene_const SCENE_ECRUTEAKCITY_ASK_TRAINER
	scene_const SCENE_ECRUTEAKCITY_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, EcruteakCityFlypointCallback

EcruteakCityFlypointCallback:
	setflag ENGINE_FLYPOINT_ECRUTEAK
	endcallback

EcruteakCityGramps1Script:
	jumptextfaceplayer EcruteakCityGramps1Text

EcruteakCityGramps2Script:
	jumptextfaceplayer EcruteakCityGramps2Text

EcruteakCityLass1Script:
	jumptextfaceplayer EcruteakCityLass1Text

	faceplayer
	opentext
	checkevent EVENT_RELEASED_THE_BEASTS
	iftrue EcruteakCityGiveSurfScript
	writetext EcruteakCityMissingDaughterText
	waitbutton
	closetext
	end
	writetext EcruteakCityDaughterRescuedText
	waitbutton
	closetext
	end

EcruteakCityFisherScript:
	faceplayer
	opentext
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue EcruteakCityFisherScript_JasmineReturned
	writetext EcruteakCityFisherText
	waitbutton
	closetext
	end

EcruteakCityFisherScript_JasmineReturned:
	writetext EcruteakCityGreetingJaelText
	waitbutton
	closetext
	end

EcruteakCityYoungsterScript:
	jumptextfaceplayer EcruteakCityYoungsterText

EcruteakCitySign:
	jumptext EcruteakCitySignText

TinTowerSign:
	jumptext TinTowerSignText

EcruteakGymSign:
	jumptext EcruteakGymSignText

EcruteakDanceTheaterSign:
	jumptext EcruteakDanceTheaterSignText

BurnedTowerSign:
	jumptext BurnedTowerSignText

EcruteakCityPokecenterSign:
	jumpstd PokecenterSignScript

EcruteakCityMartSign:
	jumpstd MartSignScript

	hiddenitem HYPER_POTION, EVENT_ECRUTEAK_CITY_HIDDEN_HYPER_POTION

EcruteakCityMissingDaughterText:
	text "Oh, no. Oh, no…"

	para "My daughter is"
	line "missing."

	para "No… She couldn't"
	line "have gone to the"
	cont "BURNED TOWER."

	para "I told her not to"
	line "go near it…"

	para "People seem to"
	line "disappear there…"

	para "Oh, what should I"
	line "do…?"
	done

EcruteakCityGramps1Text:
	text "My ZIGZAGOON is"
	line "always finding "

	para "stray items and"
	line "picking them up."
	done

EcruteakCityGramps2Text:
	text "This small pond is"
	line "actually fed by a"
	cont "hot spring. "

	para "Even during the"
	line "winter like this,"
	cont "it won't freeze. "

	para "Your #MON can"
	line "SURF across it to"
	cont "reach TIN TOWER. "
	done

EcruteakCityLass1Text:
	text "I'm going to ask"
	line "REI to bless my"
	cont "#MON."

	para "It makes them"
	line "happier. "
	done

EcruteakCityGiveSurfScript:
	writetext EcruteakCityDaughterRescuedText
	promptbutton
	verbosegiveitem HM_SURF
	waitbutton
	closetext
	setevent EVENT_GOT_SURF_FROM_MISSING_GIRLS_MOTHER
	end

EcruteakCityThankPlayerScript:
	writetext EcruteakCityThankYouForFindingText
	waitbutton
	closetext
	end

EcruteakCityThankYouForFindingText:
	text "Thanks again for"
	line "finding my"
	cont "daughter!"
	done

EcruteakCityDaughterRescuedText:
	text "Thank you so much"
	line "for finding my"
	cont "daughter!"

	para "I really owe you"
	line "one! "
	done

EcruteakCityFisherText:
	text "Heya, JACK! "

	para "…Oh, I'm sorry. I"
	line "thought you were"
	cont "somebody else. "

	para "I should really"
	line "remember to wear"
	cont "my glasses more"
	cont "often. "
	done

EcruteakCityGreetingJaelText:
	text "Oh, hey JAEL! I"
	line "haven't seen you"
	cont "in months!"

	para "…Oops, my mistake."
	line "I thought you were"
	cont "somebody else…"
	done

EcruteakCityYoungsterText:
	text "My #MON got a"
	line "lot happier when I"
	cont "had it blessed."

	para "You should try it."
	done

EcruteakCitySignText:
	text "ECRUTEAK CITY"
	line "A Historical City"

	para "Where the Past"
	line "Meets the Present"
	done

TinTowerSignText:
	text "TIN TOWER"

	para "A legendary #-"
	line "MON is said to"
	cont "roost here."
	done

EcruteakGymSignText:
	text "ECRUTEAK CITY"
	line "#MON GYM"
	cont "LEADER: MORTY"

	para "The Mystic Seer of"
	line "the Future"
	done

EcruteakDanceTheaterSignText:
	text "ECRUTEAK DANCE"
	line "THEATER"
	done

BurnedTowerSignText:
	text "BURNED TOWER"

	para "It was destroyed"
	line "by a mysterious"
	cont "fire."

	para "Please stay away,"
	line "as it is unsafe."
	done

EcruteakCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 35, 26, ROUTE_42_ECRUTEAK_GATE, 1
	warp_event 35, 27, ROUTE_42_ECRUTEAK_GATE, 2
	warp_event  0, 18, ROUTE_38_ECRUTEAK_GATE, 3
	warp_event  0, 19, ROUTE_38_ECRUTEAK_GATE, 4
	warp_event  5,  5, BURNED_TOWER_1F, 1
	warp_event 17, 11, TIN_TOWER_APPROACH, 1
	warp_event 18, 11, TIN_TOWER_APPROACH, 2
	warp_event 5, 17, ECRUTEAK_LUGIA_SPEECH_HOUSE, 1
	warp_event 6, 26, ECRUTEAK_GYM, 1
	warp_event 13, 26, ECRUTEAK_ITEMFINDER_HOUSE, 1
	warp_event 23, 27, ECRUTEAK_POKECENTER_1F, 1
	warp_event 23, 21, DANCE_THEATER, 1
	warp_event 29, 21, ECRUTEAK_MART, 2
	warp_event 37, 9, TIN_TOWER_1F, 1

	def_coord_events
	coord_event 5, 10, SCENE_ECRUTEAKCITY_ASK_TRAINER, EcruteakCityAskTrainerScript

	def_bg_events
	bg_event  2, 10, BGEVENT_READ, BurnedTowerSign
	bg_event 15, 21, BGEVENT_READ, EcruteakCitySign
	bg_event 21, 21, BGEVENT_READ, EcruteakDanceTheaterSign
	bg_event 4, 26, BGEVENT_READ, EcruteakGymSign
	bg_event 35, 9, BGEVENT_READ, TinTowerSign
	bg_event 24, 27, BGEVENT_READ, EcruteakCityPokecenterSign
	bg_event 30, 21, BGEVENT_READ, EcruteakCityMartSign

	def_object_events
	object_event 7, 8, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityMissingDaughterScript, EVENT_RELEASED_THE_BEASTS
	object_event 31, 22, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityGramps1Script, -1
	object_event 18, 23, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityYoungsterScript, -1
	object_event 10, 19, SPRITE_FISHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, EcruteakCityFisherScript, -1
	object_event 17, 15, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, EcruteakCityLass1Script, -1
	object_event 22, 14, SPRITE_GRAMPS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakCityGramps2Script, -1

EcruteakCityMissingDaughterScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SURF_FROM_MISSING_GIRLS_MOTHER
	iftrue EcruteakCityThankPlayerScript
	checkevent EVENT_RELEASED_THE_BEASTS
	iftrue EcruteakCityGiveSurfScript
	writetext EcruteakCityMissingDaughterText
	waitbutton
	closetext
	end

EcruteakCityAskTrainerScript:
	showemote EMOTE_SHOCK, ECRUTEAKCITY_FISHER, 15
	applymovement ECRUTEAKCITY_FISHER, EcruteakCityFisherApproachesMovement
	opentext
	writetext EcruteakCityTrainerQuestionText
	waitbutton
	closetext
	applymovement ECRUTEAKCITY_FISHER, EcruteakCityFisherReturnsMovement
	setscene SCENE_ECRUTEAKCITY_NOOP
	end

EcruteakCityFisherApproachesMovement:
	step DOWN
	step DOWN
	step LEFT
	step_end

EcruteakCityFisherReturnsMovement:
	step RIGHT
	step UP
	step UP
	turn_head DOWN
	step_end

EcruteakCityTrainerQuestionText:
	text "Excuse me, are you"
	line "a trainer?"

	para "I'm really in"
	line "trouble here, my"

	para "daughter has gone"
	line "missing and I"

	para "don't know where"
	line "she could have"
	cont "gotten off to."

	para "She's too young to"
	line "raise #MON, so"

	para "I know she is in"
	line "danger."

	para "If you find her,"
	line "please bring her"
	cont "back here to me!"
	done
