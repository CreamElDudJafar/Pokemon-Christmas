	object_const_def
	const NATIONALPARK_LASS1
	const NATIONALPARK_TEACHER
	const NATIONALPARK_TEACHER1
	const NATIONALPARK_YOUNGSTER1
	const NATIONALPARK_YOUNGSTER2
	const NATIONALPARK_TEACHER2
	const NATIONALPARK_BIRD
	const NATIONALPARK_YOUNGSTER3
	const NATIONALPARK_TEACHER3
	const NATIONALPARK_POKEFAN_M
	const NATIONALPARK_LASS2
	const NATIONALPARK_POKE_BALL1
	const NATIONALPARK_YOUNGSTER
	const NATIONALPARK_POKE_BALL2

NationalPark_MapScripts:
	def_scene_scripts

	def_callbacks

NationalParkLassScript:
	jumptextfaceplayer NationalParkLassText

NationalParkPokefanFScript:
	jumptextfaceplayer NationalParkPokefanFText

NationalParkTeacher1Script:
	faceplayer
	opentext
	checkevent EVENT_GOT_QUICK_CLAW
	iftrue NationalParkTeacher1Script_GotQuickClaw
	writetext NationalParkTeacher1Text
	promptbutton
	verbosegiveitem QUICK_CLAW, 1
	iffalse NationalParkTeacher1Script_NoRoom
	setevent EVENT_GOT_QUICK_CLAW

NationalParkTeacher1Script_GotQuickClaw:
	writetext NationalParkTeacher1Text_GotQuickClaw
	waitbutton

NationalParkTeacher1Script_NoRoom:
	closetext
	end

NationalParkYoungster1Script:
	jumptextfaceplayer NationalParkYoungster1Text

NationalParkYoungster2Script:
	jumptextfaceplayer NationalParkYoungster2Text

NationalParkTeacher2Script:
	jumptextfaceplayer NationalParkTeacher2Text

NationalParkPersian:
	faceplayer
	opentext
	writetext NationalParkPersianText
	cry FARFETCH_D
	waitbutton
	closetext
	end

NationalParkGameboyKidScript:
	faceplayer
	opentext
	writetext NationalParkGameboyKidText
	waitbutton
	closetext
	turnobject NATIONALPARK_YOUNGSTER, DOWN
	end

TrainerSchoolboyJack1:
	trainer SCHOOLBOY, JACK1, EVENT_BEAT_SCHOOLBOY_JACK, SchoolboyJack1SeenText, SchoolboyJack1BeatenText, 0, TrainerSchoolboyJack1Script

TrainerSchoolboyJack1Script:
	endifjustbattled
	opentext
	checkevent EVENT_JACK_READY_FOR_REMATCH
	iftrue TrainerSchoolboyJack1_Rematch
	checkcellnum PHONE_SCHOOLBOY_JACK
	iftrue TrainerSchoolboyJack1_NumberAccepted
	checkevent EVENT_JACK_ASKED_FOR_PHONE_NUMBER
	iftrue TrainerSchoolboyJack1_AskAgain
	writetext SchoolboyJackTradeMonText
	promptbutton
	setevent EVENT_JACK_ASKED_FOR_PHONE_NUMBER
	scall TrainerSchoolboyJack1_AskNumber1
	sjump TrainerSchoolboyJack1_RequestNumber

TrainerSchoolboyJack1_AskAgain:
	scall TrainerSchoolboyJack1_AskNumber2

TrainerSchoolboyJack1_RequestNumber:
	askforphonenumber PHONE_SCHOOLBOY_JACK
	ifequal PHONE_CONTACTS_FULL, TrainerSchoolboyJack1_PhoneFull
	ifequal PHONE_CONTACT_REFUSED, TrainerSchoolboyJack1_NumberDeclined
	gettrainername STRING_BUFFER_3, SCHOOLBOY, JACK1
	scall TrainerSchoolboyJack1_RegisteredNumber
	sjump TrainerSchoolboyJack1_NumberAccepted

TrainerSchoolboyJack1_Rematch:
	scall TrainerSchoolboyJack1_RematchStd
	winlosstext SchoolboyJack1BeatenText, 0
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue TrainerSchoolboyJack1_LoadFight2
	checkflag ENGINE_FLYPOINT_OLIVINE
	iftrue TrainerSchoolboyJack1_LoadFight1
	loadtrainer SCHOOLBOY, JACK1
	startbattle
	reloadmapafterbattle
	clearevent EVENT_JACK_READY_FOR_REMATCH
	end

TrainerSchoolboyJack1_LoadFight1:
	loadtrainer SCHOOLBOY, JACK2
	startbattle
	reloadmapafterbattle
	clearevent EVENT_JACK_READY_FOR_REMATCH
	end

TrainerSchoolboyJack1_LoadFight2:
	loadtrainer SCHOOLBOY, JACK3
	startbattle
	reloadmapafterbattle
	clearevent EVENT_JACK_READY_FOR_REMATCH
	end

TrainerSchoolboyJack1_AskNumber1:
	jumpstd AskNumber1MScript

	end

TrainerSchoolboyJack1_AskNumber2:
	jumpstd AskNumber2MScript

	end

TrainerSchoolboyJack1_RegisteredNumber:
	jumpstd RegisteredNumberMScript

	end

TrainerSchoolboyJack1_NumberAccepted:
	jumpstd NumberAcceptedMScript

	end

TrainerSchoolboyJack1_NumberDeclined:
	jumpstd NumberDeclinedMScript

	end

TrainerSchoolboyJack1_PhoneFull:
	jumpstd PhoneFullMScript

	end

TrainerSchoolboyJack1_RematchStd:
	jumpstd RematchMScript

	end

TrainerPokefanmWilliam:
	trainer POKEFANM, WILLIAM, EVENT_BEAT_POKEFANM_WILLIAM, PokefanmWilliamSeenText, PokefanmWilliamBeatenText, 0, TrainerPokefanmWilliamScript

TrainerPokefanmWilliamScript:
	endifjustbattled
	opentext
	writetext PokefanmWilliamAfterBattleText
	waitbutton
	closetext
	end

TrainerPokefanfBeverly1:
	trainer POKEFANF, BEVERLY1, EVENT_BEAT_POKEFANF_BEVERLY, PokefanfBeverly1SeenText, PokefanfBeverly1BeatenText, 0, TrainerPokefanfBeverly1Script

TrainerPokefanfBeverly1Script:
	endifjustbattled
	opentext
	checkevent EVENT_BEVERLY_READY_FOR_REMATCH
	iftrue TrainerPokefanfBeverly1_Rematch
	checkcellnum PHONE_POKEFAN_BEVERLY
	iftrue TrainerPokefanfBeverly1_NumberAccepted
	checkevent EVENT_BEVERLY_ASKED_FOR_PHONE_NUMBER
	iftrue TrainerPokefanfBeverly1_AskAgain
	writetext PokefanBeverlyCuteMonText
	promptbutton
	setevent EVENT_BEVERLY_ASKED_FOR_PHONE_NUMBER
	scall TrainerPokefanfBeverly1_AskNumber1
	sjump TrainerPokefanfBeverly1_RequestNumber

TrainerPokefanfBeverly1_AskAgain:
	scall TrainerPokefanfBeverly1_AskNumber2

TrainerPokefanfBeverly1_RequestNumber:
	askforphonenumber PHONE_POKEFAN_BEVERLY
	ifequal PHONE_CONTACTS_FULL, TrainerPokefanfBeverly1_PhoneFull
	ifequal PHONE_CONTACT_REFUSED, TrainerPokefanfBeverly1_NumberDeclined
	gettrainername STRING_BUFFER_3, POKEFANF, BEVERLY1
	scall TrainerPokefanfBeverly1_RegisteredNumber
	sjump TrainerPokefanfBeverly1_NumberAccepted

TrainerPokefanfBeverly1_Rematch:
	scall TrainerPokefanfBeverly1_RematchStd
	winlosstext PokefanfBeverly1BeatenText, 0
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue TrainerPokefanfBeverly1_LoadFight2
	checkflag ENGINE_FLYPOINT_MAHOGANY
	iftrue TrainerPokefanfBeverly1_LoadFight1
	loadtrainer POKEFANF, BEVERLY1
	startbattle
	reloadmapafterbattle
	clearevent EVENT_BEVERLY_READY_FOR_REMATCH
	end

TrainerPokefanfBeverly1_LoadFight1:
	loadtrainer POKEFANF, BEVERLY2
	startbattle
	reloadmapafterbattle
	clearevent EVENT_BEVERLY_READY_FOR_REMATCH
	end

TrainerPokefanfBeverly1_LoadFight2:
	loadtrainer POKEFANF, BEVERLY3
	startbattle
	reloadmapafterbattle
	clearevent EVENT_BEVERLY_READY_FOR_REMATCH
	end

TrainerPokefanfBeverly1_AskNumber1:
	jumpstd AskNumber1FScript

	end

TrainerPokefanfBeverly1_AskNumber2:
	jumpstd AskNumber2FScript

	end

TrainerPokefanfBeverly1_RegisteredNumber:
	jumpstd RegisteredNumberFScript

	end

TrainerPokefanfBeverly1_NumberAccepted:
	jumpstd NumberAcceptedFScript

	end

TrainerPokefanfBeverly1_NumberDeclined:
	jumpstd NumberDeclinedFScript

	end

TrainerPokefanfBeverly1_PhoneFull:
	jumpstd PhoneFullFScript

	end

TrainerPokefanfBeverly1_RematchStd:
	jumpstd RematchFScript

	end

TrainerLassKrise:
	trainer LASS, KRISE, EVENT_BEAT_LASS_KRISE, LassKriseSeenText, LassKriseBeatenText, 0, TrainerLassKriseScript

TrainerLassKriseScript:
	endifjustbattled
	opentext
	writetext LassKriseAfterBattleText
	waitbutton
	closetext
	end

NationalParkRelaxationSquareSign:
	jumptext NationalParkRelaxationSquareText

NationalParkBattleNoticeSign:
	jumptext NationalParkBattleNoticeText

NationalParkTrainerTipsSign:
	jumptext NationalParkTrainerTipsText

NationalParkDawnStone:
	itemball DAWN_STONE

NationalParkSunStone:
	itemball SUN_STONE

NationalParkHiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_NATIONAL_PARK_HIDDEN_FULL_HEAL

NationalParkLassText:
	text "Look! Wild SNORUNT"
	line "are showing up! "

	para "I'm gonna use a "
	line "DAWN STONE on one "
	cont "to get a FROSLASS."
	done

NationalParkPokefanFText:
	text "This is MAIL I got"
	line "from my daughter."
	cont "It cheers me up."
	done

NationalParkTeacher1Text:
	text "Pay attention,"
	line "please!"

	para "…Oops, I have to"
	line "quit thinking like"

	para "a teacher all the"
	line "time."

	para "You must be a"
	line "#MON trainer."

	para "Since you're work-"
	line "ing so hard, I"

	para "want you to have"
	line "this."
	done

NationalParkTeacher1Text_GotQuickClaw:
	text "Let a #MON hold"
	line "that QUICK CLAW."

	para "Sometimes it will"
	line "strike first"
	cont "during battle."
	done

NationalParkYoungster1Text:
	text "I'm building a new"
	line "deck to duel my "
	cont "friend here! "
	done

NationalParkYoungster2Text:
	text "I'm using a"
	line "HAYMAKER deck."

	para "I'm so gonna win! "
	done

NationalParkTeacher2Text:
	text "I take walks in"
	line "the PARK, but I"

	para "never go into the"
	line "grass."

	para "Trainers always"
	line "want to battle…"
	done

NationalParkPersianText:
	text "FARFETCH'D: Kwaaa!"
	done

NationalParkGameboyKidText:
	text "I got an early"
	line "Christmas Present!"

	para "It's an ANCIENT"
	line "MEW card!"

	para "It's so cool!"
	line "I love it!"
	done

SchoolboyJack1SeenText:
	text "These woods are"
	line "lovely dark and"
	cont "deep,"

	para "But I have prom-"
	line "ises to keep,"

	para "and miles to go"
	line "before I sleep."
	done

SchoolboyJack1BeatenText:
	text "Wha-wha-what?"
	done

SchoolboyJackTradeMonText:
	text "I study #MON"
	line "and poetry."

	para "Don't be hating!"

	para "Enjoying ROBERT"
	line "FROST doesn't make"
	cont "me a bad trainer!"
	done

PokefanfBeverly1SeenText:
	text "My #MON are so"
	line "cute. Let me show"
	cont "them off to you."
	done

PokefanfBeverly1BeatenText:
	text "Maybe I can't beat"
	line "you in battle…"

	para "But mine look a"
	line "lot nicer."
	done

PokefanBeverlyCuteMonText:
	text "My friend has a"
	line "MARILL. It's so"

	para "cute! I wish I had"
	line "a MARILL."
	done

PokefanmWilliamSeenText:
	text "We adore our #-"
	line "MON, even if they"
	cont "dislike us."

	para "That's what being"
	line "a FAN is about."
	done

PokefanmWilliamBeatenText:
	text "M-my #MON!"
	done

PokefanmWilliamAfterBattleText:
	text "I lost the battle,"
	line "but my #MON win"

	para "the prize for"
	line "being most lovely."
	done

LassKriseSeenText:
	text "Hello? Why are you"
	line "staring at me?"

	para "Oh, a battle?"
	done

LassKriseBeatenText:
	text "…Hmmm…"
	done

LassKriseAfterBattleText:
	text "The way you were"
	line "looking, I thought"
	cont "you liked me."

	para "After all, I am"
	line "cute!"
	done

NationalParkRelaxationSquareText:
	text "RELAXATION SQUARE"
	line "NATIONAL PARK"
	done

NationalParkBattleNoticeText:
	text "What is this"
	line "notice?"

	para "Please battle only"
	line "in the grass."

	para "NATIONAL PARK"
	line "WARDEN'S OFFICE"
	done

NationalParkTrainerTipsText:
	text "TRAINER TIPS "

	para "Different types of"
	line "#MON appear"
	cont "with the season. "
	done

NationalPark_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 33, 18, ROUTE_36_NATIONAL_PARK_GATE, 1
	warp_event 33, 19, ROUTE_36_NATIONAL_PARK_GATE, 2
	warp_event 10, 47, ROUTE_35_NATIONAL_PARK_GATE, 1
	warp_event 11, 47, ROUTE_35_NATIONAL_PARK_GATE, 2

	def_coord_events

	def_bg_events
	bg_event 14, 44, BGEVENT_READ, NationalParkRelaxationSquareSign
	bg_event 27, 31, BGEVENT_READ, NationalParkBattleNoticeSign
	bg_event  6, 47, BGEVENT_ITEM, NationalParkHiddenFullHeal
	bg_event 12,  4, BGEVENT_READ, NationalParkTrainerTipsSign

	def_object_events
	object_event 13, 22, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, NationalParkLassScript, -1
	object_event 14, 4, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, NationalParkPokefanFScript, -1
	object_event 29, 40, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, NationalParkTeacher1Script, -1
	object_event 23, 40, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, NationalParkYoungster1Script, -1
	object_event 22, 40, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, NationalParkYoungster2Script, -1
	object_event 9, 40, SPRITE_TEACHER, SPRITEMOVEDATA_WANDER, 1, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, NationalParkTeacher2Script, -1
	object_event 28, 40, SPRITE_BIRD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_BROWN, OBJECTTYPE_SCRIPT, 0, NationalParkPersian, -1
	object_event 23, 26, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSchoolboyJack1, -1
	object_event 13, 28, SPRITE_TEACHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerPokefanfBeverly1, -1
	object_event 16,  9, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerPokefanmWilliam, -1
	object_event 27, 13, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerLassKrise, -1
	object_event 0, 27, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, NationalParkDawnStone, EVENT_NATIONAL_PARK_PARLYZ_HEAL
	object_event 26, 6, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, NationalParkGameboyKidScript, -1
	object_event 35, 21, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, NationalParkSunStone, EVENT_NATIONAL_PARK_TM_DIG
