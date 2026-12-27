	object_const_def
	const ROUTE30_YOUNGSTER1
	const ROUTE30_YOUNGSTER2
	const ROUTE30_YOUNGSTER3
	const ROUTE30_COOLTRAINER_F
	const ROUTE30_YOUNGSTER4
	const ROUTE30_POKE_BALL
	const ROUTE30_COOLTRAINER_F2
	const ROUTE30_FRUIT_TREE1
	const ROUTE30_FRUIT_TREE2
	const ROUTE30_BUG_CATCHER

Route30_MapScripts:
	def_scene_scripts

	def_callbacks

Route30TackleLessonScript:
	opentext
	writetext Text_UseTackle
	pause 30
	faceplayer
	opentext
	writetext Text_ThisIsABigBattle
	waitbutton
	closetext
	turnobject ROUTE30_YOUNGSTER1, UP
	end

	opentext
	faceplayer
	writetext Text_ThisIsABigBattle
	waitbutton
	turnobject ROUTE30_YOUNGSTER1, UP
	closetext
	playsound SFX_TACKLE
	applymovement ROUTE30_POKE_BALL, Route30_MikeysRattataAttacksMovement
	special RestartMapMusic
	end

TrainerYoungsterJoey1:
	trainer YOUNGSTER, JOEY1, EVENT_BEAT_YOUNGSTER_JOEY, YoungsterJoey1SeenText, YoungsterJoey1BeatenText, 0, TrainerYoungsterJoey1Script

TrainerYoungsterJoey1Script:
	endifjustbattled
	opentext
	checkevent EVENT_JOEY_READY_FOR_REMATCH
	iftrue Route30JoeyRematchScript
	checkcellnum PHONE_YOUNGSTER_JOEY
	iftrue Route30NumberAcceptedMScript
	checkevent EVENT_JOEY_ASKED_FOR_PHONE_NUMBER
	iftrue Route30JoeyAskAgainScript
	writetext YoungsterJoey1AfterText
	promptbutton
	setevent EVENT_JOEY_ASKED_FOR_PHONE_NUMBER
	scall Route30AskNumber1MScript
	sjump Route30JoeyRequestNumberScript

Route30JoeyAskAgainScript:
	scall Route30AskNumber2MScript

Route30JoeyRequestNumberScript:
	askforphonenumber PHONE_YOUNGSTER_JOEY
	ifequal PHONE_CONTACTS_FULL, Route30PhoneFullMScript
	ifequal PHONE_CONTACT_REFUSED, Route30NumberDeclinedMScript
	gettrainername STRING_BUFFER_3, YOUNGSTER, JOEY1
	scall Route30RegisteredNumberMScript
	sjump Route30NumberAcceptedMScript

Route30JoeyRematchScript:
	scall Route30RematchMScript
	winlosstext YoungsterJoey1BeatenText, 0
	checkflag ENGINE_FLYPOINT_OLIVINE
	iftrue Route30JoeySecondRematchScript
	checkflag ENGINE_FLYPOINT_GOLDENROD
	iftrue Route30JoeyFirstRematchScript
	loadtrainer YOUNGSTER, JOEY1
	startbattle
	reloadmapafterbattle
	clearevent EVENT_JOEY_READY_FOR_REMATCH
	end

Route30JoeyFirstRematchScript:
	loadtrainer YOUNGSTER, JOEY2
	startbattle
	reloadmapafterbattle
	clearevent EVENT_JOEY_READY_FOR_REMATCH
	end

Route30JoeySecondRematchScript:
	loadtrainer YOUNGSTER, JOEY3
	startbattle
	reloadmapafterbattle
	clearevent EVENT_JOEY_READY_FOR_REMATCH
	end

Route30AskNumber1MScript:
	jumpstd AskNumber1MScript

	end

Route30AskNumber2MScript:
	jumpstd AskNumber2MScript

	end

Route30RegisteredNumberMScript:
	jumpstd RegisteredNumberMScript

	end

Route30NumberAcceptedMScript:
	jumpstd NumberAcceptedMScript

	end

Route30NumberDeclinedMScript:
	jumpstd NumberDeclinedMScript

	end

Route30PhoneFullMScript:
	jumpstd PhoneFullMScript

	end

Route30RematchMScript:
	jumpstd RematchMScript

	end

TrainerYoungsterMikey:
	trainer YOUNGSTER, MIKEY, EVENT_BEAT_YOUNGSTER_MIKEY, YoungsterMikeySeenText, YoungsterMikeyBeatenText, 0, TrainerYoungsterMikeyScript

TrainerYoungsterMikeyScript:
	endifjustbattled
	opentext
	writetext YoungsterMikeyAfterText
	waitbutton
	closetext
	end

TrainerLassConnie1:
	trainer LASS, CONNIE1, EVENT_BEAT_BUG_CATCHER_DON, TrainerLassConnie1Text, BugCatcherDonBeatenText, 0, TrainerLassConnie1Script

TrainerLassConnie1Script:
	endifjustbattled
	opentext
	writetext BugCatcherDonAfterText
	waitbutton
	closetext
	end

Route30YoungsterScript:
	faceplayer
	opentext
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue Route30YoungsterScript_CompletedEggQuest
	writetext Route30YoungsterText_DirectionsToMrPokemonsHouse
	waitbutton
	closetext
	end

Route30YoungsterScript_CompletedEggQuest:
	writetext Route30YoungsterText_EveryoneIsBattling
	waitbutton
	closetext
	end

Route30CooltrainerFScript:
	jumptextfaceplayer Route30CooltrainerFText

Route30Sign:
	jumptext Route30SignText

MrPokemonsHouseDirectionsSign:
	jumptext MrPokemonsHouseDirectionsSignText

MrPokemonsHouseSign:
	jumptext MrPokemonsHouseSignText

Route30TrainerTips:
	jumptext Route30TrainerTipsText

Route30FruitTree1:
	fruittree 2

Route30FruitTree2:
	fruittree 5

Route30HiddenPotion:
	hiddenitem POTION, EVENT_ROUTE_30_HIDDEN_POTION
	fix_facing
	big_step UP
	big_step DOWN
	step_end

Route30_MikeysRattataAttacksMovement:
	fix_facing
	big_step DOWN
	big_step UP
	step_end

Text_UseTackle:
	text "How you doin'"
	line "girl? "
	done

Text_ThisIsABigBattle:
	text "Dang, chill! "

	para "I'm tryin'a get"
	line "after it here!"
	done

YoungsterJoey1SeenText:
	text "You have to check"
	line "out my RATTATA."

	para "He's so awesome,"
	line "he's in the top"

	para "percentage of"
	line "RATTATA."
	done

YoungsterJoey1BeatenText:
	text "No! How could my"
	line "RATTATA lose? "
	done

YoungsterJoey1AfterText:
	text "I guess my RATTATA"
	line "and I have a lot"
	cont "of training left"
	cont "for us to do."
	done

YoungsterMikeySeenText:
	text "You're a #MON"
	line "trainer, right?"

	para "Then you have to"
	line "battle!"
	done

YoungsterMikeyBeatenText:
	text "Darn, I thought I"
	line "could win!"
	done

YoungsterMikeyAfterText:
	text "I need to travel"
	line "more with my"
	cont "#MON."

	para "I'll never get"
	line "strong if I stay"
	cont "on ROUTE 30 like"
	cont "this."
	done

BugCatcherDonSeenText:
	text "I'm still new to "
	line "this. "

	para "Oh well, let's go!"
	done

BugCatcherDonBeatenText:
	text "Man, you're a"
	line "tough one!"
	done

BugCatcherDonAfterText:
	text "I ran out of #"
	line "BALLS while I was"
	cont "catching #MON."

	para "I should've bought"
	line "some more…"
	done

Route30YoungsterText_DirectionsToMrPokemonsHouse:
	text "I wish I could get"
	line "a RALTS around"
	cont "here. "
	done

Route30YoungsterText_EveryoneIsBattling:
	text "Everyone's having"
	line "fun battling!"
	cont "You should too!"
	done

Route30CooltrainerFText:
	text "See that house? "

	para "The guy who lives"
	line "there just gave me"
	cont "a CLEANSE TAG. "
	done

Route30SignText:
	text "ROUTE 30"

	para "VIOLET CITY -"
	line "CHERRYGROVE CITY"
	done

MrPokemonsHouseDirectionsSignText:
	text "MR.#MON'S HOUSE"
	line "Straight Ahead!"
	done

MrPokemonsHouseSignText:
	text "MR.#MON'S HOUSE"
	done

Route30TrainerTipsText:
	text "TRAINER TIPS"

	para "No stealing other"
	line "people's #MON!"

	para "# BALLS are to"
	line "be thrown only at"
	cont "wild #MON!"
	done

Route30_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 7, 38, ROUTE_30_BERRY_HOUSE, 1
	warp_event 15, 4, MR_POKEMONS_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event  9, 43, BGEVENT_READ, Route30Sign
	bg_event 13, 29, BGEVENT_READ, MrPokemonsHouseDirectionsSign
	bg_event 13, 5, BGEVENT_READ, MrPokemonsHouseSign
	bg_event  3, 21, BGEVENT_READ, Route30TrainerTips
	bg_event 19, 36, BGEVENT_ITEM, Route30HiddenPotion

	def_object_events
	object_event 5, 25, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route30TackleLessonScript, EVENT_ROUTE_30_BATTLE
	object_event 6, 29, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerYoungsterJoey1, EVENT_ROUTE_30_YOUNGSTER_JOEY
	object_event 2, 10, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerYoungsterMikey, -1
	object_event 5, 20, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerLassConnie1, -1
	object_event 14, 34, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route30YoungsterScript, -1
	object_event 19, 48, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event 5, 24, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_ROUTE_30_BATTLE
	object_event 5, 38, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route30FruitTree1, -1
	object_event 11, 4, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route30FruitTree2, -1
	object_event 10, 41, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route30CooltrainerFScript, -1
