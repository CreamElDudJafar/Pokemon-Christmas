	object_const_def
	const PLAYERSNEIGHBORSHOUSE_COOLTRAINER_F

PlayersNeighborsHouse_MapScripts:
	def_scene_scripts

	def_callbacks

	jumptextfaceplayer PlayersNeighborsDaughterText

PlayersNeighborsHouseBookshelfScript:
	jumpstd MagazineBookshelfScript

PlayersNeighborsHouseRadioScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue PlayersNeighborsHouseRadioScript_NormalRadio
	checkevent EVENT_LISTENED_TO_INITIAL_RADIO
	iftrue PlayersNeighborsHouseRadioScript_AbbreviatedRadio
	playmusic MUSIC_POKEMON_TALK
	opentext
	writetext PlayerNeighborRadioText1
	pause 45
	writetext PlayerNeighborRadioText2
	pause 45
	writetext PlayerNeighborRadioText3
	pause 45
	musicfadeout MUSIC_NEW_BARK_TOWN, 16
	writetext PlayerNeighborRadioText4
	pause 45
	closetext
	setevent EVENT_LISTENED_TO_INITIAL_RADIO
	end

PlayersNeighborsHouseRadioScript_NormalRadio:
	jumpstd Radio1Script

PlayersNeighborsHouseRadioScript_AbbreviatedRadio:
	opentext
	writetext PlayerNeighborRadioText4
	pause 45
	closetext
	end

PlayersNeighborsDaughterText:
	text "I'm afraid it's a "
	line "bit too cold out "
	cont "to suit me. "

	para "I'm happy to stay"
	line "in here drinking a"
	cont "good cup of hot "
	cont "cocoa though. "

	para "Christmas time is "
	line "wonderful, don't "
	cont "you agree? "
	done

PlayerNeighborRadioText1:
	text "PROF.OAK'S #MON"
	line "TALK! Please tune"
	cont "in next time!"
	done

PlayerNeighborRadioText2:
	text "#MON CHANNEL!"
	done

PlayerNeighborRadioText3:
	text "This is DJ MARY,"
	line "your co-host!"
	done

PlayerNeighborRadioText4:
	text "#MON!"
	line "#MON CHANNEL…"
	done

PlayersNeighborsHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, NEW_BARK_TOWN, 3
	warp_event  3,  7, NEW_BARK_TOWN, 3

	def_coord_events

	def_bg_events
	bg_event 0, 0, BGEVENT_READ, PlayersNeighborsHouseBookshelfScript
	bg_event 1, 0, BGEVENT_READ, PlayersNeighborsHouseBookshelfScript
	bg_event  7,  1, BGEVENT_READ, PlayersNeighborsHouseRadioScript

	def_object_events
	object_event 2, 3, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, PlayersNeighborsHouseNeighborScript, -1

PlayersNeighborsHouseNeighborScript:
	faceplayer
	opentext
	checkevent EVENT_TURNED_OFF_SECURITY_CAMERAS
	iftrue PlayersNeighborsHouseGiveHotCocoaScript
	writetext PlayersNeighborsHouseDislikesColdText
	promptbutton
	verbosegiveitem HOT_COCOA, 1
	iffalse PlayersNeighborsHouseNoRoomScript
	writetext PlayersNeighborsHouseHotCocoaText
	setevent EVENT_TURNED_OFF_SECURITY_CAMERAS
	waitbutton
	closetext
	end

PlayersNeighborsHouseGiveHotCocoaScript:
	writetext PlayersNeighborsHouseHotCocoaText
	waitbutton
	closetext
	end

PlayersNeighborsHouseNoRoomScript:
	writetext PlayersNeighborsHouseNoRoomText
	waitbutton
	closetext
	end

PlayersNeighborsHouseDislikesColdText:
	text "I really don't"
	line "like the cold"
	cont "very much."

	para "I'm in here having"
	line "a cup of HOT COCOA"
	cont "to warm up."

	para "Here, I'll share"
	line "one with you!"
	done

PlayersNeighborsHouseHotCocoaText:
	text "HOT COCOA doesn't"
	line "only taste good,"

	para "it also heals a"
	line "#MON's HP!"

	para "Isn't that handy?"
	done

PlayersNeighborsHouseNoRoomText:
	text "Oh, I'm sorry."

	para "I guess you can't"
	line "carry this right"
	cont "now."
	done
