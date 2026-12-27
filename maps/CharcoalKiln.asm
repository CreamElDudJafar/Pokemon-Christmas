	object_const_def
	const CHARCOALKILN_BLACK_BELT
	const CHARCOALKILN_YOUNGSTER
	const CHARCOALKILN_MOLTRES

CharcoalKiln_MapScripts:
	def_scene_scripts

	def_callbacks

CharcoalKilnBoss:
	faceplayer
	opentext
	checkevent EVENT_GOT_HM01_CUT
	iftrue CharcoalKilnBoss_GotCut
	checkevent EVENT_CLEARED_SLOWPOKE_WELL
	iftrue CharcoalKilnBoss_SavedSlowpoke
	writetext CharcoalKilnBossText1
	waitbutton
	closetext
	end

CharcoalKilnBoss_SavedSlowpoke:
	writetext CharcoalKilnBoss_SavedSlowpokeText
	waitbutton
	closetext
	end

CharcoalKilnBoss_GotCut:
	writetext CharcoalKilnBossText3
	waitbutton
	closetext
	end

CharcoalKilnApprentice:
	faceplayer
	opentext
	checkevent EVENT_GOT_CHARCOAL_IN_CHARCOAL_KILN
	iftrue CharcoalKilnApprentice_YoureTheCoolest
	checkevent EVENT_GOT_HM01_CUT
	iftrue CharcoalKilnApprentice_Thanks
	writetext CharcoalKilnTooColdOutsideText
	waitbutton
	closetext
	end

CharcoalKilnApprentice_Thanks:
	writetext CharcoalKilnApprenticeText2
	promptbutton
	verbosegiveitem CHARCOAL, 1
	iffalse CharcoalKilnApprentice_Done
	setevent EVENT_GOT_CHARCOAL_IN_CHARCOAL_KILN
	closetext
	end

CharcoalKilnApprentice_YoureTheCoolest:
	writetext CharcoalKilnApprenticeText3
	waitbutton

CharcoalKilnApprentice_Done:
	closetext
	end

CharcoalKilnFarfetchd:
	faceplayer
	opentext
	writetext FarfetchdText
	cry FARFETCH_D
	waitbutton
	closetext
	end

CharcoalKilnBookshelf:
	jumpstd MagazineBookshelfScript

CharcoalKilnRadioScript:
	jumpstd Radio2Script

CharcoalKilnBossText1:
	text "What's that guy in"
	line "black doing by the"
	cont "cave?"

	para "I don't like the"
	line "look of him."

	para "I bet he's up to"
	line "no good, somehow."

	para "You might wanna"
	line "look into it."
	done

CharcoalKilnBoss_SavedSlowpokeText:
	text "Wow… "

	para "They were stealing"
	line "from the DELIBIRD?"

	para "That's terrible! "

	para "I can't believe   "
	line "someone would want"
	cont "to pull that mess."
	done

CharcoalKilnBossText3:
	text "You chased off"
	line "TEAM ROCKET? "

	para "That's legit! "

	para "That kind of skill"
	line "is Legen-"

	para "…wait for it…"

	para "…wait for it…"

	para "-dary! "
	done

CharcoalKilnTooColdOutsideText:
	text "Man, it's too"
	line "cold out for me."

	para "I don't want to go"
	line "cut firewood"
	cont "today…"
	done

CharcoalKilnApprenticeText2:
	text "Hey dude! "
	line "Happy Christmas! "

	para "This is CHARCOAL "
	line "that I made.  "

	para "Fire-type #MON "
	line "would be happy to "
	cont "hold that. "
	done

CharcoalKilnApprenticeText3:
	text "FARFETCH'D doesn't"
	line "like CUTTING in"
	cont "the cold."

	para "And winter is when"
	line "we sell the most."
	done

FarfetchdText:
	text "FARFETCH'D: Kwaa!"
	done

CharcoalKiln_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, AZALEA_TOWN, 2
	warp_event  3,  7, AZALEA_TOWN, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, CharcoalKilnBookshelf
	bg_event  1,  1, BGEVENT_READ, CharcoalKilnBookshelf
	bg_event 7, 1, BGEVENT_READ, CharcoalKilnRadioScript

	def_object_events
	object_event  2,  3, SPRITE_BLACK_BELT, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CharcoalKilnBoss, EVENT_CHARCOAL_KILN_BOSS
	object_event  5,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CharcoalKilnApprentice, EVENT_CHARCOAL_KILN_APPRENTICE
	object_event  5,  6, SPRITE_MOLTRES, SPRITEMOVEDATA_POKEMON, 2, 2, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, CharcoalKilnFarfetchd, EVENT_CHARCOAL_KILN_FARFETCH_D
