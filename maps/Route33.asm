	object_const_def
	const ROUTE33_POKEFAN_M
	const ROUTE33_FRUIT_TREE

Route33_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerHikerAnthony2:
	trainer HIKER, ANTHONY2, EVENT_BEAT_HIKER_ANTHONY, HikerAnthony2SeenText, HikerAnthony2BeatenText, 0, TrainerHikerAnthony2Script

TrainerHikerAnthony2Script:
	endifjustbattled
	opentext
	checkevent EVENT_ANTHONY_READY_FOR_REMATCH
	iftrue Route33AnthonyRematchScript
	checkcellnum PHONE_HIKER_ANTHONY
	iftrue Route33NumberAcceptedMScript
	checkevent EVENT_ANTHONY_ASKED_FOR_PHONE_NUMBER
	iftrue Route33AnthonyAskAgainScript
	writetext HikerAnthony2AfterText
	promptbutton
	setevent EVENT_ANTHONY_ASKED_FOR_PHONE_NUMBER
	scall Route33AskNumber1MScript
	sjump Route33AnthonyRequestNumberScript

Route33AnthonyAskAgainScript:
	scall Route33AskNumber2MScript

Route33AnthonyRequestNumberScript:
	askforphonenumber PHONE_HIKER_ANTHONY
	ifequal PHONE_CONTACTS_FULL, Route33PhoneFullMScript
	ifequal PHONE_CONTACT_REFUSED, Route33NumberDeclinedMScript
	gettrainername STRING_BUFFER_3, HIKER, ANTHONY2
	scall Route33RegisteredNumberMScript
	sjump Route33NumberAcceptedMScript

Route33AnthonyRematchScript:
	scall Route33RematchMScript
	winlosstext HikerAnthony2BeatenText, 0
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue Route33AnthonySecondRematchScript
	checkflag ENGINE_FLYPOINT_OLIVINE
	iftrue Route33AnthonyFirstRematchScript
	loadtrainer HIKER, ANTHONY2
	startbattle
	reloadmapafterbattle
	clearevent EVENT_ANTHONY_READY_FOR_REMATCH
	end

Route33AnthonyFirstRematchScript:
	loadtrainer HIKER, ANTHONY1
	startbattle
	reloadmapafterbattle
	clearevent EVENT_ANTHONY_READY_FOR_REMATCH
	end

Route33AnthonySecondRematchScript:
	loadtrainer HIKER, ANTHONY3
	startbattle
	reloadmapafterbattle
	clearevent EVENT_ANTHONY_READY_FOR_REMATCH
	end

Route33AskNumber1MScript:
	jumpstd AskNumber1MScript

	end

Route33AskNumber2MScript:
	jumpstd AskNumber2MScript

	end

Route33RegisteredNumberMScript:
	jumpstd RegisteredNumberMScript

	end

Route33NumberAcceptedMScript:
	jumpstd NumberAcceptedMScript

	end

Route33NumberDeclinedMScript:
	jumpstd NumberDeclinedMScript

	end

Route33PhoneFullMScript:
	jumpstd PhoneFullMScript

	end

Route33RematchMScript:
	jumpstd RematchMScript

	end

Route33Sign:
	jumptext Route33SignText

Route33FruitTree:
	fruittree 6

HikerAnthony2SeenText:
	text "I came through the"
	line "tunnel, but I"

	para "still have plenty"
	line "of energy left."
	done

HikerAnthony2BeatenText:
	text "Whoa, kid! You've"
	line "got more zip."
	done

HikerAnthony2AfterText:
	text "We HIKERS are at"
	line "our best in the"
	cont "mountains."
	done

Route33SignText:
	text "ROUTE 33"
	done

Route33_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 11,  9, UNION_CAVE_1F, 3

	def_coord_events

	def_bg_events
	bg_event 10, 10, BGEVENT_READ, Route33Sign

	def_object_events
	object_event 6, 13, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerHikerAnthony2, -1
	object_event 13, 11, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route33FruitTree, -1
