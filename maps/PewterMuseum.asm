	object_const_def
	const PEWTERMUSEUM_LASS
	const PEWTERMUSEUM_POKEFAN_M
	const PEWTERMUSEUM_YOUNGSTER
	const PEWTERMUSEUM_SCIENTIST

PewterMuseum_MapScripts:
	def_scene_scripts

	def_callbacks

PewterMuseum_MapEvents:
	db 0, 0

	def_warp_events
	warp_event 6, 11, PEWTER_CITY, 6
	warp_event 5, 11, PEWTER_CITY, 6

	def_coord_events

	def_bg_events
	bg_event 6, 7, BGEVENT_READ, PewterMuseumFossilExhibitScript
	bg_event 5, 7, BGEVENT_READ, PewterMuseumFossilExhibitScript

	def_object_events
	object_event 8, 3, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterMuseumWantsPikachuScript, -1
	object_event 9, 3, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterMuseumTradeScript, -1
	object_event 0, 7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterMuseumComputerScientistScript, -1
	object_event 16, 6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PewterMuseumFossilMachineScript, -1

PewterMuseumTradeScript:
	faceplayer
	opentext
	trade NPC_TRADE_RANDY
	waitbutton
	closetext
	end

PewterMuseumWantsPikachuScript:
	jumptextfaceplayer PewterMuseumWantsPikachuText

	jumptextfaceplayer PewterMuseumKabutopsText

PewterMuseumComputerScientistScript:
	jumptextfaceplayer PewterMuseumComputerScientistText

PewterMuseumWantsPikachuText:
	text "I want a PIKACHU!"

	para "I asked my daddy"
	line "to get me one!"
	done

PewterMuseumKabutopsText:
	text "I swear I've seen"
	line "a KABUTOPS in the"
	cont "flesh somewhere."
	done

PewterMuseumComputerScientistText:
	text "That guy over by"
	line "the computer says"
	cont "that he can revive"
	cont "#MON fossils!"

	para "I wish I had one"
	line "to try that. "
	done

PewterMuseumFossilExhibitScript:
	jumptext PewterMuseumFossilExhibitText

PewterMuseumFossilExhibitText:
	text "#MON fossils."
	done

PewterMuseumCartmicMemoriesText:
	text "CARTMIC: TAN? Ah,"
	line "those were the"
	cont "days."

	para "Ghosthacker, Jazz,"
	line "Jason…"

	para "I wonder what"
	line "those guys are"
	cont "doing now?"
	done

PewterMuseumFossilMachineScript:
	faceplayer
	opentext
	checkitem OLD_AMBER
	iffalse PewterMuseumNoFossilScript
	writetext PewterMuseumFossilMachineIntroText
	yesorno
	iffalse PewterMuseumDeclineRevivalScript
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, PewterMuseumReviveFossilScript
	writetext PewterMuseumStartRevivalText
	waitbutton
	closetext
	takeitem OLD_AMBER, 1
	turnobject PEWTERMUSEUM_SCIENTIST, RIGHT
	playsound SFX_BOOT_PC
	waitsfx
	playsound SFX_ELEVATOR
	waitsfx
	playsound SFX_SHUT_DOWN_PC
	waitsfx
	faceplayer
	opentext
	writetext PewterMuseumFossilRevivedText
	playsound SFX_CAUGHT_MON
	waitsfx
	givepoke AERODACTYL, 30, STARDUST, 0
	closetext
	end

	waitbutton
	closetext
	end

PewterMuseumReviveFossilScript:
	writetext PewterMuseumPartyFullText
	waitbutton
	closetext
	end

PewterMuseumNoFossilScript:
	writetext PewterMuseumNoFossilText
	waitbutton
	closetext
	end

PewterMuseumDeclineRevivalScript:
	writetext PewterMuseumRevivalDeclinedText
	waitbutton
	closetext
	end

PewterMuseumPartyFullText:
	text "But you can't hold"
	line "another #MON"
	cont "right now…"
	done

PewterMuseumFossilMachineIntroText:
	text "This machine is"
	line "state-of-the-art!"

	para "It can revive"
	line "#MON from just"
	cont "fossils."

	para "Want me to run it"
	line "on that OLD AMBER?"
	done

PewterMuseumStartRevivalText:
	text "Alright! Here we"
	line "go."
	done

PewterMuseumFossilRevivedText:
	text "Here we go! Your"
	line "fossil has come"
	cont "back to life."

	para "<PLAYER> received"
	line "AERODACTYL!"
	done

PewterMuseumNoFossilText:
	text "This machine is"
	line "state-of-the-art!"

	para "It can revive"
	line "#MON from just"
	cont "fossils."
	done

PewterMuseumRevivalDeclinedText:
	text "Come back if you"
	line "change your mind."
	done
