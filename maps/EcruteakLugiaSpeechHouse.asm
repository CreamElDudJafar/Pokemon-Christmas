	object_const_def
	const ECRUTEAKLUGIASPEECHHOUSE_FISHER
	const ECRUTEAKLUGIASPEECHHOUSE_TWIN

EcruteakLugiaSpeechHouseGrampsScript:
	jumptextfaceplayer EcruteakLugiaSpeechHouseGrampsText

EcruteakLugiaSpeechHouseYoungsterScript:
	jumptextfaceplayer EcruteakLugiaSpeechHouseYoungsterText

LugiaSpeechHouseRadio:
	jumpstd Radio2Script

EcruteakLugiaSpeechHouseGrampsText:
	text "Thanks again for"
	line "finding where my"
	cont "daughter wandered"
	cont "off to."

	para "She told me she"
	line "saw three strange"
	cont "#MON down there"
	cont "before you came"
	cont "to get her."

	para "I wonder which"
	line "ones those could"
	cont "be?"
	done

EcruteakLugiaSpeechHouseYoungsterText:
	text "Daddy loves to"
	line "sit and talk about"
	cont "the old days. "

	para "It's fine. "
	done

EcruteakLugiaSpeechHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 3, 7, ECRUTEAK_CITY, 8
	warp_event 4, 7, ECRUTEAK_CITY, 8

	def_coord_events

	def_bg_events
	bg_event  2,  1, BGEVENT_READ, LugiaSpeechHouseRadio

	def_object_events
	object_event 2, 3, SPRITE_FISHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakLugiaSpeechHouseGrampsScript, EVENT_BEAT_ROCKET_GRUNTM_29
	object_event 5, 4, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakLugiaSpeechHouseYoungsterScript, EVENT_BEAT_ROCKET_GRUNTM_29

EcruteakLugiaSpeechHouse_MapScripts:
	def_scene_scripts
	scene_script EcruteakLugiaSpeechHouseCheckForDaughterScript, SCENE_ECRUTEAKLUGIASPEECHHOUSE_CHECK_FOR_DAUGHTER
	scene_const SCENE_ECRUTEAKLUGIASPEECHHOUSE_NOOP

	def_callbacks

EcruteakLugiaSpeechHouseCheckForDaughterScript:
	checkevent EVENT_RELEASED_THE_BEASTS
	iftrue EcruteakLugiaSpeechHouseThankPlayerScript
	end

EcruteakLugiaSpeechHouseThankPlayerScript:
	appear ECRUTEAKLUGIASPEECHHOUSE_FISHER
	appear ECRUTEAKLUGIASPEECHHOUSE_TWIN
	turnobject ECRUTEAKLUGIASPEECHHOUSE_FISHER, DOWN
	turnobject PLAYER, UP
	opentext
	writetext EcruteakLugiaSpeechHouseThankYouForFindingText
	promptbutton
	verbosegiveitem HM_SURF
	waitbutton
	setscene SCENE_ECRUTEAKLUGIASPEECHHOUSE_NOOP
	closetext
	end

EcruteakLugiaSpeechHouseThankYouForFindingText:
	text "Thank you so much"
	line "for finding my"
	cont "daughter!"

	para "I was worried sick"
	line "about her."

	para "As a token of my"
	line "appreciation, I"

	para "want you to have"
	line "this HM."

	para "It will teach your"
	line "#MON to SURF."

	para "I know it will"
	line "help you on your"
	cont "journey."

	para "Here you go!"
	done

EcruteakLugiaSpeechHouseFarewellText:
	text "ou go!"
	done
