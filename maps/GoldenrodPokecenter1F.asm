	object_const_def
	const GOLDENRODPOKECENTER1F_NURSE
	const GOLDENRODPOKECENTER1F_GAMEBOY_KID
	const GOLDENRODPOKECENTER1F_FLANNERY
	const GOLDENRODPOKECENTER1F_TWIN
	const GOLDENRODPOKECENTER1F_BEAUTY
	const GOLDENRODPOKECENTER1F_SCIENTIST
	const GOLDENRODPOKECENTER1F_SCIENTIST2
	const GOLDENRODPOKECENTER1F_SCIENTIST3
	const GOLDENRODPOKECENTER1F_YOUNGSTER

GoldenrodPokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks

GoldenrodPokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

GoldenrodPokecenter1FGameboyKidScript:
	faceplayer
	opentext
	writetext GoldenrodPokecenter1FGameboyKidText
	waitbutton
	closetext
	turnobject GOLDENRODPOKECENTER1F_GAMEBOY_KID, DOWN
	end

GoldenrodPokecenter1FFlanneryScript:
	jumptextfaceplayer GoldenrodPokecenter1FFlanneryText

GoldenrodPokecenter1FLassScript:
	jumptextfaceplayer GoldenrodPokecenter1FLassText

GoldenrodPokecenter1FGameboyKidText:
	text "This new GLOBAL"
	line "TERMINAL is pretty"
	cont "awesome!"

	para "I got a CHARMANDER"
	line "in a WONDER TRADE,"
	cont "and it's awesome!"

	para "Everything is"
	line "awesome!"

	para "Woohoo! "
	done

GoldenrodPokecenter1FFlanneryText:
	text "FLANNERY: Oh, hi"
	line "there!"

	para "I may be a GYM"
	line "LEADER, but don't"
	cont "worry."

	para "I'm not looking"
	line "for a battle now."

	para "I'm here visiting"
	line "a friend. "
	done

GoldenrodPokecenter1FLassText:
	text "That redheaded"
	line "lady over there is"
	cont "really nice. "

	para "She let me play"
	line "with her TORKOAL!"

	para "She said she was"
	line "from HOENN, but I"
	cont "don't know where"
	cont "that is. "
	done

GoldenrodPokecenter1FTradeAdviceText:
	text "but you"
	cont "can never tell."
	done

GoldenrodPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 7, 15, GOLDENROD_CITY, 7
	warp_event 8, 15, GOLDENROD_CITY, 7
	warp_event 0, 15, POKECENTER_2F, 1
	warp_event 1, 8, GOLDENROD_POKECENTER_1F, 6
	warp_event 15, 8, GOLDENROD_POKECENTER_1F, 6
	warp_event 2, 31, GOLDENROD_POKECENTER_1F, 4
	warp_event 3, 31, GOLDENROD_POKECENTER_1F, 4

	def_coord_events

	def_bg_events
	bg_event 2, 8, BGEVENT_READ, GoldenrodPokecenter1FAdministratorSignScript
	bg_event 26, 11, BGEVENT_READ, GoldenrodPokecenter1FTradeMachineScript
	bg_event 27, 11, BGEVENT_READ, GoldenrodPokecenter1FTradeMachineScript

	def_object_events
	object_event 7, 9, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FNurseScript, -1
	object_event 21, 9, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FGameboyKidScript, -1
	object_event 14, 13, SPRITE_LINK_RECEPTIONIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FFlanneryScript, -1
	object_event 4, 12, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FLassScript, -1
	object_event 15, 9, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FGlobalTerminalScript, -1
	object_event 2, 26, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FTradeSystemFlawsScript, -1
	object_event 6, 29, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FAdministratorCaughtScript, -1
	object_event 19, 11, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FGlobalTerminalBenefitsScript, -1
	object_event 28, 14, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodPokecenter1FSnorlaxTradeScript, -1

GoldenrodPokecenter1FGlobalTerminalScript:
	faceplayer
	opentext
	writetext GoldenrodPokecenter1FGlobalTerminalWelcomeText
	yesorno
	iffalse GoldenrodPokecenter1FEndTradeScript

GoldenrodPokecenter1FChooseTradePokemonScript:
	writetext GoldenrodPokecenter1FWonderTradeChoosePokemonText
	waitbutton
	special BillsGrandfather
	iffalse GoldenrodPokecenter1FEndTradeScript
	writetext GoldenrodPokecenter1FWonderTradeConfirmText
	yesorno
	iffalse GoldenrodPokecenter1FChooseTradePokemonScript
	special RemoveSelectedPartyMon
	writetext GoldenrodPokecenter1FWonderTradeSearchingText
	promptbutton
	readvar VAR_BADGES
	ifequal NUM_BADGES, GoldenrodPokecenter1FRollTradeSpeciesScript
	ifequal NUM_JOHTO_BADGES, GoldenrodPokecenter1FRollTradeLevelScript
	random 15
	addval 5
	writemem wScriptDelay
	scall GoldenrodPokecenter1FRollTradeGroupScript
	sjump GoldenrodPokecenter1FReceiveTradePokemonScript

GoldenrodPokecenter1FRollTradeSpeciesScript:
	random 95
	addval 5
	writemem wScriptDelay
	scall GoldenrodPokecenter1FRollTradeGroupScript
	sjump GoldenrodPokecenter1FReceiveTradePokemonScript

GoldenrodPokecenter1FRollTradeLevelScript:
	random 45
	addval 5
	writemem wScriptDelay
	scall GoldenrodPokecenter1FRollTradeGroupScript
	sjump GoldenrodPokecenter1FReceiveTradePokemonScript

GoldenrodPokecenter1FRollTradeGroupScript:
	random 2
	iffalse GoldenrodPokecenter1FRollTradePartnerScript
	random 136
	addval 1
	end

GoldenrodPokecenter1FRollTradePartnerScript:
	random 90
	addval 152
	end

GoldenrodPokecenter1FReceiveTradePokemonScript:
	writetext GoldenrodPokecenter1FReceivingPokemonText
	promptbutton
	givepoke 0, 0
	writetext GoldenrodPokecenter1FWonderTradeCompleteText
	playsound SFX_1ST_PLACE
	special WaitSFX
	waitbutton
	closetext
	end

GoldenrodPokecenter1FEndTradeScript:
	writetext GoldenrodPokecenter1FGlobalTerminalFarewellText
	waitbutton
	closetext
	end

GoldenrodPokecenter1FGlobalTerminalWelcomeText:
	text "Welcome to the"
	line "GLOBAL TERMINAL!"

	para "Here you can trade"
	line "#MON with other"

	para "trainers from all"
	line "over the world."

	para "Would you like to"
	line "make a WONDER"
	cont "TRADE?"
	done

GoldenrodPokecenter1FWonderTradeChoosePokemonText:
	text "Please choose the"
	line "#MON you would"
	cont "like to trade."
	done

GoldenrodPokecenter1FWonderTradeConfirmText:
	text "If you trade your"
	line "@"
	text_ram wStringBuffer3
	text ", you"
	cont "will not be able"
	cont "to get it back."

	para "Is this ok?"
	done

GoldenrodPokecenter1FWonderTradeSearchingText:
	text "Please wait while"
	line "we find a partner"
	cont "for you to trade"
	cont "with."
	done

GoldenrodPokecenter1FReceivingPokemonText:
	text "Receiving the"
	line "#MON…"

	para "Due to abuse of"
	line "the system in the"
	cont "past, nicknames"
	cont "are removed."
	done

GoldenrodPokecenter1FWonderTradeCompleteText:
	text "<PLAYER> completed"
	line "a WONDER TRADE!"
	done

GoldenrodPokecenter1FGlobalTerminalFarewellText:
	text "Please come again!"
	done

GoldenrodPokecenter1FTradeFragmentText:
	text "in!"
	done
GoldenrodPokecenter1FGlobalTerminalBenefitsScript:
	jumptextfaceplayer GoldenrodPokecenter1FGlobalTerminalBenefitsText

GoldenrodPokecenter1FSnorlaxTradeScript:
	jumptextfaceplayer GoldenrodPokecenter1FSnorlaxTradeText

GoldenrodPokecenter1FTradeSystemFlawsScript:
	jumptextfaceplayer GoldenrodPokecenter1FTradeSystemFlawsText

GoldenrodPokecenter1FAdministratorCaughtScript:
	jumptextfaceplayer GoldenrodPokecenter1FAdministratorCaughtText

GoldenrodPokecenter1FAdministratorSignScript:
	jumptext GoldenrodPokecenter1FAdministratorSignText

GoldenrodPokecenter1FTradeMachineScript:
	jumptext GoldenrodPokecenter1FTradeMachineText

GoldenrodPokecenter1FGlobalTerminalBenefitsText:
	text "Thanks to the"
	line "GLOBAL TERMINAL,"

	para "even far off"
	line "places like HOENN"
	cont "seem close by."
	done

GoldenrodPokecenter1FSnorlaxTradeText:
	text "I used to send out"
	line "SNORLAX named"
	cont "'YOUR MUM' over"
	cont "WONDER TRADE."

	para "That was before"
	line "they started"
	cont "removing nicknames"
	cont "though."
	done

GoldenrodPokecenter1FTradeSystemFlawsText:
	text "The system isn't"
	line "perfect yet, but"
	cont "we're doing our"
	cont "best."

	para "We're sorry if you"
	line "receive a hacked"
	cont "#MON that is"
	cont "underleveled."
	done

GoldenrodPokecenter1FAdministratorCaughtText:
	text "Ah! You caught me!"

	para "Please don't tell"
	line "anyone that I was"

	para "playing RUBY RENEV"
	line "BETA 4 instead of"
	cont "working!"
	done

GoldenrodPokecenter1FAdministratorSignText:
	text "GLOBAL TERMINAL"
	line "ADMINISTRATION"
	done

GoldenrodPokecenter1FTradeMachineText:
	text "This machine"
	line "handles all of the"
	cont "systems for WONDER"
	cont "TRADE."
	done
