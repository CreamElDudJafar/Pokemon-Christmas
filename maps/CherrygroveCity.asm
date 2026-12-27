	object_const_def
	const CHERRYGROVECITY_YOUNGSTER
	const CHERRYGROVECITY_OAK
	const CHERRYGROVECITY_TEACHER
	const CHERRYGROVECITY_YOUNGSTER2
	const CHERRYGROVECITY_FISHER

CherrygroveCity_MapScripts:
	def_scene_scripts
	scene_script CherrygroveCityNoop1Scene, SCENE_CHERRYGROVECITY_NOOP
	scene_script CherrygroveCityNoop2Scene, SCENE_CHERRYGROVECITY_MEET_RIVAL

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CherrygroveCityFlypointCallback

CherrygroveCityNoop1Scene:
	end

CherrygroveCityNoop2Scene:
	end

CherrygroveCityFlypointCallback:
	setflag ENGINE_FLYPOINT_CHERRYGROVE
	endcallback

	faceplayer
	opentext
	writetext GuideGentIntroText
	yesorno
	iffalse CherrygroveCityDeclineTourScript
	writetext GuideGentTourText1
	waitbutton
	closetext
	loadwildmon WOOPER, 5
	catchtutorial 3
	opentext
	writetext GuideGentPokecenterText
	waitbutton
	closetext
	end

CherrygroveCityDeclineTourScript:
	writetext GuideGentMartText
	waitbutton
	closetext
	end

	closetext
	applymovement CHERRYGROVECITY_YOUNGSTER, GuideGentMovement2
	turnobject PLAYER, UP
	opentext
	writetext GuideGentMartText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_YOUNGSTER, GuideGentMovement3
	turnobject PLAYER, UP
	opentext
	writetext GuideGentRoute30Text
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_YOUNGSTER, GuideGentMovement4
	turnobject PLAYER, LEFT
	opentext
	writetext GuideGentSeaText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_YOUNGSTER, GuideGentMovement5
	turnobject PLAYER, UP
	pause 60
	turnobject CHERRYGROVECITY_YOUNGSTER, LEFT
	turnobject PLAYER, RIGHT
	opentext
	writetext GuideGentGiftText
	promptbutton
	getstring STRING_BUFFER_4, CherrygroveMapCardName
	scall CherrygroveCityGuideGent_JumpstdReceiveItem
	setflag ENGINE_MAP_CARD
	writetext GotMapCardText
	promptbutton
	writetext GuideGentPokegearText
	waitbutton
	closetext
	stopfollow
	special RestartMapMusic
	turnobject PLAYER, UP
	applymovement CHERRYGROVECITY_YOUNGSTER, GuideGentMovement6
	playsound SFX_ENTER_DOOR
	disappear CHERRYGROVECITY_YOUNGSTER
	clearevent EVENT_GUIDE_GENT_VISIBLE_IN_CHERRYGROVE
	waitsfx
	end

CherrygroveCityGuideGent_JumpstdReceiveItem:
	jumpstd ReceiveItemScript
	end

CherrygroveMapCardName:
	db "MAP CARD@"
	writetext GuideGentNoText
	waitbutton
	closetext
	end
	moveobject CHERRYGROVECITY_OAK, 39, 7
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	special FadeOutMusic
	pause 15
	appear CHERRYGROVECITY_OAK
	applymovement CHERRYGROVECITY_OAK, CherrygroveCity_RivalWalksToYou
	turnobject PLAYER, RIGHT
	playmusic MUSIC_LASS_ENCOUNTER
	opentext
	writetext CherrygroveRivalText_Seen
	waitbutton
	closetext
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue CherrygroveRivalSceneNorth_Totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue CherrygroveRivalSceneNorth_Chikorita
	winlosstext RivalCherrygroveWinText, RivalCherrygroveLossText
	setlasttalked CHERRYGROVECITY_OAK
	loadtrainer RIVAL1, RIVAL1_1_TOTODILE
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iftrue CherrygroveRivalSceneNorth_AfterVictorious
	sjump CherrygroveRivalSceneNorth_AfterYourDefeat

CherrygroveRivalSceneNorth_Totodile:
	winlosstext RivalCherrygroveWinText, RivalCherrygroveLossText
	setlasttalked CHERRYGROVECITY_OAK
	loadtrainer RIVAL1, RIVAL1_1_CHIKORITA
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iftrue CherrygroveRivalSceneNorth_AfterVictorious
	sjump CherrygroveRivalSceneNorth_AfterYourDefeat

CherrygroveRivalSceneNorth_Chikorita:
	winlosstext RivalCherrygroveWinText, RivalCherrygroveLossText
	setlasttalked CHERRYGROVECITY_OAK
	loadtrainer RIVAL1, RIVAL1_1_CYNDAQUIL
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	iftrue CherrygroveRivalSceneNorth_AfterVictorious
	sjump CherrygroveRivalSceneNorth_AfterYourDefeat

CherrygroveRivalSceneNorth_AfterVictorious:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext CherrygroveRivalText_YouWon
	waitbutton
	closetext
	sjump CherrygroveRivalSceneNorth_FinishRival

CherrygroveRivalSceneNorth_AfterYourDefeat:
	playmusic MUSIC_RIVAL_AFTER
	opentext
	writetext CherrygroveRivalText_YouLost
	waitbutton
	closetext

CherrygroveRivalSceneNorth_FinishRival:
	playsound SFX_TACKLE
	applymovement PLAYER, CherrygroveCity_RivalPushesYouOutOfTheWay
	turnobject PLAYER, LEFT
	applymovement CHERRYGROVECITY_OAK, CherrygroveCity_RivalExitsStageLeft
	disappear CHERRYGROVECITY_OAK
	setscene SCENE_CHERRYGROVECITY_NOOP
	special HealParty
	playmapmusic
	end

CherrygroveTeacherScript:
	faceplayer
	opentext
	checkflag ENGINE_MAP_CARD
	iftrue CherrygroveTeacherScript_HaveMapCard
	writetext CherrygroveTeacherText_NoMapCard
	waitbutton
	closetext
	end

CherrygroveTeacherScript_HaveMapCard:
	writetext CherrygroveTeacherText_HaveMapCard
	waitbutton
	closetext
	end

CherrygroveYoungsterScript:
	faceplayer
	opentext
	checkflag ENGINE_POKEDEX
	iftrue CherrygroveYoungsterScript_HavePokedex
	writetext CherrygroveYoungsterText_NoPokedex
	waitbutton
	closetext
	end

CherrygroveYoungsterScript_HavePokedex:
	writetext CherrygroveYoungsterText_HavePokedex
	waitbutton
	closetext
	end

MysticWaterGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_MYSTIC_WATER_IN_CHERRYGROVE
	iftrue MysticWaterGuy_After
	writetext MysticWaterGuyTextBefore
	promptbutton
	verbosegiveitem KINGS_ROCK, 1
	iffalse MysticWaterGuy_Exit
	setevent EVENT_GOT_MYSTIC_WATER_IN_CHERRYGROVE

MysticWaterGuy_After:
	writetext MysticWaterGuyTextAfter
	waitbutton

MysticWaterGuy_Exit:
	closetext
	end

CherrygroveCitySign:
	jumptext CherrygroveCitySignText

GuideGentsHouseSign:
	jumptext GuideGentsHouseSignText

CherrygroveCityPokecenterSign:
	jumpstd PokecenterSignScript

CherrygroveCityMartSign:
	jumpstd MartSignScript

	step LEFT
	step LEFT
	step UP
	step LEFT
	turn_head UP
	step_end

GuideGentMovement2:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head UP
	step_end

GuideGentMovement3:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	turn_head UP
	step_end

GuideGentMovement4:
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	turn_head LEFT
	step_end

GuideGentMovement5:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head UP
	step_end

GuideGentMovement6:
	step UP
	step UP
	step_end

CherrygroveCity_RivalWalksToYou:
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step_end

CherrygroveCity_RivalPushesYouOutOfTheWay:
	big_step DOWN
	turn_head UP
	step_end

CherrygroveCity_UnusedMovementData: ; unreferenced
	step LEFT
	turn_head DOWN
	step_end

CherrygroveCity_RivalExitsStageLeft:
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step LEFT
	big_step UP
	big_step UP
	big_step LEFT
	big_step LEFT
	step_end

GuideGentIntroText:
	text "Watching the waves"
	line "crash on the beach"
	cont "is so calming."

	para "Do you ever just"
	line "sit and enjoy the"
	cont "view from the"
	cont "beach?"
	done

GuideGentTourText1:
	text "OK then!"
	line "Watch this!"
	done

GuideGentPokecenterText:
	text "You know what I'm"
	line "talking about then"
	cont "for sure."

	para "It's a great way"
	line "to relax and enjoy"
	cont "the day."
	done

CherrygroveCityGuideGentScript:
	faceplayer
	opentext
	writetext GuideGentIntroText
	yesorno
	iffalse CherrygroveCityDeclineTourScript
	writetext GuideGentPokecenterText
	waitbutton
	closetext
	end

GuideGentMartText:
	text "You're really"
	line "missing out."

	para "Stop and enjoy the"
	line "little things in"
	cont "life!"
	done

GuideGentRoute30Text:
	text "ROUTE 30 is out"
	line "this way."

	para "Trainers will be"
	line "battling their"

	para "prized #MON"
	line "there."
	done

GuideGentSeaText:
	text "This is the sea,"
	line "as you can see."

	para "Some #MON are"
	line "found only in"
	cont "water."
	done

GuideGentGiftText:
	text "Here…"

	para "It's my house!"
	line "Thanks for your"
	cont "company."

	para "Let me give you a"
	line "small gift."
	done

GotMapCardText:
	text "<PLAYER>'s #GEAR"
	line "now has a MAP!"
	done

GuideGentPokegearText:
	text "#GEAR becomes"
	line "more useful as you"
	cont "add CARDS."

	para "I wish you luck on"
	line "your journey!"
	done

GuideGentNoText:
	text "Oh… It's something"
	line "I enjoy doing…"

	para "Fine. Come see me"
	line "when you like."
	done

CherrygroveRivalText_Seen:
	text "<PLAYER>!"

	para "Glad I caught you!"

	para "Remember I said I"
	line "was going on a"
	cont "#MON journey?"

	para "Well, I just got"
	line "my first #MON"
	cont "from my DAD."

	para "We should try them"
	line "out! "

	para "Let's go! "
	done

RivalCherrygroveWinText:
	text "I guess I need"
	line "more training."
	done

CherrygroveRivalText_YouLost:
	text "That was a great"
	line "battle! "

	para "We'll have to have"
	line "a rematch some "
	cont "time! "
	done

RivalCherrygroveLossText:
	text "Hey! I actually "
	line "beat you! Wow! "
	done

CherrygroveRivalText_YouWon:
	text "That was a great"
	line "battle! "

	para "We'll have to have"
	line "a rematch some "
	cont "time! "
	done

CherrygroveTeacherText_NoMapCard:
	text "Have you been by "
	line "the GUIDE GENT's "
	cont "house?   "

	para "He'll put a MAP of"
	line "JOHTO on your"
	cont "#GEAR.   "
	done

CherrygroveTeacherText_HaveMapCard:
	text "When you're with"
	line "#MON, going"
	cont "anywhere is fun."
	done

CherrygroveYoungsterText_NoPokedex:
	text "MR.#MON's house"
	line "is still farther"
	cont "up ahead."
	done

CherrygroveYoungsterText_HavePokedex:
	text "In a small town"
	line "like this, every-"
	cont "body knows every-"
	cont "body."

	para "That's how I got"
	line "my first #MON,"
	cont "actually. "
	done

MysticWaterGuyTextBefore:
	text "A wild #MON I"
	line "fought had this"
	cont "item."

	para "I think it's a"
	line "KING'S ROCK."

	para "If you want it,"
	line "it's yours."
	done

MysticWaterGuyTextAfter:
	text "Back to fishing"
	line "for me, then."
	done

CherrygroveCitySignText:
	text "CHERRYGROVE CITY"

	para "The City of Cute,"
	line "Fragrant Flowers"
	done

GuideGentsHouseSignText:
	text "GUIDE GENT'S HOUSE"
	done

CherrygroveCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23,  3, CHERRYGROVE_MART, 2
	warp_event 29,  3, CHERRYGROVE_POKECENTER_1F, 1
	warp_event 31, 12, CHERRYGROVE_GYM_SPEECH_HOUSE, 1
	warp_event 25, 10, GUIDE_GENTS_HOUSE, 1
	warp_event 17, 9, CHERRYGROVE_EVOLUTION_SPEECH_HOUSE, 1

	def_coord_events
	coord_event 34, 6, SCENE_CHERRYGROVECITY_NOOP, CherrygroveCityOakGivesPokedexScript
	coord_event 34, 7, SCENE_CHERRYGROVECITY_NOOP, CherrygroveCityGivePokedexScript

	def_bg_events
	bg_event 28, 6, BGEVENT_READ, CherrygroveCitySign
	bg_event 23,  9, BGEVENT_READ, GuideGentsHouseSign
	bg_event 24,  3, BGEVENT_READ, CherrygroveCityMartSign
	bg_event 30,  3, BGEVENT_READ, CherrygroveCityPokecenterSign

	def_object_events
	object_event 10, 9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CherrygroveCityGuideGentScript, -1
	object_event 29, 6, SPRITE_OAK, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event 26, 12, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CherrygroveTeacherScript, -1
	object_event 23,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CherrygroveYoungsterScript, -1
	object_event  7, 12, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, MysticWaterGuy, -1

CherrygroveCityOakGivesPokedexScript:
	appear CHERRYGROVECITY_OAK
	playmusic MUSIC_PROF_OAK
	applymovement CHERRYGROVECITY_OAK, CherrygroveCityOakApproachesUpperPathMovement
	opentext
	writetext CherrygroveCityOakIntroductionText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	setflag ENGINE_POKEDEX
	writetext CherrygroveCityOakExplainsPokedexText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_OAK, CherrygroveCityOakLeavesUpperPathMovement
	disappear CHERRYGROVECITY_OAK
	setscene SCENE_CHERRYGROVECITY_MEET_RIVAL
	playmusic MUSIC_CHERRYGROVE_CITY
	end

	playmapmusic
	end

CherrygroveCityOakApproachesUpperPathMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

CherrygroveCityOakIntroductionText:
	text "OAK: Hello! You"
	line "must be <PLAYER>!"

	para "I'm just on my way"
	line "to visit PROF. ELM"

	para "before I go back"
	line "to KANTO."

	para "Mind if I take a"
	line "look at your"
	cont "#DEX?"

	para "What!?"

	para "PROF. ELM didn't"
	line "give you one?"

	para "We'll have to fix"
	line "that, then!"

	para "<PLAYER> received"
	line "#DEX!"
	done

CherrygroveCityOakExplainsPokedexText:
	text "OAK: PROF. ELM"
	line "must be busy with"
	cont "the holidays to"
	cont "forget something"
	cont "like that."

	para "Anyway, I must be"
	line "going."

	para "See you later,"
	line "<PLAYER>!"
	done

CherrygroveCityGivePokedexScript:
	appear CHERRYGROVECITY_OAK
	playmusic MUSIC_PROF_OAK
	applymovement CHERRYGROVECITY_OAK, CherrygroveCityOakApproachesLowerPathMovement
	opentext
	writetext CherrygroveCityOakIntroductionText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	setflag ENGINE_POKEDEX
	writetext CherrygroveCityOakExplainsPokedexText
	waitbutton
	closetext
	applymovement CHERRYGROVECITY_OAK, CherrygroveCityOakLeavesLowerPathMovement
	disappear CHERRYGROVECITY_OAK
	setscene SCENE_CHERRYGROVECITY_MEET_RIVAL
	playmusic MUSIC_CHERRYGROVE_CITY
	end

	playmapmusic
	end

CherrygroveCityOakApproachesLowerPathMovement:
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

CherrygroveCityOakLeavesUpperPathMovement:
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

CherrygroveCityOakLeavesLowerPathMovement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end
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
	playsound SFX_WARP_TO
	disappear 9
	end
	end
