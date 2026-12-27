	object_const_def
	const PLAYERSHOUSE1F_MOM1
	const PLAYERSHOUSE1F_GRANNY
	const PLAYERSHOUSE1F_MOM3
	const PLAYERSHOUSE1F_GRAMPS

PlayersHouse1F_MapScripts:
	def_scene_scripts
	scene_script PlayersHouse1FMeetMomScene, SCENE_PLAYERSHOUSE1F_MEET_MOM
	scene_script PlayersHouse1FNoopScene,    SCENE_PLAYERSHOUSE1F_NOOP

	def_callbacks

PlayersHouse1FMeetMomScene:
	sdefer MeetMomScript
	end

PlayersHouse1FNoopScene:
	end

MeetMomScript:
	applymovement PLAYER, PlayersHouseDownstairsMovement
	playmusic MUSIC_MOM
	turnobject PLAYERSHOUSE1F_MOM1, UP
	showemote EMOTE_SHOCK, PLAYERSHOUSE1F_MOM1, 15
	applymovement PLAYERSHOUSE1F_MOM1, MomWalksToPlayerMovement
	setscene SCENE_PLAYERSHOUSE1F_NOOP
	setevent EVENT_PLAYERS_HOUSE_MOM_1
	clearevent EVENT_PLAYERS_HOUSE_MOM_2
	opentext
	writetext ElmsLookingForYouText
	promptbutton
	sjump PlayersHouse1FMomDaylightSavingScript

	addcellnum PHONE_MOM
	setscene SCENE_PLAYERSHOUSE1F_NOOP
	setevent EVENT_PLAYERS_HOUSE_MOM_1
	clearevent EVENT_PLAYERS_HOUSE_MOM_2
	writetext MomGivesPokegearText
	promptbutton
	special SetDayOfWeek

MeetMomScript_SetDayOfWeek:
	writetext IsItDSTText
	yesorno
	iffalse MeetMomScript_WrongDay
	special InitialSetDSTFlag
	yesorno
	iffalse MeetMomScript_SetDayOfWeek
	sjump PlayersHouse1FMomDaylightSavingScript

MeetMomScript_WrongDay:
	special InitialClearDSTFlag
	yesorno
	iffalse MeetMomScript_SetDayOfWeek

PlayersHouse1FMomDaylightSavingScript:
	writetext ComeHomeForDSTText
	promptbutton
	special NameRival
	writetext InstructionsNextText
	waitbutton
	closetext
	applymovement PLAYERSHOUSE1F_MOM1, MomWalksBackMovement
	special RestartMapMusic
	scall PlayersHouse1FChooseNeighborScript
	end

PlayersHouse1FPokegearName:
	db "#GEAR@"
	jumpstd ReceiveItemScript
	end

MomScript:
	faceplayer
	opentext
	checkevent EVENT_FIRST_TIME_BANKING_WITH_MOM
	iftrue MomScript_FirstTimeBanking
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue MomScript_GotAPokemon
	writetext HurryUpElmIsWaitingText
	waitbutton
	closetext
	end

	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue MomScript_GotAPokemon
	writetext HurryUpElmIsWaitingText
	waitbutton
	closetext
	end

MomScript_GotAPokemon:
	writetext SoWhatWasProfElmsErrandText
	waitbutton
	closetext
	end

MomScript_FirstTimeBanking:
	writetext ImBehindYouText
	waitbutton
	closetext
	end

	setevent EVENT_FIRST_TIME_BANKING_WITH_MOM
	setevent EVENT_TALKED_TO_MOM_AFTER_MYSTERY_EGG_QUEST
	special BankOfMom
	waitbutton
	closetext
	end

PlayersHouse1FTVScript:
	jumptext PlayersHouse1FTVText

PlayersHouse1FStoveScript:
	jumptext PlayersHouse1FStoveText

PlayersHouse1FSinkScript:
	jumptext PlayersHouse1FSinkText

PlayersHouse1FFridgeScript:
	jumptext PlayersHouse1FFridgeText

PlayersHouseDownstairsMovement:
	step DOWN
	step_end

MomWalksToPlayerMovement:
	slow_step RIGHT
	slow_step RIGHT
	slow_step UP
	step_end

MomWalksBackMovement:
	slow_step DOWN
	slow_step LEFT
	slow_step LEFT
	step_end

ElmsLookingForYouText:
	text "MOM: Oh good,"
	line "you're all set."

	para "You're looking"
	line "like a trainer"
	cont "already."

	para "Make sure you stay"
	line "out of trouble out"
	cont "there on your own."

	para "I hope you"
	line "remembered the"
	cont "POTION in your PC."

	para "You'll want it!"
	done

MomGivesPokegearText:
	text "Oh, nice! "
	line "It's a #GEAR! "

	para "It's essential if"
	line "you want to be a"
	cont "good trainer. "

	para "Oh, the day of the"
	line "week isn't set."

	para "You mustn't forget"
	line "that!"
	done

IsItDSTText:
	text "Is it Daylight"
	line "Saving Time now?"
	done

ComeHomeForDSTText:
	text "Oh! PROF. ELM's "
	line "daughter came by"
	cont "here earlier. "

	para "She seems like a"
	line "nice girl. "

	para "What was her name"
	line "again? "
	done

KnowTheInstructionsText:
	text "Don't you just"
	line "turn the #GEAR"

	para "on and select the"
	line "PHONE icon?"
	done

DontKnowTheInstructionsText:
	text "I'll read the"
	line "instructions."

	para "Turn the #GEAR"
	line "on and select the"
	cont "PHONE icon."
	done

InstructionsNextText:
	text "Ah, that's right!"
	line "She's <RIVAL>!"

	para "Anyway, I've kept"
	line "you too long."

	para "PROF. ELM will be"
	line "wondering where"
	cont "you are! "
	done

HurryUpElmIsWaitingText:
	text "PROF.ELM is wait-"
	line "ing for you."

	para "Hurry up, baby!"
	done

SoWhatWasProfElmsErrandText:
	text "I hope you have"
	line "fun on your"
	cont "adventure!"

	para "I'll keep your"
	line "room clean for you"

	para "if you want to"
	line "stop by to rest or"
	cont "visit."
	done

ImBehindYouText:
	text "<PLAYER>, do it!"

	para "I'm behind you all"
	line "the way!"
	done

PlayersHouse1FStoveText:
	text "Mom's baking"
	line "sugar cookies!"

	para "My favourite!"
	done

PlayersHouse1FSinkText:
	text "The sink is spot-"
	line "less. Mom likes it"
	cont "clean."
	done

PlayersHouse1FFridgeText:
	text "Let's see what's"
	line "in the fridge…"

	para "FRESH WATER and"
	line "tasty LEMONADE!"
	done

PlayersHouse1FTVText:
	text "There's a movie on"
	line "TV: A sleigh being"
	cont "pulled by STANTLER"

	para "flies away as "
	line "SANTA waves good"
	cont "night. "
	done

PlayersHouse1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 2, 7, NEW_BARK_TOWN, 2
	warp_event 3, 7, NEW_BARK_TOWN, 2
	warp_event  9,  0, PLAYERS_HOUSE_2F, 1

	def_coord_events

	def_bg_events
	bg_event 1, 1, BGEVENT_READ, PlayersHouse1FStoveScript
	bg_event 0, 1, BGEVENT_READ, PlayersHouse1FSinkScript
	bg_event  2,  1, BGEVENT_READ, PlayersHouse1FFridgeScript
	bg_event  4,  1, BGEVENT_READ, PlayersHouse1FTVScript

	def_object_events
	object_event  7,  3, SPRITE_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MomScript, EVENT_PLAYERS_HOUSE_MOM_1
	object_event 4, 3, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouse1FGrandmaChristmasScript, -1
	object_event 7, 3, SPRITE_MOM, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MomScript, EVENT_PLAYERS_HOUSE_MOM_2
	object_event 4, 4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouse1FGrandpaChristmasScript, -1

PlayersHouse1FGrandmaChristmasText:
	text "GRANDMA: Merry"
	line "Christmas,"
	cont "<PLAYER>!"

	para "I love that scarf."
	line "It makes you favor"
	cont "TOM BAKER a bit!"
	done

PlayersHouse1FGrandpaChristmasText:
	text "GRANDPA: Happy"
	line "Christmas!"

	para "You staying out of"
	line "trouble so SANTA"

	para "CLAUS will bring"
	line "you what you asked"
	cont "him for?"
	done

	jumptextfaceplayer PlayersHouse1FGrandmaChristmasText

PlayersHouse1FGrandpaChristmasScript:
	jumptextfaceplayer PlayersHouse1FGrandpaChristmasText

PlayersHouse1FChooseNeighborScript:
	readmem wPlayerGender
	iftrue PlayersHouse1FSetHiroSpriteScript
	variablesprite SPRITE_NEIGHBOR, SPRITE_MEI
	end

PlayersHouse1FSetHiroSpriteScript:
	setevent EVENT_ROUTE_2_HIDDEN_REVIVE
	variablesprite SPRITE_NEIGHBOR, SPRITE_CHRIS
	end

PlayersHouse1FGrandmaChristmasScript:
	faceplayer
	opentext
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue PlayersHouse1FGrandmaGreetingScript
	writetext PlayersHouse1FGrandmaChristmasText
	waitbutton
	closetext
	end

PlayersHouse1FGrandmaGreetingScript:
	writetext PlayersHouse1FGrandmaGreetingText
	waitbutton
	closetext
	end

PlayersHouse1FGrandmaGreetingText:
	text "GRANDMA: Oh honey,"
	line "isn't your skirt a"
	cont "bit short for this"
	cont "weather?"

	para "Don't catch a cold"
	line "on me now!"
	done
