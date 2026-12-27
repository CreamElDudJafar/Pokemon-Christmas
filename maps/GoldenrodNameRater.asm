GoldenrodNameRater_MapScripts:
	def_scene_scripts

	def_callbacks

GoldenrodNameRaterHeadbuttGuyScript:
	farsjump IlexForestHeadbuttGuyScript

	waitbutton
	closetext
	end

GoldenrodNameRaterBookshelf:
	jumpstd DifficultBookshelfScript

GoldenrodNameRaterRadio:
	jumpstd Radio2Script

UnusedSweetHoneyText:
	text "My #MON is an"
	line "expert at collect-"
	cont "ing SWEET HONEY."

	para "I'll share some"
	line "with you."
	done

UnusedSweetHoneyBagFullText:
	text "I want to give you"
	line "some SWEET HONEY,"

	para "but you have no"
	line "room for it."
	done

UnusedSweetHoneyGiveText:
	text "Here you go! Have"
	line "some SWEET HONEY!"
	done

UnusedGotSweetHoneyText:
	text "<PLAYER> received"
	line "SWEET HONEY."
	done

UnusedSweetHoneyAfterText1:
	text "My little brother"
	line "takes SWEET HONEY"

	para "and goes somewhere"
	line "with it."

	para "I wonder what he's"
	line "up to?"
	done

UnusedSweetHoneyAfterText2:
	text "Did you put SWEET"
	line "HONEY on a tree?"

	para "What happened to"
	line "it?"
	done

UnusedSweetHoneyAfterText3:
	text "Did you put SWEET"
	line "HONEY on a tree?"

	para "It takes about a"
	line "day for #MON to"
	cont "be drawn to it."
	done

UnusedSweetHoneyButterfreeText:
	text "BUTTERFREE: Freeh!"
	done

GoldenrodNameRater_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 9
	warp_event  3,  7, GOLDENROD_CITY, 9

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, GoldenrodNameRaterBookshelf
	bg_event  1,  1, BGEVENT_READ, GoldenrodNameRaterBookshelf
	bg_event  7,  1, BGEVENT_READ, GoldenrodNameRaterRadio

	def_object_events
	object_event 2, 4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 2, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodNameRaterHeadbuttGuyScript, -1
