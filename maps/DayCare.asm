	object_const_def
	const DAYCARE_GRAMPS
	const DAYCARE_GRANNY

DayCare_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, DayCareEggCheckCallback

DayCareEggCheckCallback:
	checkflag ENGINE_DAY_CARE_MAN_HAS_EGG
	iftrue DayCareEggCheckCallback_PutDayCareManOutside
	clearevent EVENT_DAY_CARE_MAN_IN_DAY_CARE
	setevent EVENT_DAY_CARE_MAN_ON_ROUTE_34
	endcallback

DayCareEggCheckCallback_PutDayCareManOutside:
	setevent EVENT_DAY_CARE_MAN_IN_DAY_CARE
	clearevent EVENT_DAY_CARE_MAN_ON_ROUTE_34
	endcallback

	faceplayer
	opentext
	special DayCareMan
	waitbutton
	closetext
	end
	faceplayer
	opentext
	checkflag ENGINE_DAY_CARE_MAN_HAS_EGG
	iftrue DayCareGrampsScript
	special DayCareLady
	waitbutton
	closetext
	end

DayCareGrampsScript:
	writetext Text_GrampsLookingForYou
	waitbutton
	closetext
	end

DayCareBookshelf:
	jumpstd DifficultBookshelfScript

Text_GrampsLookingForYou:
	text "Gramps was looking"
	line "for you."
	done

DayCare_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  5, ROUTE_34, 3
	warp_event  0,  6, ROUTE_34, 4
	warp_event  2,  7, ROUTE_34, 5
	warp_event  3,  7, ROUTE_34, 5

	def_coord_events

	def_bg_events
	bg_event 0, 0, BGEVENT_READ, DayCareBookshelf
	bg_event 1, 0, BGEVENT_READ, DayCareBookshelf

	def_object_events
	object_event 2, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DayCareEggOfferScript, EVENT_DAY_CARE_MAN_IN_DAY_CARE
	object_event 5, 3, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, DayCareEggCheckScript, -1

DayCareEggOfferScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM08_ROCK_SMASH
	iffalse DayCareGiveEggScript
	special DayCareMan
	waitbutton
	closetext
	end

DayCareGiveEggScript:
	writetext DayCareFoundEggText
	promptbutton
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, DayCarePartyFullScript
	giveegg TOGEPI, 5
	closetext
	setevent EVENT_GOT_TM08_ROCK_SMASH
	end

DayCarePartyFullScript:
	writetext DayCareNoRoomForEggText
	waitbutton
	closetext
	end

DayCareFoundEggText:
	text "We were raising"
	line "some #MON and"

	para "we were shocked to"
	line "find an EGG!"

	para "The trainer didn't"
	line "want it, but you"
	cont "can have it!"

	para "<PLAYER> received"
	line "an EGG!@"
	sound_dex_fanfare_50_79
	text_start
	done

DayCareNoRoomForEggText:
	text "You have no room"
	line "for this!"
	done

DayCareEggCheckScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM08_ROCK_SMASH
	iffalse DayCareGiveEggScript
	checkflag ENGINE_DAY_CARE_MAN_HAS_EGG
	iftrue DayCareGrampsScript
	special DayCareLady
	waitbutton
	closetext
	end
