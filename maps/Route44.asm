	object_const_def
	const ROUTE44_FISHER1
	const ROUTE44_FISHER2
	const ROUTE44_YOUNGSTER1
	const ROUTE44_YOUNGSTER
	const ROUTE44_RIVAL
	const ROUTE44_COOLTRAINER_M
	const ROUTE44_COOLTRAINER_F
	const ROUTE44_FRUIT_TREE
	const ROUTE44_POKE_BALL1
	const ROUTE44_POKE_BALL2

Route44_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerRival2Chikorita:
	trainer RIVAL1, RIVAL1_2_CHIKORITA, EVENT_BEAT_BIRD_KEEPER_VANCE, BirdKeeperVance1SeenText, BirdKeeperVance1BeatenText, 0, TrainerRival2ChikoritaScript

TrainerRival2ChikoritaScript:
	opentext
	writetext Route44IntenseBattleText
	waitbutton
	closetext
	applymovement ROUTE44_RIVAL, Route44RivalLeavesMovement
	disappear ROUTE44_RIVAL
	end

	disappear ROUTE44_RIVAL
	dontrestartmapmusic
	reloadmap
	end

Route44IntenseBattleText:
	text "That was intense!"

	para "Looks like you won"
	line "this time."

	para "Next time things"
	line "will be different,"
	cont "though."

	para "See ya, <PLAYER>!"
	done

Route44RivalLeavesMovement:
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step_end

Route44AskNumber1M:
	jumpstd AskNumber1MScript
	end

Route44AskNumber2M:
	jumpstd AskNumber2MScript
	end

Route44RegisteredNumberM:
	jumpstd RegisteredNumberMScript
	end

Route44NumberAcceptedM:
	jumpstd NumberAcceptedMScript
	end

Route44NumberDeclinedM:
	jumpstd NumberDeclinedMScript
	end

Route44PhoneFullM:
	jumpstd PhoneFullMScript
	end

Route44RematchM:
	jumpstd RematchMScript
	end

TrainerPsychicTPhil:
	trainer PSYCHIC_T, PHIL, EVENT_BEAT_PSYCHIC_PHIL, PsychicPhilSeenText, PsychicPhilBeatenText, 0, TrainerPsychicTPhilScript

TrainerPsychicTPhilScript:
	endifjustbattled
	opentext
	writetext PsychicPhilAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherWilton1:
	trainer FISHER, WILTON1, EVENT_BEAT_FISHER_WILTON, FisherWilton1SeenText, FisherWilton1BeatenText, 0, TrainerFisherWilton1Script

TrainerFisherWilton1Script:
	endifjustbattled
	jumptextfaceplayer FisherWiltonHugePoliwagText

	checkevent EVENT_WILTON_READY_FOR_REMATCH
	iftrue TrainerFisherWilton1_WantsBattle
	checkcellnum PHONE_FISHER_WILTON
	iftrue Route44NumberAcceptedM
	checkevent EVENT_WILTON_ASKED_FOR_PHONE_NUMBER
	iftrue TrainerFisherWilton1_AskedAlready
	writetext FisherWiltonHugePoliwagText
	promptbutton
	setevent EVENT_WILTON_ASKED_FOR_PHONE_NUMBER
	scall Route44AskNumber1M
	sjump TrainerFisherWilton1_AskForNumber

TrainerFisherWilton1_AskedAlready:
	scall Route44AskNumber2M

TrainerFisherWilton1_AskForNumber:
	askforphonenumber PHONE_FISHER_WILTON
	ifequal PHONE_CONTACTS_FULL, Route44PhoneFullM
	ifequal PHONE_CONTACT_REFUSED, Route44NumberDeclinedM
	gettrainername STRING_BUFFER_3, FISHER, WILTON1
	scall Route44RegisteredNumberM
	sjump Route44NumberAcceptedM

TrainerFisherWilton1_WantsBattle:
	scall Route44RematchM
	winlosstext FisherWilton1BeatenText, 0
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue TrainerFisherWilton1_LoadFight2
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue TrainerFisherWilton1_LoadFight1
	loadtrainer FISHER, WILTON1
	startbattle
	reloadmapafterbattle
	clearevent EVENT_WILTON_READY_FOR_REMATCH
	end

TrainerFisherWilton1_LoadFight1:
	loadtrainer FISHER, WILTON2
	startbattle
	reloadmapafterbattle
	clearevent EVENT_WILTON_READY_FOR_REMATCH
	end

TrainerFisherWilton1_LoadFight2:
	loadtrainer FISHER, WILTON3
	startbattle
	reloadmapafterbattle
	clearevent EVENT_WILTON_READY_FOR_REMATCH
	end

TrainerFisherEdgar:
	trainer FISHER, EDGAR, EVENT_BEAT_FISHER_EDGAR, FisherEdgarSeenText, FisherEdgarBeatenText, 0, TrainerFisherEdgarScript

TrainerFisherEdgarScript:
	endifjustbattled
	opentext
	writetext FisherEdgarAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainerfCybil:
	trainer COOLTRAINERF, CYBIL, EVENT_BEAT_COOLTRAINERF_CYBIL, CooltrainerfCybilSeenText, CooltrainerfCybilBeatenText, 0, TrainerCooltrainerfCybilScript

TrainerCooltrainerfCybilScript:
	endifjustbattled
	opentext
	writetext CooltrainerfCybilAfterBattleText
	waitbutton
	closetext
	end

	trainer POKEMANIAC, ZACH, EVENT_BEAT_POKEMANIAC_ZACH, PokemaniacZachSeenText, PokemaniacZachBeatenText, 0, TrainerPokemaniacZach_Script

TrainerPokemaniacZach_Script:
	endifjustbattled
	opentext
	writetext PokemaniacZachAfterBattleText
	waitbutton
	closetext
	end

TrainerCooltrainermAllen:
	trainer COOLTRAINERM, ALLEN, EVENT_BEAT_COOLTRAINERM_ALLEN, CooltrainermAllenSeenText, CooltrainermAllenBeatenText, 0, TrainerCooltrainermAllenScript

TrainerCooltrainermAllenScript:
	endifjustbattled
	opentext
	writetext CooltrainermAllenAfterBattleText
	waitbutton
	closetext
	end

Route44Sign1:
	jumptext Route44Sign1Text

Route44Sign2:
	jumptext Route44Sign2Text

Route44FruitTree:
	fruittree 16

Route44MaxRevive:
	itemball MAX_REVIVE

Route44UltraBall:
	itemball ULTRA_BALL
	hiddenitem ELIXER, EVENT_ROUTE_44_HIDDEN_ELIXER

FisherWilton1SeenText:
	text "Aack! You made me"
	line "lose a POLIWAG!"

	para "What are you going"
	line "to do about it?"
	done

FisherWilton1BeatenText:
	text "Just forget about"
	line "it."
	done

FisherWiltonHugePoliwagText:
	text "That POLIWAG that"
	line "got away…"
	cont "It was huge."

	para "I swear it must've"
	line "been 16 feet long!"
	done

FisherEdgarSeenText:
	text "I fish until I"
	line "can't anymore."

	para "I also battle"
	line "until I drop."

	para "That's my"
	line "relationship"
	cont "with my #MON."
	done

FisherEdgarBeatenText:
	text "Hmmmm… "
	line "This isn't right."
	done

FisherEdgarAfterBattleText:
	text "That's 100 wins"
	line "to 101 losses."

	para "I won't battle"
	line "again for a while."
	done

BirdKeeperVance1SeenText:
	text "<PLAYER>! Long time"
	line "no see!"

	para "So, shall we"
	line "battle? "
	done

BirdKeeperVance1BeatenText:
	text "Wow! You're doing"
	line "good!"
	done

BirdKeeperVanceLegendaryBirdsText:
	text "ARTICUNO, ZAPDOS"
	line "and MOLTRES are"

	para "the three legend-"
	line "ary bird #MON."

	para "I heard there are"
	line "other legendary"
	cont "birds, though."
	done

PsychicPhilSeenText:
	text "I'm gonna win,"
	line "for sure!"
	done

PsychicPhilBeatenText:
	text "Arrgh… That's a"
	line "shocking loss…"
	done

PsychicPhilAfterBattleText:
	text "It's important to"
	line "have conviction"
	cont "on your side."
	done

PokemaniacZachSeenText:
	text "I'll do anything"
	line "to get my hands on"
	cont "rare #MON!"
	done

PokemaniacZachBeatenText:
	text "Oooh, your #MON"
	line "are so appealing."
	done

PokemaniacZachAfterBattleText:
	text "If a #MON has"
	line "different colors"

	para "from usual, it's"
	line "more valuable."

	para "What? You mean"
	line "that's not true?"
	done

CooltrainermAllenSeenText:
	text "I can tell you're"
	line "a good trainer by"
	cont "looking at you."

	para "I'm good at #-"
	line "MON, and I can see"
	cont "that you are too."
	done

CooltrainermAllenBeatenText:
	text "Tch! It's a total"
	line "loss on my part."
	done

CooltrainermAllenAfterBattleText:
	text "Wow. You have a"
	line "lot of BADGES."

	para "No wonder you're"
	line "so tough."

	para "I wonder if"
	line "ECRUTEAK GYM's"

	para "MORTY is still in"
	line "training?"

	para "He really hammered"
	line "me."
	done

CooltrainerfCybilSeenText:
	text "You look strong."

	para "Good trainers seek"
	line "tough opponents"
	cont "instinctively."
	done

CooltrainerfCybilBeatenText:
	text "Nope! This won't"
	line "do at all."
	done

CooltrainerfCybilAfterBattleText:
	text "We all get better"
	line "by experiencing"
	cont "many battles."

	para "I battled a lot to"
	line "become what I am"
	cont "today--an elite."
	done

Route44Sign1Text:
	text "ROUTE 44"
	line "ICE PATH AHEAD"
	done

Route44Sign2Text:
	text "ROUTE 44"

	para "MAHOGANY TOWN -"
	line "BLACKTHORN CITY"
	done

Route44_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 57, 7, ICE_PATH_1F, 1

	def_coord_events

	def_bg_events
	bg_event 53,  7, BGEVENT_READ, Route44Sign1
	bg_event  6, 10, BGEVENT_READ, Route44Sign2
	bg_event 48, 4, BGEVENT_READ, Route44IncenseBurnerScript

	def_object_events
	object_event 38, 6, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerFisherWilton1, -1
	object_event 27, 10, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerFisherEdgar, -1
	object_event 10, 9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerPsychicTPhil, -1
	object_event 49, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route44WaitingForFriendsScript, EVENT_BEAT_PRYCE
	object_event 49, 10, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerRival2Chikorita, EVENT_BEAT_BIRD_KEEPER_VANCE
	object_event 41, 15, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 5, TrainerCooltrainermAllen, -1
	object_event 31, 14, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 5, TrainerCooltrainerfCybil, -1
	object_event  9,  5, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route44FruitTree, -1
	object_event 30,  8, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route44MaxRevive, EVENT_ROUTE_44_MAX_REVIVE
	object_event 43,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route44UltraBall, EVENT_ROUTE_44_ULTRA_BALL

Route44IncenseBurnerScript:
	opentext
	writetext Route44IncenseBurnerText
	waitbutton
	checkitem INCENSE
	iffalse Route44CancelIncenseScript
	writetext Route44BurnIncensePromptText
	yesorno
	iffalse Route44CancelIncenseScript
	writetext Route44BurnedIncenseText
	waitbutton
	takeitem INCENSE, 1
	random 3
	ifequal 2, Route44NoEncounterScript
	random 4
	ifequal 1, Route44IncenseTeddiursaScript
	ifequal 2, Route44IncenseWobbuffetScript
	ifequal 3, Route44IncenseSneaselScript
	pause 10
	showemote EMOTE_SHOCK, 1, 15
	cry SWINUB
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon SWINUB, 24
	startbattle
	reloadmapafterbattle
	end

Route44CancelIncenseScript:
	closetext
	end

Route44NoEncounterScript:
	opentext
	writetext Route44NothingHappenedText
	waitbutton
	closetext
	end

Route44IncenseTeddiursaScript:
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 15
	cry TEDDIURSA
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon TEDDIURSA, 24
	startbattle
	reloadmapafterbattle
	end

Route44IncenseWobbuffetScript:
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 15
	cry WOBBUFFET
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon WOBBUFFET, 25
	startbattle
	reloadmapafterbattle
	end

Route44IncenseSneaselScript:
	pause 10
	showemote EMOTE_SHOCK, PLAYER, 15
	cry SNEASEL
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	loadwildmon SNEASEL, 23
	startbattle
	reloadmapafterbattle
	end

Route44IncenseBurnerText:
	text "Its an INCENSE"
	line "BURNER!"
	done

Route44BurnIncensePromptText:
	text "Would you like to"
	line "burn some INCENSE?"
	done

Route44BurnedIncenseText:
	text "<PLAYER> burned"
	line "some INCENSE!"
	done

Route44NothingHappenedText:
	text "But nothing"
	line "happened."
	done

Route44WaitingForFriendsScript:
	jumptextfaceplayer Route44WaitingForFriendsText

Route44WaitingForFriendsText:
	text "I wonder when my"
	line "friends will get"
	cont "here?"

	para "We're supposed to"
	line "go exploring in"
	cont "ICE PATH later."

	para "I hope they hurry"
	line "up, I'm getting"
	cont "tired of waiting…"
	done
