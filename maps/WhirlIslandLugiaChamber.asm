	object_const_def
	const WHIRLISLANDLUGIACHAMBER_CAL

WhirlIslandLugiaChamber_MapScripts:
WhirlIslandLugiaChamber_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 5, 5, SILVER_CAVE_ROOM_3, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 8, 9, SPRITE_CAL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, WhirlIslandLugiaChamberBrickTownPathScript, EVENT_GOLDENROD_WATER_DOJO_FULL_RESTORE

WhirlIslandLugiaChamberBrickTownPathScript:
	faceplayer
	opentext
	writetext WhirlIslandLugiaChamberBrickTownBlockedText
	waitbutton
	closetext
	winlosstext WhirlIslandLugiaChamberMistStoneText, WhirlIslandLugiaChamberLostBattleText
	loadtrainer LEAF, LEAF1
	startbattle
	reloadmapafterbattle
	opentext
	writetext WhirlIslandLugiaChamberJourneyContinuesText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear WHIRLISLANDLUGIACHAMBER_CAL
	setevent EVENT_GOLDENROD_WATER_DOJO_FULL_RESTORE
	pause 15
	special FadeInFromBlack
	pause 30
	special HealParty
	reanchormap 0
	credits

	end

WhirlIslandLugiaChamberBrickTownBlockedText:
	text "Looks like I can't"
	line "get to BRICK TOWN"

	para "because of all the"
	line "boulders."
	done

WhirlIslandLugiaChamberMistStoneText:
	text "If I had a MIST"
	line "STONE to use, I"

	para "probably would"
	line "have won!"
	done

WhirlIslandLugiaChamberLostBattleText:
	text "Well, that's how"
	line "it goes sometimes."
	done

WhirlIslandLugiaChamberJourneyContinuesText:
	text "The journey is"
	line "never really over."

	para "Always new places"
	line "to explore!"
	done
