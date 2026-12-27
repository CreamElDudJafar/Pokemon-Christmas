Route5CleanseTagHouse_MapScripts:
	def_scene_scripts

	def_callbacks

Route5CleanseTagHouseGrannyScript:
	opentext
	pokemart MARTTYPE_STANDARD, MART_CHERRYGROVE
	closetext
	end

	done
	writetext Route5CleanseTagHouseGrannyText1
	promptbutton
	verbosegiveitem CLEANSE_TAG
	iffalse Route5CleanseTagHouseGrannyScript_NoRoom
	setevent EVENT_GOT_CLEANSE_TAG
	writetext Route5CleanseTagHouseGrannyText2
	waitbutton

Route5CleanseTagHouseGrannyScript_NoRoom:
	closetext
	end
	jumptextfaceplayer Route5CleanseTagHouseTeacherText

HouseForSaleBookshelf:
	jumpstd DifficultBookshelfScript

Route5CleanseTagHouseGrannyText1:
	text "Eeyaaaah!"

	para "I sense a sinister"
	line "shadow hovering"
	cont "over you."

	para "Take this to ward"
	line "it off!"
	done

Route5CleanseTagHouseGrannyText2:
	text "You were in mortal"
	line "danger, but you"
	cont "are protected now."
	done

Route5CleanseTagHouseTeacherText:
	text "My Grandma is into"
	line "warding off what"

	para "she believes to be"
	line "evil spirits."

	para "I'm sorry that she"
	line "startled you."
	done

Route5CleanseTagHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 3, 7, ROUTE_3, 2
	warp_event 4, 7, ROUTE_3, 2

	def_coord_events

	def_bg_events
	bg_event 2, 0, BGEVENT_READ, HouseForSaleBookshelf
	bg_event 10, 2, BGEVENT_READ, HouseForSaleBookshelf

	def_object_events
	object_event 3, 1, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route5CleanseTagHouseGrannyScript, -1
	object_event 8, 4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route5CleanseTagHouseHealPartyScript, -1

Route5CleanseTagHouseHealPartyScript:
	faceplayer
	opentext
	writetext Route5CleanseTagHousePokemonTiredText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	playmusic MUSIC_HEAL
	special HealParty
	pause 60
	special FadeInFromBlack
	special RestartMapMusic
	opentext
	writetext Route5CleanseTagHousePokemonHealedText
	waitbutton
	closetext
	end

Route5CleanseTagHousePokemonTiredText:
	text "Your #MON look"
	line "a little tired."

	para "You should rest"
	line "them a while."
	done

Route5CleanseTagHousePokemonHealedText:
	text "There!"

	para "Your #MON are"
	line "looking good!"

	para "Keep at it!"
	done
