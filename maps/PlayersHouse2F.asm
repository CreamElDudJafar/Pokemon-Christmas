PlayersHouse2FInitializeRoomCallback:
	special ToggleDecorationsVisibility
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8
	checkevent EVENT_INITIALIZED_EVENTS
	iftrue PlayersHouse2FInitializeRoomCallback_SkipInitialization
	jumpstd InitializeEventsScript

	endcallback

PlayersHouse2FInitializeRoomCallback_SkipInitialization:
	endcallback

	special ToggleMaptileDecorations
	endcallback

PlayersHouseRadioScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue PlayersHouseRadioScript_NormalRadio
	checkevent EVENT_LISTENED_TO_INITIAL_RADIO
	iftrue PlayersHouseRadioScript_AbbreviatedRadio
	playmusic MUSIC_POKEMON_TALK
	opentext
	writetext PlayersRadioText1
	pause 45
	writetext PlayersRadioText2
	pause 45
	writetext PlayersRadioText3
	pause 45
	musicfadeout MUSIC_NEW_BARK_TOWN, 16
	writetext PlayersRadioText4
	pause 45
	closetext
	setevent EVENT_LISTENED_TO_INITIAL_RADIO
	end

PlayersHouseRadioScript_NormalRadio:
	jumpstd Radio1Script

PlayersHouseRadioScript_AbbreviatedRadio:
	opentext
	writetext PlayersRadioText4
	pause 45
	closetext
	end

	jumpstd PictureBookshelfScript

PlayersHousePCScript:
	opentext
	special PlayersHousePC
	iftrue PlayersHousePCScript_Warp
	closetext
	end

PlayersHousePCScript_Warp:
	warp NONE, 0, 0
	end

PlayersHousePosterScript:
	conditional_event EVENT_PLAYERS_ROOM_POSTER, .Script

.Script:
	describedecoration DECODESC_POSTER

PlayersHouseDoll1Script:
	describedecoration 1

PlayersHouseDoll2Script:
	describedecoration 2

PlayersHouseBigDollScript:
	describedecoration 3

PlayersHouseGameConsoleScript:
	describedecoration 4

PlayersRadioText1:
	text "PROF.OAK'S #MON"
	line "TALK! Please tune"
	cont "in next time!"
	done

PlayersRadioText2:
	text "#MON CHANNEL!"
	done

PlayersRadioText3:
	text "This is DJ MARY,"
	line "your co-host!"
	done

PlayersRadioText4:
	text "#MON!"
	line "#MON CHANNEL…"
	done

PlayersHouse2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  0, PLAYERS_HOUSE_1F, 3

	def_coord_events

	def_bg_events
	bg_event 0, 1, BGEVENT_READ, PlayersHousePCScript
	bg_event 5, 1, BGEVENT_READ, PlayersHouseRadioScript
	bg_event 2, 1, BGEVENT_READ, PlayersHouse2FDresserScript
	bg_event 3, 2, BGEVENT_READ, PlayersHouse2FGameCubeScript

	def_object_events
	object_event 12, 10, SPRITE_CONSOLE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouseGameConsoleScript, EVENT_PLAYERS_HOUSE_2F_CONSOLE
	object_event  4,  4, SPRITE_DOLL_1, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouseDoll1Script, EVENT_PLAYERS_HOUSE_2F_DOLL_1
	object_event  5,  4, SPRITE_DOLL_2, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouseDoll2Script, EVENT_PLAYERS_HOUSE_2F_DOLL_2
	object_event 12, 10, SPRITE_BIG_DOLL, SPRITEMOVEDATA_BIGDOLL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouseBigDollScript, EVENT_PLAYERS_HOUSE_2F_BIG_DOLL

PlayersHouse2FDresserScript:
	opentext
	writetext PlayersHouse2FDresserText
	waitbutton
	closetext
	end

PlayersHouse2FDresserText:
	text "This dresser is"
	line "full of <PLAYER>'s"

	cont "clothes and stuff."
	done

PlayersHouse2FBookshelfText:
	text "nime DVDs,"
	line "Players' Guides,"
	cont "etc."
	done

PlayersHouse2F_MapScripts:
	def_scene_scripts
	scene_script PlayersHouse2FSignOutOfPCScript, SCENE_PLAYERSHOUSE2F_SIGN_OUT_OF_PC
	scene_script PlayersHouse2FNoopScript, SCENE_PLAYERSHOUSE2F_NOOP

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PlayersHouse2FInitializeRoomCallback

PlayersHouse2FNoopScript:
	end

PlayersHouse2FSignOutOfPCScript:
	turnobject PLAYER, UP
	opentext
	writetext PlayersHouse2FSignedOutText
	waitbutton
	setflag ENGINE_PHONE_CARD
	setflag ENGINE_POKEGEAR
	special SetDayOfWeek
	addcellnum PHONE_MOM
	writetext PlayersHouse2FPutOnPackText
	waitbutton
	closetext
	loadmem wNumPCItems, 1
	loadmem wPCItems, POTION
	loadmem wPCItems + 1, 1
	loadmem wPCItems + 2, -1
	setscene SCENE_PLAYERSHOUSE2F_NOOP
	end

PlayersHouse2FSignedOutText:
	text "<PLAYER> signed out"
	line "of PSO."

	para "MOM: -shouting-"
	line "<PLAYER>! DON'T"
	cont "FORGET!"

	para "YOU'RE SUPPOSED TO"
	line "MEET PROF. ELM"
	cont "TODAY!"

	para "<PLAYER>: THANKS"
	line "FOR REMINDING ME!"

	para "BE READY IN A"
	line "MINUTE!"

	para "<PLAYER> picked up"
	line "the #GEAR."

	para "Oh, the day isn't"
	line "set."
	done

PlayersHouse2FPutOnPackText:
	text "<PLAYER> put on the"
	line "PACK and was ready"
	cont "to go."
	done

PlayersHouse2FGameCubeScript:
	jumptext PlayersHouse2FGameCubeText

PlayersHouse2FGameCubeText:
	text "It's a NINTENDO"
	line "GAMECUBE."

	para "PHANTASY STAR"
	line "ONLINE EPISODE"
	cont "I & II is in the"
	cont "disk tray."
	done
