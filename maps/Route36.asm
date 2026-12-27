	object_const_def
	const ROUTE36_YOUNGSTER1
	const ROUTE36_YOUNGSTER2
	const ROUTE36_ROCK
	const ROUTE36_LASS1
	const ROUTE36_FISHER
	const ROUTE36_FRUIT_TREE
	const ROUTE36_ARTHUR

Route36_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, Route36ArthurCallback

Route36ArthurCallback:
	readvar VAR_WEEKDAY
	ifequal THURSDAY, Route36ShowArthurScript
	disappear ROUTE36_ARTHUR
	endcallback

Route36ShowArthurScript:
	appear ROUTE36_ARTHUR
	endcallback

Route36SmashRockScript:
	jumpstd SmashRockScript

Route36UseSquirtbottleScript:
	opentext
	writetext UseSquirtbottleText
	yesorno
	iffalse DidntUseSquirtbottleScript
	closetext

WateredWeirdTreeScript:
	opentext
	writetext UsedSquirtbottleText
	waitbutton
	closetext
	waitsfx
	playsound SFX_SANDSTORM
	applymovement ROUTE36_ROCK, SudowoodoShakeMovement
	opentext
	writetext SudowoodoAttackedText
	waitbutton
	closetext
	loadwildmon SUDOWOODO, 20
	startbattle
	setevent EVENT_FOUGHT_SUDOWOODO
	ifequal DRAW, DidntCatchSudowoodo
	disappear ROUTE36_ROCK
	variablesprite SPRITE_WEIRD_TREE, SPRITE_TWIN
	reloadmapafterbattle
	end

DidntUseSquirtbottleScript:
	closetext
	end

DidntCatchSudowoodo:
	reloadmapafterbattle
	applymovement ROUTE36_ROCK, WeirdTreeMovement_Flee
	disappear ROUTE36_ROCK
	variablesprite SPRITE_WEIRD_TREE, SPRITE_TWIN
	special LoadUsedSpritesGFX
	end
	faceplayer
	opentext
	checkevent EVENT_GOT_TM08_ROCK_SMASH
	iftrue Route36RockSmashGuyScript_AlreadyGotRockSmash
	checkevent EVENT_FOUGHT_SUDOWOODO
	iftrue Route36RockSmashGuyScript_ClearedSudowoodo
	writetext RockSmashGuyText1
	waitbutton
	closetext
	end

Route36RockSmashGuyScript_ClearedSudowoodo:
	writetext RockSmashGuyText2
	promptbutton
	verbosegiveitem TM_FLAME_BALL
	iffalse Route36RockSmashGuyScript_NoRoomForTM
	setevent EVENT_GOT_TM08_ROCK_SMASH

Route36RockSmashGuyScript_AlreadyGotRockSmash:
	writetext RockSmashGuyText3
	waitbutton

Route36RockSmashGuyScript_NoRoomForTM:
	closetext
	end

Route36LassScript:
	faceplayer
	opentext
	checkevent EVENT_EXPLODING_TRAP_22
	iftrue Route36LassScript_ClearedSudowoodo
	writetext Route36LassText
	waitbutton
	closetext
	end

Route36LassScript_ClearedSudowoodo:
	writetext Route36LassText_ClearedSudowoodo
	waitbutton
	closetext
	end

TrainerSchoolboyAlan1:
	trainer SCHOOLBOY, ALAN1, EVENT_BEAT_SCHOOLBOY_ALAN, SchoolboyAlan1SeenText, SchoolboyAlan1BeatenText, 0, TrainerSchoolboyAlan1Script

TrainerSchoolboyAlan1Script:
	endifjustbattled
	opentext
	checkevent EVENT_ALAN_READY_FOR_REMATCH
	iftrue TrainerSchoolboyAlan1_ChooseRematch
	checkcellnum PHONE_SCHOOLBOY_ALAN
	iftrue TrainerSchoolboyAlan1_NumberAccepted
	checkevent EVENT_ALAN_ASKED_FOR_PHONE_NUMBER
	iftrue TrainerSchoolboyAlan1_AskAgainForPhoneNumber
	writetext SchoolboyAlanBooksText
	promptbutton
	setevent EVENT_ALAN_ASKED_FOR_PHONE_NUMBER
	scall TrainerSchoolboyAlan1_AskNumber1
	sjump TrainerSchoolboyAlan1_ContinueAskForPhoneNumber

TrainerSchoolboyAlan1_AskAgainForPhoneNumber:
	scall TrainerSchoolboyAlan1_AskNumber2

TrainerSchoolboyAlan1_ContinueAskForPhoneNumber:
	askforphonenumber PHONE_SCHOOLBOY_ALAN
	ifequal PHONE_CONTACTS_FULL, TrainerSchoolboyAlan1_PhoneFull
	ifequal PHONE_CONTACT_REFUSED, TrainerSchoolboyAlan1_NumberDeclined
	gettrainername STRING_BUFFER_3, SCHOOLBOY, ALAN1
	scall TrainerSchoolboyAlan1_RegisteredNumber
	sjump TrainerSchoolboyAlan1_NumberAccepted

TrainerSchoolboyAlan1_ChooseRematch:
	scall TrainerSchoolboyAlan1_Rematch
	winlosstext SchoolboyAlan1BeatenText, 0
	checkflag ENGINE_FLYPOINT_BLACKTHORN
	iftrue TrainerSchoolboyAlan1_LoadFight2
	checkflag ENGINE_FLYPOINT_OLIVINE
	iftrue TrainerSchoolboyAlan1_LoadFight1
	loadtrainer SCHOOLBOY, ALAN1
	startbattle
	reloadmapafterbattle
	clearevent EVENT_ALAN_READY_FOR_REMATCH
	end

TrainerSchoolboyAlan1_LoadFight1:
	loadtrainer SCHOOLBOY, ALAN2
	startbattle
	reloadmapafterbattle
	clearevent EVENT_ALAN_READY_FOR_REMATCH
	end

TrainerSchoolboyAlan1_LoadFight2:
	loadtrainer SCHOOLBOY, ALAN3
	startbattle
	reloadmapafterbattle
	clearevent EVENT_ALAN_READY_FOR_REMATCH
	end

TrainerSchoolboyAlan1_AskNumber1:
	jumpstd AskNumber1MScript

	end

TrainerSchoolboyAlan1_AskNumber2:
	jumpstd AskNumber2MScript

	end

TrainerSchoolboyAlan1_RegisteredNumber:
	jumpstd RegisteredNumberMScript

	end

TrainerSchoolboyAlan1_NumberAccepted:
	jumpstd NumberAcceptedMScript

	end

TrainerSchoolboyAlan1_NumberDeclined:
	jumpstd NumberDeclinedMScript

	end

TrainerSchoolboyAlan1_PhoneFull:
	jumpstd PhoneFullMScript

	end

TrainerSchoolboyAlan1_Rematch:
	jumpstd RematchMScript

	end

TrainerPsychicTMark:
	trainer PSYCHIC_T, MARK, EVENT_BEAT_PSYCHIC_MARK, PsychicMarkSeenText, PsychicMarkBeatenText, 0, TrainerPsychicTMarkScript

TrainerPsychicTMarkScript:
	endifjustbattled
	opentext
	writetext PsychicMarkAfterBattleText
	waitbutton
	closetext
	end

ArthurScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_HARD_STONE_FROM_ARTHUR
	iftrue ArthurScript_AlreadyGotStone
	readvar VAR_WEEKDAY
	ifnotequal THURSDAY, ArthurNotThursdayScript
	checkevent EVENT_MET_ARTHUR_OF_THURSDAY
	iftrue ArthurScript_MetArthur
	writetext MeetArthurText
	promptbutton
	setevent EVENT_MET_ARTHUR_OF_THURSDAY

ArthurScript_MetArthur:
	writetext ArthurGivesGiftText
	promptbutton
	verbosegiveitem HARD_STONE, 1
	iffalse ArthurScript_BagFull
	setevent EVENT_GOT_HARD_STONE_FROM_ARTHUR
	writetext ArthurGaveGiftText
	waitbutton
	closetext
	end

ArthurScript_AlreadyGotStone:
	writetext ArthurThursdayText
	waitbutton

ArthurScript_BagFull:
	closetext
	end

ArthurNotThursdayScript:
	writetext ArthurNotThursdayText
	waitbutton
	closetext
	end

Route36Sign:
	jumptext Route36SignText

	jumptext RuinsOfAlphNorthSignText

Route36TrainerTips1:
	jumptext Route36TrainerTips1Text

Route36TrainerTips2:
	jumptext Route36TrainerTips2Text

Route36FruitTree:
	fruittree 13

SudowoodoShakeMovement:
	tree_shake
	step_end

WeirdTreeMovement_Flee:
	fast_jump_step UP
	fast_jump_step UP
	step_end

UseSquirtbottleText:
	text "You're strong but"
	line "not strong enough."
	done

UsedSquirtbottleText:
	text "Very impressive, "
	line "kid!  "
	done

SudowoodoAttackedText:
	text "Before I give you"
	line "the TM, prove to"

	para "me you will use it"
	line "well."

	para "Let's go. "
	done

RockSmashGuyText1:
	text "You wanna learn"
	line "how to melt these"
	cont "blocks of ice? "

	para "Come back and see"
	line "me after you beat"
	cont "WHITNEY. "
	done

RockSmashGuyText2:
	text "You're definitely"
	line "strong enough to"
	cont "move on. "

	para "Here, you can have"
	line "this TM. "
	done

Text_ReceivedTM08: ; unreferenced
	text "<PLAYER> received"
	line "TM08."
	done

RockSmashGuyText3:
	text "That happens to be"
	line "FLAME BALL. "

	para "It lets a #MON"
	line "melt blocks of ice"
	cont "you find here and"
	cont "there. "

	para "You can find cool "
	line "stuff and #MON "
	cont "that way!  "
	done

Route36LassText:
	text "I want to go up to"
	line "the #MART in "

	para "ECRUTEAK CITY to"
	line "buy some INCENSE,"

	para "but this stupid"
	line "block of ice has"
	cont "the road blocked!"
	done

Route36LassText_ClearedSudowoodo:
	text "Hey, the ice block"
	line "is gone now! "

	para "Now I can go get"
	line "some INCENSE to"
	cont "lure #MON. "
	done

PsychicMarkSeenText:
	text "I'm going to read"
	line "your thoughts!"
	done

PsychicMarkBeatenText:
	text "I misread you!"
	done

PsychicMarkAfterBattleText:
	text "I'd be strong if"
	line "only I could tell"

	para "what my opponent"
	line "was thinking."
	done

SchoolboyAlan1SeenText:
	text "Thanks to my stud-"
	line "ies, I'm ready for"
	cont "any #MON!"
	done

SchoolboyAlan1BeatenText:
	text "Oops! Computation"
	line "error?"
	done

SchoolboyAlanBooksText:
	text "Darn. I study five"
	line "hours a day too."

	para "There's a lot you"
	line "can't learn just"
	cont "by reading books."
	done

MeetArthurText:
	text "ARTHUR: Who are"
	line "you?"

	para "I'm ARTHUR of"
	line "Thursday."
	done

ArthurGivesGiftText:
	text "Here. You can have"
	line "this."
	done

ArthurGaveGiftText:
	text "ARTHUR: A #MON"
	line "that uses rock-"

	para "type moves should"
	line "hold on to that."

	para "It pumps up rock-"
	line "type attacks."
	done

ArthurThursdayText:
	text "ARTHUR: I'm ARTHUR"
	line "of Thursday."

	para "I never could get"
	line "the hang of"
	cont "THURSDAYS."
	done

ArthurNotThursdayText:
	text "ARTHUR: Today's"
	line "not Thursday. How"
	cont "disappointing."
	done

Route36SignText:
	text "ROUTE 36"
	done

RuinsOfAlphNorthSignText:
	text "RUINS OF ALPH"
	line "NORTH ENTRANCE"
	done

Route36TrainerTips1Text:
	text "TRAINER TIPS"

	para "#MON stats"
	line "vary--even within"
	cont "the same species."

	para "Their stats may be"
	line "similar at first."

	para "However, differ-"
	line "ences will become"

	para "pronounced as the"
	line "#MON grow."
	done

Route36TrainerTips2Text:
	text "TRAINER TIPS"

	para "Use DIG to return"
	line "to the entrance of"
	cont "any place."

	para "It is convenient"
	line "for exploring"

	para "caves and other"
	line "landmarks."
	done

Route36_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 14, 8, ROUTE_36_NATIONAL_PARK_GATE, 3
	warp_event 14, 9, ROUTE_36_NATIONAL_PARK_GATE, 4
	warp_event 47, 13, ROUTE_36_RUINS_OF_ALPH_GATE, 1
	warp_event 48, 13, ROUTE_36_RUINS_OF_ALPH_GATE, 2

	def_coord_events

	def_bg_events
	bg_event 29,  1, BGEVENT_READ, Route36TrainerTips2
	bg_event 50, 6, BGEVENT_READ, Route36IncenseBurnerScript
	bg_event 55,  7, BGEVENT_READ, Route36Sign
	bg_event 17, 7, BGEVENT_READ, Route36TrainerTips1

	def_object_events
	object_event 20, 12, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerPsychicTMark, -1
	object_event 31, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 5, TrainerSchoolboyAlan1, -1
	object_event 35, 9, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route36SmashRockScript, EVENT_EXPLODING_TRAP_22
	object_event 42, 8, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route36LassScript, -1
	object_event 34, 12, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route36SudowoodoBattleScript, -1
	object_event 20, 5, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route36FruitTree, -1
	object_event 45, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ArthurScript, EVENT_ROUTE_36_ARTHUR_OF_THURSDAY

Route36SudowoodoBattleScript:
	faceplayer
	opentext
	checkflag ENGINE_PLAINBADGE
	iffalse Route36RockSmashGuyScript
	checkevent EVENT_FOUGHT_SUDOWOODO
	iftrue Route36RockSmashAfterGiftScript
	writetext SudowoodoAttackedText
	waitbutton
	winlosstext UsedSquirtbottleText, 0
	loadtrainer HIKER, DANIEL
	startbattle
	reloadmapafterbattle
	opentext
	writetext RockSmashGuyText2
	promptbutton
	verbosegiveitem TM_FLAME_BALL
	writetext RockSmashGuyText3
	setevent EVENT_FOUGHT_SUDOWOODO
	closetext
	end

Route36RockSmashGuyScript:
	writetext RockSmashGuyText1
	waitbutton
	closetext
	end

Route36RockSmashAfterGiftScript:
	writetext RockSmashGuyText3
	waitbutton
	closetext
	end

Route36IncenseBurnerScript:
	opentext
	writetext Route36IncenseBurnerText
	waitbutton
	checkitem INCENSE
	iffalse Route36CancelIncenseScript
	writetext Route36BurnIncensePromptText
	yesorno
	iffalse Route36CancelIncenseScript
	writetext Route36BurnedIncenseText
	waitbutton
	takeitem INCENSE, 1
	random 3
	ifequal 2, Route36NoEncounterScript
	random 4
	ifequal 1, Route36IncensePikachuScript
	ifequal 2, Route36IncenseDittoScript
	ifequal 3, Route36IncenseEeveeScript
	pause 10
	showemote EMOTE_SHOCK, 1, 15
	cry JIGGLYPUFF
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon JIGGLYPUFF, 16
	startbattle
	reloadmapafterbattle
	end

Route36CancelIncenseScript:
	closetext
	end

Route36NoEncounterScript:
	opentext
	writetext Route36NothingHappenedText
	waitbutton
	closetext
	end

Route36IncensePikachuScript:
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 15
	cry PIKACHU
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon PIKACHU, 16
	startbattle
	reloadmapafterbattle
	end

Route36IncenseDittoScript:
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 15
	cry DITTO
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon DITTO, 17
	startbattle
	reloadmapafterbattle
	end

Route36IncenseEeveeScript:
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 15
	cry EEVEE
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon EEVEE, 18
	startbattle
	reloadmapafterbattle
	end

Route36IncenseBurnerText:
	text "Its an INCENSE"
	line "BURNER!"
	done

Route36BurnIncensePromptText:
	text "Would you like to"
	line "burn some INCENSE?"
	done

Route36BurnedIncenseText:
	text "<PLAYER> burned"
	line "some INCENSE!"
	done

Route36NothingHappenedText:
	text "But nothing"
	line "happened."
	done
