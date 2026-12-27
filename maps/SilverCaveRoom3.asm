	object_const_def
	const SILVERCAVEROOM3_MONSTER

SilverCaveRoom3_MapScripts:
	def_scene_scripts

	def_callbacks

SilverCaveMewtwoScript:
	cry MEWTWO
	faceplayer
	opentext
	writetext SilverCaveMewtwoText
	waitbutton
	closetext
	setlasttalked -1
	loadvar VAR_BATTLETYPE, BATTLETYPE_ROAMING
	loadwildmon MEWTWO, 70
	startbattle
	reloadmapafterbattle
	disappear SILVERCAVEROOM3_MONSTER
	end

SilverCaveMewtwoText:
	text "MEWTWO: Mew!"
	done

	text "…"
	done
	text "…"
	line "…"
	done

	itemball MAX_REVIVE
	itemball FULL_RESTORE

SilverCaveRoom3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 9, 33, CERULEAN_CITY, 2
	warp_event 11, 7, WHIRL_ISLAND_LUGIA_CHAMBER, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 11, 7, SPRITE_MONSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, SilverCaveMewtwoScript, EVENT_SILVER_CAVE_MEWTWO
