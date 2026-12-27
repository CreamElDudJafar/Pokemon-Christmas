CeladonMansion1F_MapScripts:
	def_scene_scripts

	def_callbacks

	jumptextfaceplayer CeladonMansionManagerText

CeladonMansion1FMeowthScript:
	opentext
	writetext CeladonMansion1FMeowthText
	cry MAGCARGO
	waitbutton
	closetext
	end

CeladonMansion1FClefairyScript:
	opentext
	writetext CeladonMansion1FClefairyText
	cry DONPHAN
	waitbutton
	closetext
	end

CeladonMansion1FNidoranFScript:
	opentext
	writetext CeladonMansion1FNidoranFText
	cry SLUGMA
	waitbutton
	closetext
	end

CeladonMansionManagersSuiteSign:
	jumptext CeladonMansionManagersSuiteSignText

CeladonMansion1FPictureBookshelfScript:
	jumpstd PictureBookshelfScript

CeladonMansionManagerText:
	text "FLANNERY: Hey"
	line "there!"

	para "I'm taking a break"
	line "from being a GYM"
	cont "LEADER to visit"
	cont "KANTO."

	para "It's nice!"
	done

CeladonMansion1FMeowthText:
	text "MAG: CARGOOO!"
	done

CeladonMansion1FClefairyText:
	text "TORKOAL: TORRR-"
	line "KOAL!"
	done

CeladonMansion1FNidoranFText:
	text "MEG: SLUGMA!"
	line "SLUG! "
	done

CeladonMansionManagersSuiteSignText:
	text "CELADON MANSION -"
	line "1F VIP SUITE "
	done

CeladonMansion1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 4, 11, CELADON_CITY, 2
	warp_event 5, 11, CELADON_CITY, 2
	warp_event 3, 0, CELADON_CITY, 4
	warp_event  0,  0, CELADON_MANSION_2F, 1
	warp_event  7,  0, CELADON_MANSION_2F, 4

	def_coord_events

	def_bg_events
	bg_event 5, 9, BGEVENT_READ, CeladonMansionManagersSuiteSign
	bg_event 5, 0, BGEVENT_READ, CeladonMansion1FPictureBookshelfScript
	bg_event 5, 2, BGEVENT_READ, CeladonMansion1FPictureBookshelfScript

	def_object_events
	object_event 2, 6, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonMansion1FManagerScript, -1
	object_event 1, 5, SPRITE_GRIMER, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonMansion1FMeowthScript, -1
	object_event 3, 4, SPRITE_SQUIRTLE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonMansion1FClefairyScript, -1
	object_event 4, 4, SPRITE_GRIMER, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonMansion1FNidoranFScript, -1

CeladonMansion1FManagerScript:
	faceplayer
	opentext
	writetext CeladonMansionManagerText
	waitbutton
	closetext
	end

CeladonMansion1FFlanneryDressText:
	text "FLANNERY: Aww, you"
	line "make a cute girl!"

	para "Hehe!"

	para "<PLAYER>: …"
	done
