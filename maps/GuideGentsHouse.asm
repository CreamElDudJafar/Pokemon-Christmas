	object_const_def
	const GUIDEGENTSHOUSE_GRAMPS

GuideGentsHouse_MapScripts:
	def_scene_scripts

	def_callbacks

	jumptextfaceplayer GuideGentsHouseGuideGentText

GuideGentsHouseBookshelf:
	jumpstd MagazineBookshelfScript

GuideGentsHouseGuideGentText:
	text "When I was a wee"
	line "lad, I was a hot-"
	cont "shot trainer!"

	para "Here's a word of"
	line "advice: Catch lots"
	cont "of #MON!"

	para "Treat them all"
	line "with kindness!"
	done

GuideGentsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, CHERRYGROVE_CITY, 4
	warp_event  3,  7, CHERRYGROVE_CITY, 4

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, GuideGentsHouseBookshelf
	bg_event  1,  1, BGEVENT_READ, GuideGentsHouseBookshelf

	def_object_events
	object_event 2, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GuideGentsHouseGuideGentScript, -1

GuideGentsHouseGuideGentScript:
	faceplayer
	opentext
	checkevent EVENT_GUIDE_GENT_VISIBLE_IN_CHERRYGROVE
	iffalse GuideGentsHouseExplainMapCardScript
	writetext GuideGentsHouseGuideGentIntroductionText
	setflag ENGINE_MAP_CARD
	clearevent EVENT_GUIDE_GENT_VISIBLE_IN_CHERRYGROVE
	waitbutton
	closetext
	end

	waitbutton
	closetext
	end

GuideGentsHouseExplainMapCardScript:
	writetext GuideGentsHouseMapCardAdviceText
	waitbutton
	closetext
	end

GuideGentsHouseGuideGentIntroductionText:
	text "Hello!"
	line "I am the GUIDE"
	cont "GENT!"

	para "With the weather"
	line "like it is, I'm"
	cont "stuck indoors."

	para "As a gift, here is"
	line "a MAP CARD!@"
	sound_item
	text_start
	done

GuideGentsHouseMapCardReceivedText:
	text "CARD!"
	done

GuideGentsHouseMapCardAdviceText:
	text "That MAP CARD puts"
	line "a map of JOHTO on"
	cont "your #GEAR!"
	done
