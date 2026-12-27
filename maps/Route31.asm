	object_const_def
	const ROUTE31_FISHER
	const ROUTE31_YOUNGSTER
	const ROUTE31_RIVAL
	const ROUTE31_COOLTRAINER_M
	const ROUTE31_FRUIT_TREE
	const ROUTE31_POKE_BALL1
	const ROUTE31_POKE_BALL2

Route31_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, Route31CheckMomCallCallback

Route31CheckMomCallCallback:
	endcallback

	checkevent EVENT_TALKED_TO_MOM_AFTER_MYSTERY_EGG_QUEST
	iffalse Route31CheckMomCallCallback_DoMomCall
	endcallback

Route31CheckMomCallCallback_DoMomCall:
	specialphonecall SPECIALCALL_WORRIED
	endcallback

TrainerRival1Chikorita:
	trainer RIVAL1, RIVAL1_1_CHIKORITA, EVENT_BEAT_BUG_CATCHER_WADE, BugCatcherWade1SeenText, BugCatcherWade1BeatenText, 0, TrainerRival1ChikoritaScript

	endifjustbattled
	opentext
	checkevent EVENT_WADE_READY_FOR_REMATCH
	iftrue TrainerBugCatcherWade1_WadeRematch
	checkcellnum PHONE_BUG_CATCHER_WADE
	iftrue TrainerBugCatcherWade1_AcceptedNumberSTD
	checkevent EVENT_WADE_ASKED_FOR_PHONE_NUMBER
	iftrue TrainerBugCatcherWade1_AskAgain
	writetext BugCatcherWade1AfterText
	waitbutton
	setevent EVENT_WADE_ASKED_FOR_PHONE_NUMBER
	scall TrainerBugCatcherWade1_AskPhoneNumberSTD
	sjump TrainerBugCatcherWade1_Continue

TrainerBugCatcherWade1_AskAgain:
	scall TrainerBugCatcherWade1_AskAgainSTD

TrainerBugCatcherWade1_Continue:
	askforphonenumber PHONE_BUG_CATCHER_WADE
	ifequal PHONE_CONTACTS_FULL, TrainerBugCatcherWade1_PhoneFullSTD
	ifequal PHONE_CONTACT_REFUSED, TrainerBugCatcherWade1_DeclinedNumberSTD
	gettrainername STRING_BUFFER_3, BUG_CATCHER, WADE1
	scall TrainerBugCatcherWade1_RegisterNumberSTD
	sjump TrainerBugCatcherWade1_AcceptedNumberSTD

TrainerBugCatcherWade1_WadeRematch:
	scall TrainerBugCatcherWade1_RematchSTD
	winlosstext BugCatcherWade1BeatenText, 0
	checkflag ENGINE_FLYPOINT_MAHOGANY
	iftrue TrainerBugCatcherWade1_LoadFight2
	checkflag ENGINE_FLYPOINT_GOLDENROD
	iftrue TrainerBugCatcherWade1_LoadFight1
	loadtrainer BUG_CATCHER, WADE1
	startbattle
	reloadmapafterbattle
	clearevent EVENT_WADE_READY_FOR_REMATCH
	end

TrainerBugCatcherWade1_LoadFight1:
	loadtrainer BUG_CATCHER, WADE2
	startbattle
	reloadmapafterbattle
	clearevent EVENT_WADE_READY_FOR_REMATCH
	end

TrainerBugCatcherWade1_LoadFight2:
	loadtrainer BUG_CATCHER, WADE3
	startbattle
	reloadmapafterbattle
	clearevent EVENT_WADE_READY_FOR_REMATCH
	end

TrainerBugCatcherWade1_AskPhoneNumberSTD:
	jumpstd AskNumber1MScript
	end

TrainerBugCatcherWade1_AskAgainSTD:
	jumpstd AskNumber2MScript
	end

TrainerBugCatcherWade1_RegisterNumberSTD:
	jumpstd RegisteredNumberMScript
	end

TrainerBugCatcherWade1_AcceptedNumberSTD:
	jumpstd NumberAcceptedMScript
	end

TrainerBugCatcherWade1_DeclinedNumberSTD:
	jumpstd NumberDeclinedMScript
	end

TrainerBugCatcherWade1_PhoneFullSTD:
	jumpstd PhoneFullMScript
	end

TrainerBugCatcherWade1_RematchSTD:
	jumpstd RematchMScript
	end

Route31MailRecipientScript:
	jumptextfaceplayer Text_Route31SleepyMan

	checkevent EVENT_GOT_TM50_NIGHTMARE
	iftrue Route31MailRecipientScript_DescribeNightmare
	checkevent EVENT_GOT_KENYA
	iftrue Route31MailRecipientScript_TryGiveKenya
	writetext Text_Route31SleepyMan
	waitbutton
	closetext
	end

Route31MailRecipientScript_TryGiveKenya:
	writetext Text_Route31SleepyManGotMail
	promptbutton
	checkpokemail ReceivedSpearowMailText
	ifequal POKEMAIL_WRONG_MAIL, Route31MailRecipientScript_WrongMail
	ifequal POKEMAIL_REFUSED, Route31MailRecipientScript_Refused
	ifequal POKEMAIL_NO_MAIL, Route31MailRecipientScript_NoMail
	ifequal POKEMAIL_LAST_MON, Route31MailRecipientScript_LastMon
	writetext Text_Route31HandOverMailMon
	promptbutton
	writetext Text_Route31ReadingMail
	promptbutton
	setevent EVENT_GAVE_KENYA
	verbosegiveitem TM_NIGHTMARE
	iffalse Route31MailRecipientScript_NoRoomForItems
	setevent EVENT_GOT_TM50_NIGHTMARE

Route31MailRecipientScript_DescribeNightmare:
	writetext Text_Route31DescribeNightmare
	waitbutton

Route31MailRecipientScript_NoRoomForItems:
	closetext
	end

Route31MailRecipientScript_WrongMail:
	writetext Text_Route31WrongMail
	waitbutton
	closetext
	end

Route31MailRecipientScript_NoMail:
	writetext Text_Route31MissingMail
	waitbutton
	closetext
	end

Route31MailRecipientScript_Refused:
	writetext Text_Route31DeclinedToHandOverMail
	waitbutton
	closetext
	end

Route31MailRecipientScript_LastMon:
	writetext Text_Route31CantTakeLastMon
	waitbutton
	closetext
	end

ReceivedSpearowMailText:
	db   "DARK CAVE leads"
	next "to another road@"

Route31YoungsterScript:
	jumptextfaceplayer Route31YoungsterText

Route31Sign:
	jumptext Route31SignText

DarkCaveSign:
	jumptext DarkCaveSignText

Route31CooltrainerMScript:
	jumptextfaceplayer Route31CooltrainerMText

Route31FruitTree:
	fruittree 7

Route31Antidote:
	itemball ANTIDOTE

Route31PokeBall:
	itemball POKE_BALL

Route31CooltrainerMText:
	text "DARK CAVE…"

	para "If #MON could"
	line "light it up, I'd"
	cont "explore it."
	done

BugCatcherWade1SeenText:
	text "Heya, <PLAYER>! "

	para "Now that I have a"
	line "#MON, we can"
	cont "battle! "
	done

BugCatcherWade1BeatenText:
	text "Awwwww…"
	done

BugCatcherWade1AfterText:
	text "You can catch"
	line "#MON even if"

	para "you have six with"
	line "you."

	para "If you catch one,"
	line "it'll go to your"
	cont "BOX automatically."
	done

Text_Route31SleepyMan:
	text "… Hnuurg… Huh?"

	para "I walked too far"
	line "today looking for"
	cont "#MON."

	para "My feet hurt and"
	line "I'm sleepy…"

	para "If I were a wild"
	line "#MON, I'd be"
	cont "easy to catch…"

	para "…Zzzz…"
	done

Text_Route31SleepyManGotMail:
	text "…Zzzz… Huh?"

	para "What's that? You"
	line "have MAIL for me?"
	done

Text_Route31HandOverMailMon:
	text "<PLAYER> handed"
	line "over the #MON"
	cont "holding the MAIL."
	done

Text_Route31ReadingMail:
	text "Let's see…"

	para "…DARK CAVE leads"
	line "to another road…"

	para "That's good to"
	line "know."

	para "Thanks for bring-"
	line "ing this to me."

	para "My friend's a good"
	line "guy, and you're a"
	cont "swell guy too!"

	para "I'd like to do"
	line "something good in"
	cont "return too!"

	para "I know! I want you"
	line "to have this!"
	done

Text_Route31DescribeNightmare:
	text "TM50 is NIGHTMARE."

	para "It's a wicked move"
	line "that steadily cuts"

	para "the HP of a sleep-"
	line "ing enemy."

	para "Ooooh…"
	line "That's scary…"

	para "I don't want to"
	line "have bad dreams."
	done

Text_Route31WrongMail:
	text "This MAIL isn't"
	line "for me."
	done

Text_Route31MissingMail:
	text "Why is this #-"
	line "MON so special?"

	para "It doesn't have"
	line "any MAIL."
	done

Text_Route31DeclinedToHandOverMail:
	text "What? You don't"
	line "want anything?"
	done

Text_Route31CantTakeLastMon:
	text "If I take that"
	line "#MON from you,"

	para "what are you going"
	line "to use in battle?"
	done

Route31YoungsterText:
	text "I found a good"
	line "#MON in DARK"
	cont "CAVE."

	para "I'm going to raise"
	line "it to take on"
	cont "FALKNER."

	para "He's the leader of"
	line "VIOLET CITY's GYM."
	done

Route31SignText:
	text "ROUTE 31"

	para "VIOLET CITY -"
	line "CHERRYGROVE CITY"
	done

DarkCaveSignText:
	text "DARK CAVE"
	done

Route31_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  6, ROUTE_31_VIOLET_GATE, 3
	warp_event  4,  7, ROUTE_31_VIOLET_GATE, 4
	warp_event 34,  5, DARK_CAVE_VIOLET_ENTRANCE, 1

	def_coord_events

	def_bg_events
	bg_event 9, 7, BGEVENT_READ, Route31Sign
	bg_event 31,  5, BGEVENT_READ, DarkCaveSign

	def_object_events
	object_event 17,  7, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route31MailRecipientScript, -1
	object_event 16, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route31YoungsterScript, -1
	object_event 6, 6, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerRival1Chikorita, EVENT_BEAT_BUG_CATCHER_WADE
	object_event 33,  8, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route31CooltrainerMScript, -1
	object_event 16,  7, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route31FruitTree, -1
	object_event 29,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route31Antidote, EVENT_ROUTE_31_ANTIDOTE
	object_event 21, 13, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route31PokeBall, EVENT_ROUTE_31_POKE_BALL

TrainerRival1ChikoritaScript:
	faceplayer
	opentext
	writetext Route31RivalNeedsHealingText
	waitbutton
	closetext
	applymovement ROUTE31_RIVAL, Route31RivalStepsLeftMovement
	playsound SFX_ENTER_DOOR
	disappear ROUTE31_RIVAL
	end

Route31RivalStepsLeftMovement:
	step LEFT
	step LEFT
	step_end

Route31RivalNeedsHealingText:
	text "<RIVAL>: I need to"
	line "go heal my #MON"
	cont "after that battle!"

	para "See you around,"
	line "<PLAYER>!"
	done

TrainerLassConnie1Text:
	text "Ugh, that guy and"
	line "his RATTATA."

	para "Even if I was"
	line "single, a RATTATA"
	cont "pickup line is"
	cont "lame!"

	para "Anyways, let's"
	line "battle. I need a"
	cont "distraction!"
	done
