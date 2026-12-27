DEF SILVERCAVEOUTSIDE_EGG_PRICE EQU 5000

SilverCaveOutsidePokecenterSignScript:
	jumpstd PokecenterSignScript

SilverCaveOutsideRestHouseSignScript:
	jumptext SilverCaveOutsideRestHouseSignText

SilverCaveOutsideHiddenFullRestore:
	hiddenitem FULL_RESTORE, EVENT_SILVER_CAVE_OUTSIDE_HIDDEN_FULL_RESTORE

MtSilverSignText:
	text "MT.SILVER"
	done

SilverCaveOutsideRestHouseSignText:
	text "REST HOUSE"
	done

SilverCaveOutside_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, SilverCaveOutsideFlypointScript

SilverCaveOutsideFlypointScript:
	setflag ENGINE_FLYPOINT_SILVER_CAVE
	endcallback

SilverCaveOutside_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 23, 19, SILVER_CAVE_POKECENTER_1F, 1
	warp_event 16, 13, SILVER_CAVE_ROOM_1, 1
	warp_event 21, 9, ECRUTEAK_TIN_TOWER_BACK_ENTRANCE, 1

	def_coord_events

	def_bg_events
	bg_event 20, 10, BGEVENT_READ, SilverCaveOutsideRestHouseSignScript
	bg_event 36, 17, BGEVENT_ITEM, SilverCaveOutsideHiddenFullRestore
	bg_event 24, 19, BGEVENT_READ, SilverCaveOutsidePokecenterSignScript

	def_object_events
	object_event 16, 14, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveOutsideRocketWarningScript, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event 28, 18, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveOutsideRocketAlertScript, -1
	object_event 13, 22, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveOutsideAmbushScript, -1
	object_event 29, 18, SPRITE_JIGGLYPUFF, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_TREE, OBJECTTYPE_SCRIPT, 0, SilverCaveOutsidePikabluCryScript, EVENT_OLIVINE_GYM_JASMINE
	object_event 17, 14, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveOutsideTourismScript, EVENT_OLIVINE_GYM_JASMINE
	object_event 32, 19, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_OW_GREEN, OBJECTTYPE_SCRIPT, 0, SilverCaveOutsideFruitTreeScript, -1
	object_event 25, 13, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 2, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SilverCaveOutsideEggVendorScript, EVENT_OLIVINE_GYM_JASMINE

SilverCaveOutsideFruitTreeScript:
	fruittree FRUITTREE_ROUTE_38

	end

SilverCaveOutsideRocketWarningScript:
	jumptextfaceplayer SilverCaveOutsideRocketWarningText

	end

SilverCaveOutsideAmbushScript:
	faceplayer
	opentext
	checkevent EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	iftrue SilverCaveOutsideRescuedScript
	writetext SilverCaveOutsideAmbushText
	waitbutton
	closetext
	end

SilverCaveOutsideRescuedScript:
	writetext SilverCaveOutsideRescuedText
	waitbutton
	closetext
	end

SilverCaveOutsideRocketAlertScript:
	faceplayer
	opentext
	checkevent EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	iftrue SilverCaveOutsidePikabluReturnedScript
	writetext SilverCaveOutsideRocketAlertText
	waitbutton
	closetext
	end

SilverCaveOutsidePikabluReturnedScript:
	writetext SilverCaveOutsidePikabluReturnedText
	waitbutton
	closetext
	end

SilverCaveOutsidePikabluCryScript:
	jumptext SilverCaveOutsidePikabluCryText

	end

SilverCaveOutsideTourismScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_SWIMMERM_KIRK
	iftrue SilverCaveOutsideFestivalGuideScript
	checkevent EVENT_BEAT_SAGE_NICO
	iftrue SilverCaveOutsideFestivalVisitorScript
	writetext SilverCaveOutsideSouthIsleTourismText
	waitbutton
	closetext
	end

SilverCaveOutsideFestivalGuideScript:
	writetext SilverCaveOutsideAnnualFestivalText
	waitbutton
	closetext
	end

SilverCaveOutsideFestivalVisitorScript:
	writetext SilverCaveOutsideFestivalVisitorText
	waitbutton
	closetext
	end

SilverCaveOutsideEggVendorDeclinedScript:
	writetext SilverCaveOutsideEggVendorDeclinedText
	waitbutton
	closetext
	end

SilverCaveOutsideEggVendorPartyFullScript:
	writetext SilverCaveOutsideEggVendorPartyFullText
	waitbutton
	closetext
	end

SilverCaveOutsideRocketWarningText:
	text "Scram, kid!"
	line "This doesn't"
	cont "concern you!"
	done

SilverCaveOutsideAmbushText:
	text "It was an ambush!"

	para "TEAM ROCKET came"
	line "out of nowhere!"
	done

SilverCaveOutsideRescuedText:
	text "You ran off those"
	line "thugs from TEAM"
	cont "ROCKET?"

	para "That's so cool!"
	done

SilverCaveOutsideRocketAlertText:
	text "Look out! TEAM"
	line "ROCKET are after"
	cont "rare #MON!"

	para "They even stole my"
	line "PIKABLU!"
	done

SilverCaveOutsidePikabluReturnedText:
	text "Yeah! I got my"
	line "PIKABLU back!"
	done

SilverCaveOutsidePikabluCryText:
	text "PIKABLU: Marill!"
	line "Mar Mar!"
	done

SilverCaveOutsideSouthIsleTourismText:
	text "SOUTH ISLE is a"
	line "popular attraction"
	cont "among tourists."

	para "On the other side"
	line "of this tunnel,"

	para "you will see our"
	line "shrine dedicated"

	para "to the GUARDIAN OF"
	line "THE SEAS."

	para "Please enjoy your"
	line "stay!"
	done

SilverCaveOutsideTradeStationText:
	text "ADE"
	cont "STATION here."

	para "Please enjoy your"
	line "stay!"
	done

SilverCaveOutsideFestivalVisitorText:
	text "Have you come here"
	line "to experience the"
	cont "LEGEND FESTIVAL?"

	para "Please join the"
	line "others at the"
	cont "shrine."
	done

SilverCaveOutsideAnnualFestivalText:
	text "The festival is an"
	line "annual event, but"
	cont "this was special."

	para "I've never seen"
	line "the GREAT GUARDIAN"
	cont "appear before!"
	done

SilverCaveOutsideEggVendorClosedText:
	text "I sell rare #-"
	line "MON eggs for cash!"

	para "I don't have any"
	line "in stock today,"
	cont "though."
	done

SilverCaveOutsideEggVendorChikoritaText:
	text "I sell rare #-"
	line "MON eggs for cash!"

	para "Today, I've got"
	line "CHIKORITA eggs in"
	cont "stock."

	para "If you want one,"
	line "it'll be p{d:SILVERCAVEOUTSIDE_EGG_PRICE}."

	para "What do you say?"
	done

SilverCaveOutsideEggVendorCyndaquilText:
	text "I sell rare #-"
	line "MON eggs for cash!"

	para "Today, I've got"
	line "CYNDAQUIL eggs in"
	cont "stock."

	para "If you want one,"
	line "it'll be p{d:SILVERCAVEOUTSIDE_EGG_PRICE}."

	para "What do you say?"
	done

SilverCaveOutsideEggVendorTotodileText:
	text "I sell rare #-"
	line "MON eggs for cash!"

	para "Today, I've got"
	line "TOTODILE eggs in"
	cont "stock."

	para "If you want one,"
	line "it'll be p{d:SILVERCAVEOUTSIDE_EGG_PRICE}."

	para "What do you say?"
	done

SilverCaveOutsideEggVendorPurchaseText:
	text "Alright then, here"
	line "you go."

	para "Take good care of"
	line "it, now!"
	done

SilverCaveOutsideEggVendorDeclinedText:
	text "Never mind, then."
	done

SilverCaveOutsideEggVendorPartyFullText:
	text "Eh, it looks like"
	line "you don't have any"
	cont "room for this."
	done

SilverCaveOutsideGiveEggScript:
	special PlaceMoneyTopRight
	writetext SilverCaveOutsideEggVendorPurchaseText
	waitbutton
	closetext
	end

SilverCaveOutsideNotEnoughMoneyScript:
	writetext SilverCaveOutsideEggVendorNotEnoughMoneyText
	waitbutton
	closetext
	end

SilverCaveOutsideEggVendorNotEnoughMoneyText:
	text "You don't have"
	line "enough money."
	done

SilverCaveOutsideEggVendorScript:
	faceplayer
	opentext
	readvar VAR_WEEKDAY
	ifequal SUNDAY, SilverCaveOutsideEggVendorChikoritaScript
	ifequal TUESDAY, SilverCaveOutsideEggVendorCyndaquilScript
	ifequal THURSDAY, SilverCaveOutsideEggVendorTotodileScript
	writetext SilverCaveOutsideEggVendorClosedText
	waitbutton
	closetext
	end

SilverCaveOutsideEggVendorChikoritaScript:
	writetext SilverCaveOutsideEggVendorChikoritaText
	special PlaceMoneyTopRight
	yesorno
	iffalse SilverCaveOutsideEggVendorDeclinedScript
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, SilverCaveOutsideEggVendorPartyFullScript
	checkmoney YOUR_MONEY, SILVERCAVEOUTSIDE_EGG_PRICE
	ifequal HAVE_LESS, SilverCaveOutsideNotEnoughMoneyScript
	takemoney YOUR_MONEY, SILVERCAVEOUTSIDE_EGG_PRICE
	giveegg CHIKORITA, 5
	sjump SilverCaveOutsideGiveEggScript

SilverCaveOutsideEggVendorCyndaquilScript:
	writetext SilverCaveOutsideEggVendorCyndaquilText
	special PlaceMoneyTopRight
	yesorno
	iffalse SilverCaveOutsideEggVendorDeclinedScript
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, SilverCaveOutsideEggVendorPartyFullScript
	checkmoney YOUR_MONEY, SILVERCAVEOUTSIDE_EGG_PRICE
	ifequal HAVE_LESS, SilverCaveOutsideNotEnoughMoneyScript
	takemoney YOUR_MONEY, SILVERCAVEOUTSIDE_EGG_PRICE
	giveegg CYNDAQUIL, 5
	sjump SilverCaveOutsideGiveEggScript

SilverCaveOutsideEggVendorTotodileScript:
	writetext SilverCaveOutsideEggVendorTotodileText
	special PlaceMoneyTopRight
	yesorno
	iffalse SilverCaveOutsideEggVendorDeclinedScript
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, SilverCaveOutsideEggVendorPartyFullScript
	checkmoney YOUR_MONEY, SILVERCAVEOUTSIDE_EGG_PRICE
	ifequal HAVE_LESS, SilverCaveOutsideNotEnoughMoneyScript
	takemoney YOUR_MONEY, SILVERCAVEOUTSIDE_EGG_PRICE
	giveegg TOTODILE, 5
	sjump SilverCaveOutsideGiveEggScript
