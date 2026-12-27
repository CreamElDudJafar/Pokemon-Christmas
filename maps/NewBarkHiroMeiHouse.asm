NewBarkHiroMeiHouse_MapScripts:
	def_scene_scripts

	def_callbacks

NewBarkHiroMeiHouseTeacherScript:
	jumptextfaceplayer NewBarkHiroMeiHouseTeacherText

NewBarkHiroMeiHouseRhydonScript:
	opentext
	writetext NewBarkHiroMeiHouseRhydonText
	cry RHYDON
	waitbutton
	closetext
	end

NewBarkHiroMeiHouseBookshelf: ; unreferenced
	jumpstd PictureBookshelfScript

NewBarkHiroMeiHouseReloadHouseScript:
	newloadmap MAPSETUP_FALL & $f
	end

NewBarkHiroMeiHouseTeacherText:
	text "I don't know why"
	line "you kids picked"
	cont "the holidays to"
	cont "go adventuring. "

	para "Stay safe! "
	done

NewBarkHiroMeiHouseRhydonText:
	text "RHYDON: Gugooh!"
	done

NewBarkHiroMeiHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 2, 7, NEW_BARK_TOWN, 5
	warp_event 3, 7, NEW_BARK_TOWN, 5

	def_coord_events

	def_bg_events
	bg_event 1, 0, BGEVENT_READ, NewBarkHiroMeiHouseReloadHouseScript
	bg_event 0, 0, BGEVENT_READ, NewBarkHiroMeiHouseReloadHouseScript

	def_object_events
	object_event 2, 3, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, NewBarkHiroMeiHouseTeacherScript, -1
	object_event 5, 4, SPRITE_NEIGHBOR, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_SCRIPT, 0, NewBarkHiroMeiHouseMeiScript, EVENT_RIVAL_NEW_BARK_TOWN

NewBarkHiroMeiHouseMeiScript:
	faceplayer
	opentext
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue NewBarkHiroMeiHouseHiroScript
	writetext NewBarkHiroMeiHouseMeiGreetingText
	waitbutton
	closetext
	end

NewBarkHiroMeiHouseHiroScript:
	writetext NewBarkHiroMeiHouseHiroGreetingText
	waitbutton
	closetext
	end

NewBarkHiroMeiHouseMeiGreetingText:
	text "MEI: Hey, <PLAYER>!"

	para "Mom said I can be"
	line "a COORDINATOR, so"

	para "I'll be leaving"
	line "soon."

	para "I hope we run into"
	line "each other out"
	cont "there!"

	para "Good luck <PLAYER>!"
	done

NewBarkHiroMeiHouseHiroGreetingText:
	text "HIRO: Oh, hey"
	line "<PLAYER>!"

	para "Mom agreed to let"
	line "me become a"
	cont "#MON BREEDER!"

	para "I'll be leaving"
	line "once I get my"
	cont "stuff packed."

	para "I'll see ya around"
	line "I hope!"
	done
