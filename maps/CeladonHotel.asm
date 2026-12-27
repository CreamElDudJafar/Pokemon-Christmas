CeladonHotel_MapScripts:
	def_scene_scripts

	def_callbacks

CeladonHotel_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 5, 7, CELADON_CITY, 3
	warp_event 6, 7, CELADON_CITY, 3

	def_coord_events

	def_bg_events
	bg_event 15, 3, BGEVENT_UP, CeladonHotelPCScript
	bg_event 3, 0, BGEVENT_READ, CeladonHotelGuestsOnlyScript
	bg_event 4, 0, BGEVENT_READ, CeladonHotelGuestsOnlyScript

	def_object_events
	object_event 1, 2, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonHotelHumansOnlyScript, -1
	object_event 8, 3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_GREEN, OBJECTTYPE_SCRIPT, 0, CeladonHotelOverheardJokeScript, -1
	object_event 11, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonHotelWooperJokeScript, -1

CeladonHotelHumansOnlyText:
	text "#MON? No, this"
	line "is a hotel for"
	cont "people."

	para "Sorry, we're full"
	line "up."
	done

CeladonHotelOverheardJokeText:
	text "And then she said,"
	line "'No! But I've got"
	cont "KRABBYs!'"
	done

CeladonHotelWooperJokeText:
	text "WOOPER? But I"
	line "barely know her!"
	done

CeladonHotelGuestsOnlyText:
	text "Only guests are"
	line "permitted past"
	cont "here."
	done

CeladonHotelHumansOnlyScript:
	jumptextfaceplayer CeladonHotelHumansOnlyText

CeladonHotelOverheardJokeScript:
	jumptextfaceplayer CeladonHotelOverheardJokeText

CeladonHotelWooperJokeScript:
	jumptextfaceplayer CeladonHotelWooperJokeText

CeladonHotelGuestsOnlyScript:
	jumptext CeladonHotelGuestsOnlyText

CeladonHotelPCScript:
	opentext
	special PokemonCenterPC
	closetext
	end
