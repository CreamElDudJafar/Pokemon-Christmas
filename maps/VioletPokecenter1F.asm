	object_const_def
	const VIOLETPOKECENTER1F_NURSE
	const VIOLETPOKECENTER1F_SUPER_NERD
	const VIOLETPOKECENTER1F_GENTLEMAN
	const VIOLETPOKECENTER1F_FISHING_GURU
	const VIOLETPOKECENTER1F_ELMS_AIDE

VioletPokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks

VioletPokecenterNurse:
	jumpstd PokecenterNurseScript

VioletPokecenter1F_ElmsAideScript:
	faceplayer
	opentext
	checkevent EVENT_REFUSED_TO_TAKE_EGG_FROM_ELMS_AIDE
	iftrue VioletPokecenter1F_ElmsAideScript_SecondTimeAsking
	writetext VioletPokecenterElmsAideFavorText

VioletPokecenter1FElmConversationScript:
	yesorno
	iffalse VioletPokecenter1F_ElmsAideScript_RefusedEgg
	verbosegiveitem TM_ICE_PUNCH
	setevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	clearevent EVENT_ELMS_AIDE_IN_LAB
	clearevent EVENT_TOGEPI_HATCHED
	setmapscene ROUTE_32, SCENE_ROUTE32_OFFER_SLOWPOKETAIL
	writetext VioletPokecenterElmsAideGiveEggText
	waitbutton
	closetext
	readvar VAR_FACING
	ifequal 1, VioletPokecenter1F_ElmsAideScript_AideWalksAroundPlayer
	turnobject PLAYER, DOWN
	applymovement VIOLETPOKECENTER1F_ELMS_AIDE, MovementData_AideWalksStraightOutOfPokecenter
	playsound SFX_EXIT_BUILDING
	disappear VIOLETPOKECENTER1F_ELMS_AIDE
	waitsfx
	end

VioletPokecenter1F_ElmsAideScript_AideWalksAroundPlayer:
	applymovement VIOLETPOKECENTER1F_ELMS_AIDE, MovementData_AideWalksLeftToExitPokecenter
	turnobject PLAYER, DOWN
	applymovement VIOLETPOKECENTER1F_ELMS_AIDE, MovementData_AideFinishesLeavingPokecenter
	playsound SFX_EXIT_BUILDING
	disappear VIOLETPOKECENTER1F_ELMS_AIDE
	waitsfx
	end

	db "EGG@"
	jumpstd ReceiveTogepiEggScript
	end
	writetext VioletCityElmsAideFullPartyText
	waitbutton
	closetext
	end

VioletPokecenter1F_ElmsAideScript_RefusedEgg:
	writetext VioletPokecenterElmsAideRefuseText
	waitbutton
	closetext
	setevent EVENT_REFUSED_TO_TAKE_EGG_FROM_ELMS_AIDE
	end

VioletPokecenter1F_ElmsAideScript_SecondTimeAsking:
	writetext VioletPokecenterElmsAideAskEggText
	sjump VioletPokecenter1FElmConversationScript

VioletPokecenter1FSuperNerdScript:
	jumptextfaceplayer VioletPokecenter1FSuperNerdText

VioletPokecenter1FGentlemanScript:
	jumptextfaceplayer VioletPokecenter1FGentlemanText

MovementData_AideWalksStraightOutOfPokecenter:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

MovementData_AideWalksLeftToExitPokecenter:
	step LEFT
	step DOWN
	step_end

MovementData_AideFinishesLeavingPokecenter:
	step DOWN
	step DOWN
	step DOWN
	step_end

VioletPokecenterElmsAideFavorText:
	text "<PLAYER>, long"
	line "time, no see.  "

	para "PROF.ELM asked me "
	line "to find you.  "

	para "He wants you to  "
	line "have this TM.  "

	para "Would you like it?"
	done

VioletPokecenterElmsAideGiveEggText:
	text "That TM teaches"
	line "ICE PUNCH!"

	para "It's a kinda"
	line "fitting move for"
	cont "the weather,"
	cont "don't you think?"

	para "We figure you will"
	line "put it to better"
	cont "use than we would."

	para "Well, I'", "d better"
	line "be going."

	para "Give us a call if"
	line "anything comes up."
	done

VioletCityElmsAideFullPartyText:
	text "Oh, no. You can't"
	line "carry any more"
	cont "#MON with you."

	para "I'll wait here"
	line "while you make"
	cont "room for the EGG."
	done

VioletPokecenterElmsAideRefuseText:
	text "But what would we"
	line "do with it? "
	done

VioletPokecenterElmsAideAskEggText:
	text "<PLAYER>, will you"
	line "take this TM?"
	done

VioletPokecenter1FSuperNerdText:
	text "My BELLSPROUT and"
	line "I aren't fans of "
	cont "this weather! "
	done

VioletPokecenter1FGentlemanText:
	text "I leveled up my "
	line "EEVEE, but no "
	cont "GLACEON. "

	para "I thought all it"
	line "took was for it"
	cont "to be snowing for"
	cont "him to evolve? "

	para "I guess not… "
	done

VioletPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 5, 7, VIOLET_CITY, 5
	warp_event 6, 7, VIOLET_CITY, 5
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VioletPokecenterNurse, -1
	object_event 11, 6, SPRITE_SUPER_NERD, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1FSuperNerdScript, -1
	object_event  1,  4, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1FGentlemanScript, -1
	object_event 8, 4, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, Route32Pokecenter1FFishingGuruScript, -1
	object_event 6, 3, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, VioletPokecenter1F_ElmsAideScript, EVENT_ELMS_AIDE_IN_VIOLET_POKEMON_CENTER

Route32Pokecenter1FFishingGuruScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_OLD_ROD
	iftrue Route32Pokecenter1FFishingGuruScript_GotOldRod
	writetext Route32Pokecenter1FFishingGuruText_Question
	yesorno
	iffalse Route32Pokecenter1FFishingGuruScript_Refused
	writetext Route32Pokecenter1FFishingGuruText_Yes
	promptbutton
	verbosegiveitem OLD_ROD, 1
	writetext Route32Pokecenter1FFishingGuruText_GiveOldRod
	waitbutton
	closetext
	setevent EVENT_GOT_OLD_ROD
	end

Route32Pokecenter1FFishingGuruScript_Refused:
	writetext Route32Pokecenter1FFishingGuruText_No
	waitbutton
	closetext
	end

Route32Pokecenter1FFishingGuruScript_GotOldRod:
	writetext Route32Pokecenter1FFishingGuruText_After
	waitbutton
	closetext
	end

Route32Pokecenter1FFishingGuruText_Question:
	text "Ice fishing is"
	line "great in winter!"

	para "You saw people"
	line "fishing? "

	para "How about you? "

	para "Would you like a"
	line "ROD too? "
	done

Route32Pokecenter1FFishingGuruText_Yes:
	text "Heh, that's good"
	line "to hear."

	para "Now you're an"
	line "angler too!"
	done

Route32Pokecenter1FFishingGuruText_GiveOldRod:
	text "Fishing is great!"

	para "If there's water,"
	line "be it the sea or a"

	para "stream, try out"
	line "your ROD."
	done

Route32Pokecenter1FFishingGuruText_No:
	text "Oh. That's rather"
	line "disappointing…"
	done

Route32Pokecenter1FFishingGuruText_After:
	text "Yo, youngster. How"
	line "are they biting?"
	done
