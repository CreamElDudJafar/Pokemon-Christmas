TeamRocketBaseB2F_MapScripts:
TeamRocketBaseB2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 11, 13, TEAM_ROCKET_BASE_B3F, 5
	warp_event 12, 13, TEAM_ROCKET_BASE_B3F, 6
	warp_event 12, 3, TEAM_ROCKET_BASE_B3F, 3

	def_coord_events

	def_bg_events
	bg_event 11, 5, BGEVENT_READ, TeamRocketBaseB2FSafariZoneGateSignScript

	def_object_events
	object_event 5, 11, SPRITE_LASS, SPRITEMOVEDATA_00, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB2FBallMerchantScript, -1
	object_event 18, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB2FItemMerchantScript, -1
	object_event 17, 7, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB2FSafariVisitorScript, -1
	object_event 6, 7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB2FPokemonVarietyScript, -1
	object_event 9, 10, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB2FSafariZoneYoungsterScript, -1
	object_event 18, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB2FSafariRulesScript, -1
	object_event 13, 8, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TeamRocketBaseB2FSafariZoneFanScript, -1

TeamRocketBaseB2FBallMerchantScript:
	faceplayer
	opentext
	pokemart MARTTYPE_STANDARD, MART_MT_MOON
	closetext
	end

TeamRocketBaseB2FItemMerchantScript:
	faceplayer
	opentext
	pokemart MARTTYPE_STANDARD, MART_FUCHSIA
	closetext
	end

TeamRocketBaseB2FSafariRulesScript:
	jumptextfaceplayer TeamRocketBaseB2FSafariRulesText

TeamRocketBaseB2FSafariZoneFanScript:
	jumptextfaceplayer TeamRocketBaseB2FSafariZoneFanText

TeamRocketBaseB2FSafariZoneYoungsterScript:
	jumptextfaceplayer TeamRocketBaseB2FSafariZoneYoungsterText

TeamRocketBaseB2FPokemonVarietyScript:
	jumptextfaceplayer TeamRocketBaseB2FPokemonVarietyText

TeamRocketBaseB2FSafariVisitorScript:
	jumptextfaceplayer TeamRocketBaseB2FSafariVisitorText

TeamRocketBaseB2FSafariZoneGateSignScript:
	jumptext TeamRocketBaseB2FSafariZoneGateSignText

TeamRocketBaseB2FSafariRulesText:
	text "I'm glad they are"
	line "only using the one"
	cont "zone right now."

	para "Moving those all"
	line "around was tiring."
	done

TeamRocketBaseB2FSafariZoneFanText:
	text "The SAFARI ZONE is"
	line "great!"

	para "I just kept going"
	line "after #MON!"

	para "That made my"
	line "JIGGLYPUFF upset"
	cont "though."
	done

TeamRocketBaseB2FSafariZoneYoungsterText:
	text "SAFARI ZONE…"

	para "It makes me feel"
	line "like I'm in a"
	cont "foreign country."

	para "It brings up a"
	line "strange feeling."
	done

TeamRocketBaseB2FPokemonVarietyText:
	text "There are many"
	line "#MON to choose"
	cont "from, but nothing"
	cont "beats the cuteness"
	cont "of SLOWPOKE."

	para "People often say"
	line "that I look like"
	cont "one!"
	done

TeamRocketBaseB2FSafariVisitorText:
	text "I came here to try"
	line "out the new FRIEND"
	cont "SAFARI."

	para "It's pretty neat!"
	done

TeamRocketBaseB2FSafariZoneGateSignText:
	text "SAFARI ZONE GATE"
	done
