	object_const_def
	const SAFFRONCITY_LASS1
	const SAFFRONCITY_POKEFAN_M
	const SAFFRONCITY_COOLTRAINER_M
	const SAFFRONCITY_COOLTRAINER_F
	const SAFFRONCITY_FISHER
	const SAFFRONCITY_YOUNGSTER1
	const SAFFRONCITY_YOUNGSTER2
	const SAFFRONCITY_LASS2

SaffronCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, SaffronCityFlypointCallback

SaffronCityFlypointCallback:
	setflag ENGINE_FLYPOINT_SAFFRON
	endcallback

SaffronCityLass1Script:
	jumptextfaceplayer SaffronCityLass1Text

	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue SaffronCityLass1Script_ReturnedMachinePart
	writetext SaffronCityLass1Text
	waitbutton
	closetext
	end

SaffronCityLass1Script_ReturnedMachinePart:
	writetext SaffronCityLass1Text_ReturnedMachinePart
	waitbutton
	closetext
	end

SaffronCityPokefanMScript:
	faceplayer
	opentext
	checkevent EVENT_RETURNED_MACHINE_PART
	iftrue SaffronCityPokefanMScript_ReturnedMachinePart
	writetext SaffronCityPokefanMText
	waitbutton
	closetext
	end

SaffronCityPokefanMScript_ReturnedMachinePart:
	writetext SaffronCityPokefanMText_ReturnedMachinePart
	waitbutton
	closetext
	end

SaffronCityCooltrainerMScript:
	jumptextfaceplayer SaffronCityCooltrainerMText

SaffronCityCooltrainerFScript:
	jumptextfaceplayer SaffronCityCooltrainerFText

SaffronCityFisherScript:
	faceplayer
	opentext
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue SaffronCityFisherScript_ReturnedMachinePart
	writetext SaffronCityFisherText
	waitbutton
	closetext
	end

SaffronCityFisherScript_ReturnedMachinePart:
	writetext SaffronCityFisherText_ReturnedMachinePart
	waitbutton
	closetext
	end

SaffronCityYoungster1Script:
	jumptextfaceplayer SaffronCityYoungster1Text

SaffronCityYoungster2Script:
	jumptextfaceplayer SaffronCityYoungster2Text

SaffronCityLass2Script:
	jumptextfaceplayer SaffronCityJohtoQuestionText

SaffronCitySign:
	jumptext SaffronCitySignText

SaffronGymSign:
	jumptext SaffronGymSignText

FightingDojoSign:
	jumptext FightingDojoSignText

SilphCoSign:
	jumptext SilphCoSignText

MrPsychicsHouseSign:
	jumptext MrPsychicsHouseSignText

SaffronCityMagnetTrainStationSign:
	jumptext SaffronCityMagnetTrainStationSignText

SaffronCityPokecenterSign:
	jumpstd PokecenterSignScript

SaffronCityMartSign:
	jumpstd MartSignScript

SaffronCityLass1Text:
	text "The girl here"
	line "loves to mimic"
	cont "people. "

	para "She's finally"
	line "calmed down with"

	para "the copying people"
	line "while she is "

	para "talking to them,"
	line "though. "
	done

SaffronCityLass1Text_ReturnedMachinePart:
	text "The COPYCAT girl"
	line "looked unhappy."

	para "She said she lost"
	line "her favorite #"
	cont "DOLL--CLEFAIRY."
	done

SaffronCityPokefanMText:
	text "You came out from"
	line "JOHTO?"

	para "You can zip back"
	line "home if the MAGNET"
	cont "TRAIN's running."
	done

SaffronCityPokefanMText_ReturnedMachinePart:
	text "You came out from"
	line "JOHTO?"

	para "You can zip back"
	line "home by hopping on"
	cont "the MAGNET TRAIN."
	done

SaffronCityCooltrainerMText:
	text "SABRINA is legit"
	line "when it comes to"
	cont "PSYCHIC #MON!"

	para "I know that they"
	line "say DARK type is"

	para "supposed to be"
	line "strong against"

	para "PSYCHICs, but I"
	line "don't have any…"
	done

SaffronCityCooltrainerFText:
	text "SILPH CO. were the"
	line "ones who invented"
	cont "the MASTER BALL. "

	para "I heard LEAF used"
	line "one to catch a MEW"
	cont "a few years ago!"
	done

SaffronCityFisherText:
	text "So, are you the"
	line "JOHTO boy that's"

	para "taking on the"
	line "GYM LEADERS here?"

	para "Get it, bro! "
	done

SaffronCityFisherText_ReturnedMachinePart:
	text "Oh, you're from"
	line "JOHTO? "

	para "That's actually"
	line "really cool. "

	para "I haven't met many"
	line "JOHTO girls here. "
	done

SaffronCityYoungster1Text:
	text "I dropped my cards"
	line "so I'm putting"

	para "them all back in"
	line "order here. "
	done

SaffronCityYoungster2Text:
	text "Her name is Rio,"
	line "and she dances on"
	cont "the sand!"

	para "…Oh, sorry! I was"
	line "listening to some"
	cont "Duran Duran. "
	done

SaffronCityJohtoQuestionText:
	text "You're from JOHTO?"
	line "Great! Let me ask"
	cont "you something."

	para "Is 1999 still"
	line "the trendy phrase"
	cont "over there?"

	para "Oh, ok nevermind…"
	done

SaffronCitySignText:
	text "SAFFRON CITY"

	para "Shining, Golden"
	line "Land of Commerce"
	done

SaffronGymSignText:
	text "SAFFRON CITY"
	line "#MON GYM"
	cont "LEADER: SABRINA"

	para "The Master of"
	line "Psychic #MON!"
	done

FightingDojoSignText:
	text "Everyone Welcome!"
	line "FIGHTING DOJO"
	done

SilphCoSignText:
	text "SILPH CO."
	line "OFFICE BUILDING"
	done

MrPsychicsHouseSignText:
	text "MR.PSYCHIC'S"
	line "HOUSE"
	done

SaffronCityMagnetTrainStationSignText:
	text "SAFFRON CITY"
	line "MAGNET TRAIN"
	cont "STATION"
	done

SaffronCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 28, 4, FIGHTING_DOJO, 1
	warp_event 34, 4, SAFFRON_GYM, 1
	warp_event 25, 11, SAFFRON_MART, 2
	warp_event  9, 29, SAFFRON_POKECENTER_1F, 1
	warp_event 27, 29, MR_PSYCHICS_HOUSE, 1
	warp_event 5, 3, SAFFRON_MAGNET_TRAIN_STATION, 2
	warp_event 18, 21, SILPH_CO_1F, 1
	warp_event  9, 11, COPYCATS_HOUSE_1F, 1
	warp_event 19, 1, ROUTE_5_SAFFRON_GATE, 3
	warp_event 0, 26, ROUTE_7_SAFFRON_GATE, 3
	warp_event 0, 27, ROUTE_7_SAFFRON_GATE, 4
	warp_event 17, 35, ROUTE_6_SAFFRON_GATE, 1
	warp_event 18, 35, ROUTE_6_SAFFRON_GATE, 2
	warp_event 39, 22, ROUTE_8_SAFFRON_GATE, 1
	warp_event 39, 23, ROUTE_8_SAFFRON_GATE, 2

	def_coord_events

	def_bg_events
	bg_event 21,  5, BGEVENT_READ, SaffronCitySign
	bg_event 32, 4, BGEVENT_READ, SaffronGymSign
	bg_event 26, 4, BGEVENT_READ, FightingDojoSign
	bg_event 16, 22, BGEVENT_READ, SilphCoSign
	bg_event 26, 30, BGEVENT_READ, MrPsychicsHouseSign
	bg_event 4, 4, BGEVENT_READ, SaffronCityMagnetTrainStationSign
	bg_event 10, 29, BGEVENT_READ, SaffronCityPokecenterSign
	bg_event 26, 11, BGEVENT_READ, SaffronCityMartSign

	def_object_events
	object_event 11, 13, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SaffronCityLass1Script, -1
	object_event 8, 6, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, SaffronCityPokefanMScript, -1
	object_event 32, 6, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SaffronCityCooltrainerMScript, -1
	object_event 22, 22, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SaffronCityCooltrainerFScript, -1
	object_event 22, 30, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SaffronCityFisherScript, -1
	object_event 25, 27, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SaffronCityYoungster1Script, -1
	object_event 32, 13, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SaffronCityYoungster2Script, -1
	object_event 6, 23, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, SaffronCityLass2Script, -1
