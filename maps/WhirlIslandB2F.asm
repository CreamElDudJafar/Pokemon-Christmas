	object_const_def
	const WHIRLISLANDB2F_POKE_BALL1
	const WHIRLISLANDB2F_FISHER
	const WHIRLISLANDB2F_POKE_BALL3

WhirlIslandB2F_MapScripts:
	def_scene_scripts

	def_callbacks

WhirlIslandB2FFullRestore:
	itemball FULL_RESTORE
	itemball MAX_REVIVE

WhirlIslandB2FMaxElixer:
	itemball MAX_ELIXER

WhirlIslandB2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 13, 2, DIGLETTS_CAVE, 9
	warp_event 2, 5, DIGLETTS_CAVE, 9
	warp_event 2, 0, DIGLETTS_CAVE, 9
	warp_event 47, 2, DIGLETTS_CAVE, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event 45, 4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, WhirlIslandB2FFullRestore, EVENT_WHIRL_ISLAND_B2F_FULL_RESTORE
	object_event 19, 1, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, WhirlIslandB2FHikerNoland, -1
	object_event 4, 3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, WhirlIslandB2FMaxElixer, EVENT_WHIRL_ISLAND_B2F_MAX_ELIXER

	checkevent EVENT_FOUGHT_LUGIA
	iftrue WhirlIslandLugiaChamberLugiaCallback_NoAppear
	checkitem RAINBOW_WING
	iftrue WhirlIslandLugiaChamberLugiaCallback_Appear
	sjump WhirlIslandLugiaChamberLugiaCallback_NoAppear

WhirlIslandLugiaChamberLugiaCallback_Appear:
	appear WHIRLISLANDB2F_POKE_BALL1
	endcallback

WhirlIslandLugiaChamberLugiaCallback_NoAppear:
	disappear WHIRLISLANDB2F_POKE_BALL1
	endcallback
	faceplayer
	opentext
	writetext LugiaText
	cry LUGIA
	pause 15
	closetext
	setevent EVENT_FOUGHT_LUGIA
	checkver
	iftrue Lugia_Silver
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCEITEM
	loadwildmon LUGIA, 70
	startbattle
	disappear WHIRLISLANDB2F_POKE_BALL1
	reloadmapafterbattle
	end

Lugia_Silver:
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCEITEM
	loadwildmon LUGIA, 40
	startbattle
	disappear WHIRLISLANDB2F_POKE_BALL1
	reloadmapafterbattle
	end

LugiaText:
	text "Gyaaas!"
	done

WhirlIslandB2FHikerNoland:
	trainer HIKER, NOLAND, EVENT_WHIRL_ISLAND_B2F_MAX_REVIVE, WhirlIslandB2FHikerNolandSeenText, WhirlIslandB2FHikerNolandBeatenText, 0, WhirlIslandB2FHikerNolandScript

WhirlIslandB2FHikerNolandSeenText:
	text "ROUND AND ROUND!"

	para "What comes around"
	line "goes around!"
	done

WhirlIslandB2FHikerNolandBeatenText:
	text "I tell ya why!"
	line "DIG."
	done

WhirlIslandB2FDigWorksText:
	text "TM28! It works,"
	line "fool!"
	done

WhirlIslandB2FHikerNolandScript:
	jumptextfaceplayer WhirlIslandB2FDigWorksText
