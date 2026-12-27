PewterCity_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PewterCityFlypointCallback

PewterCityFlypointCallback:
	setflag ENGINE_FLYPOINT_PEWTER
	endcallback

PewterCityMuseumVisitorScript:
	jumptextfaceplayer PewterCityMuseumVisitorText

PewterCityBugCatcherScript:
	jumptextfaceplayer PewterCityBugCatcherText

PewterCityGrampsScript:
	jumptextfaceplayer PewterCityGrampsText_GotSilverWing

	iftrue PewterCityGrampsScript_RainbowWing
	checkevent EVENT_GOT_SILVER_WING
	iftrue PewterCityGrampsScript_GotSilverWing
	writetext PewterCityGrampsText
	promptbutton
	verbosegiveitem RAINBOW_WING
	setevent EVENT_GOT_SILVER_WING
	closetext
	end

PewterCityGrampsScript_GotSilverWing:
	writetext PewterCityGrampsText_GotSilverWing
	waitbutton
	closetext
	end

PewterCityGrampsScript_RainbowWing:
	checkevent EVENT_GOT_RAINBOW_WING
	iftrue PewterCityGrampsScript_GotSilverWing
	writetext PewterCityGrampsText
	promptbutton
	verbosegiveitem GS_BALL
	setevent EVENT_GOT_RAINBOW_WING
	setevent EVENT_TEAM_ROCKET_DISBANDED
	closetext
	end

PewterCitySign:
	jumptext PewterCitySignText

PewterGymSign:
	jumptext PewterGymSignText

PewterMuseumSign:
	jumptext PewterMuseumSignText

PewterCityMtMoonGiftShopSign:
	jumptext PewterCityMtMoonGiftShopSignText

PewterCityWelcomeSign:
	jumptext PewterCityWelcomeSignText

PewterCityPokecenterSign:
	jumpstd PokecenterSignScript

PewterCityMartSign:
	jumpstd MartSignScript

	fruittree FRUITTREE_PEWTER_CITY_1
	fruittree FRUITTREE_PEWTER_CITY_2

PewterCityMuseumVisitorText:
	text "Have you visited"
	line "the MUSEUM yet? "

	para "It's definitely "
	line "worth it! "
	done

PewterCityBugCatcherText:
	text "GRAVELLERs are "
	line "totally creepers! "

	para "One snuck up on me"
	line "and exploded! "
	done

PewterCityGrampsText:
	text "Ah, you came all"
	line "the way out here"
	cont "from JOHTO?"

	para "That brings back"
	line "memories. When I"

	para "was young, I went"
	line "to JOHTO to train."

	para "You remind me so"
	line "much of what I was"

	para "like as a young"
	line "man."

	para "Here. I want you"
	line "to have this item"
	cont "I found in JOHTO."
	done

PewterCityGrampsText_GotSilverWing:
	text "I love this time"
	line "of year!"

	para "The snow, the way"
	line "people all come"
	cont "together."

	para "It's magical! "
	done

PewterCitySignText:
	text "PEWTER CITY"
	line "A Stone Gray City"
	done

PewterGymSignText:
	text "PEWTER CITY"
	line "#MON GYM"
	cont "LEADER: BROCK"

	para "The Rock Solid"
	line "#MON Trainer"
	done

PewterMuseumSignText:
	text "PEWTER MUSEUM OF"
	line "SCIENCE "

	para "From fossils to "
	line "MOON STONEs, we "
	cont "have it all! "
	done

PewterCityMtMoonGiftShopSignText:
	text "There's a notice"
	line "here…"

	para "MT.MOON GIFT SHOP"
	line "now open!"
	done

PewterCityWelcomeSignText:
	text "Welcome to"
	line "PEWTER CITY!"
	done

PewterCity_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 27, 10, PEWTER_NIDORAN_SPEECH_HOUSE, 1
	warp_event 12, 18, PEWTER_GYM, 1
	warp_event 23, 17, PEWTER_MART, 1
	warp_event 13, 25, PEWTER_POKECENTER_1F, 1
	warp_event 7, 28, PEWTER_SNOOZE_SPEECH_HOUSE, 1
	warp_event 14, 7, PEWTER_MUSEUM, 1

	def_coord_events

	def_bg_events
	bg_event 13, 11, BGEVENT_READ, PewterMuseumSign
	bg_event 24, 17, BGEVENT_READ, PewterCityMartSign
	bg_event 10, 18, BGEVENT_READ, PewterGymSign
	bg_event 25, 23, BGEVENT_READ, PewterCitySign
	bg_event 14, 25, BGEVENT_READ, PewterCityPokecenterSign
	bg_event 19, 29, BGEVENT_READ, PewterCityWelcomeSign
	bg_event 33, 19, BGEVENT_READ, PewterCityMtMoonGiftShopSign

	def_object_events
	object_event 24, 25, SPRITE_TEACHER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, PewterCityGrampsScript, -1
	object_event 31, 19, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PewterCityBugCatcherScript, -1
	object_event 18, 11, SPRITE_GRAMPS, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, PAL_OW_BLUE, OBJECTTYPE_SCRIPT, 0, PewterCityMuseumVisitorScript, -1
