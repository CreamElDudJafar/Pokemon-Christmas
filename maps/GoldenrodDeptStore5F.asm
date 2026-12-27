	object_const_def
	const GOLDENRODDEPTSTORE5F_CLERK
	const GOLDENRODDEPTSTORE5F_LASS
	const GOLDENRODDEPTSTORE5F_MIKE
	const GOLDENRODDEPTSTORE5F_POKEFAN_M
	const GOLDENRODDEPTSTORE5F_CARRIE
	const GOLDENRODDEPTSTORE5F_RECEPTIONIST

GoldenrodDeptStore5F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, GoldenrodDeptStore5FCheckIfSundayCallback

GoldenrodDeptStore5FCheckIfSundayCallback:
	readvar VAR_WEEKDAY
	ifequal SUNDAY, GoldenrodDeptStore5FCheckIfSundayCallback_yes
	disappear GOLDENRODDEPTSTORE5F_RECEPTIONIST
	endcallback

GoldenrodDeptStore5FCheckIfSundayCallback_yes:
	appear GOLDENRODDEPTSTORE5F_RECEPTIONIST
	endcallback

GoldenrodDeptStore5FClerkScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM02_HEADBUTT
	iftrue GoldenrodDeptStore5FMysteryGiftCheckScript
	checkevent EVENT_FOUGHT_SUDOWOODO
	iftrue GoldenrodDeptStore5FClerkScript_onlyrocksmash
	sjump GoldenrodDeptStore5FClerkScript_neither

GoldenrodDeptStore5FMysteryGiftCheckScript:
	checkevent EVENT_FOUGHT_SUDOWOODO
	iftrue GoldenrodDeptStore5FClerkScript_both
	sjump GoldenrodDeptStore5FClerkScript_onlyheadbutt

GoldenrodDeptStore5FClerkScript_neither:
	pokemart MARTTYPE_STANDARD, MART_GOLDENROD_5F_1
	closetext
	end

GoldenrodDeptStore5FClerkScript_onlyheadbutt:
	pokemart MARTTYPE_STANDARD, MART_GOLDENROD_5F_2
	closetext
	end

GoldenrodDeptStore5FClerkScript_onlyrocksmash:
	pokemart MARTTYPE_STANDARD, MART_GOLDENROD_5F_3
	closetext
	end

GoldenrodDeptStore5FClerkScript_both:
	pokemart MARTTYPE_STANDARD, MART_GOLDENROD_5F_4
	closetext
	end

GoldenrodDeptStore5FReceptionistScript:
	faceplayer
	opentext
	readvar VAR_WEEKDAY
	ifnotequal SUNDAY, GoldenrodDeptStore5FReceptionistScript_EventIsOver
	checkflag ENGINE_GOLDENROD_DEPT_STORE_TM27_RETURN
	iftrue GoldenrodDeptStore5FReceptionistScript_EventIsOver
	special GetFirstPokemonHappiness
	writetext GoldenrodDeptStore5FReceptionistOhYourMonDotDotDotText
	promptbutton
	ifgreater 149, GoldenrodDeptStore5FReceptionistScript_VeryHappy
	ifgreater 49, GoldenrodDeptStore5FReceptionistScript_SomewhatHappy
	sjump GoldenrodDeptStore5FReceptionistScript_NotVeryHappy

GoldenrodDeptStore5FReceptionistScript_VeryHappy:
	writetext GoldenrodDeptStore5FReceptionistThisMoveShouldBePerfectText
	promptbutton
	verbosegiveitem TM_RETURN
	iffalse GoldenrodDeptStore5FReceptionistScript_Done
	setflag ENGINE_GOLDENROD_DEPT_STORE_TM27_RETURN
	closetext
	end

GoldenrodDeptStore5FReceptionistScript_SomewhatHappy:
	writetext GoldenrodDeptStore5FReceptionistItsAdorableText
	waitbutton
	closetext
	end

GoldenrodDeptStore5FReceptionistScript_NotVeryHappy:
	writetext GoldenrodDeptStore5FReceptionistItLooksEvilHowAboutThisTMText
	promptbutton
	verbosegiveitem TM_FRUSTRATION
	iffalse GoldenrodDeptStore5FReceptionistScript_Done
	setflag ENGINE_GOLDENROD_DEPT_STORE_TM27_RETURN
	closetext
	end

GoldenrodDeptStore5FReceptionistScript_EventIsOver:
	writetext GoldenrodDeptStore5FReceptionistThereAreTMsPerfectForMonText
	waitbutton

GoldenrodDeptStore5FReceptionistScript_Done:
	closetext
	end

	faceplayer
	opentext
	special GameboyCheck
	ifnotequal GBCHECK_CGB, Carrie_NotGBC
	writetext GoldenrodDeptStore5FCarrieMysteryGiftExplanationText
	waitbutton
	closetext
	special UnlockMysteryGift
	end

Carrie_NotGBC:
	writetext GoldenrodDeptStore5FCarrieMysteryGiftRequiresGBCText
	waitbutton
	closetext
	end

GoldenrodDeptStore5FLassScript:
	jumptextfaceplayer GoldenrodDeptStore5FLassText

Mike:
	faceplayer
	opentext
	trade NPC_TRADE_MIKE
	waitbutton
	closetext
	end

GoldenrodDeptStore5FPokefanMScript:
	jumptextfaceplayer GoldenrodDeptStore5FPokefanMText

GoldenrodDeptStore5FDirectory:
	jumptext GoldenrodDeptStore5FDirectoryText

GoldenrodDeptStore5FElevatorButton:
	jumpstd ElevatorButtonScript

GoldenrodDeptStore5FReceptionistOhYourMonDotDotDotText:
	text "Hello. Oh, your"
	line "#MON…"
	done

GoldenrodDeptStore5FReceptionistThisMoveShouldBePerfectText:
	text "It's very attached"
	line "to you."

	para "This move should"
	line "be perfect for a"
	cont "pair like you."
	done

GoldenrodDeptStore5FReceptionistItsAdorableText:
	text "It's adorable!"

	para "You should teach"
	line "it good TM moves."
	done

GoldenrodDeptStore5FReceptionistItLooksEvilHowAboutThisTMText:
	text "It looks evil. How"
	line "about this TM for"
	cont "it?"
	done

GoldenrodDeptStore5FReceptionistThereAreTMsPerfectForMonText:
	text "There are sure to"
	line "be TMs that are"

	para "just perfect for"
	line "your #MON."
	done

GoldenrodDeptStore5FCarrieMysteryGiftExplanationText:
	text "MYSTERY GIFT."

	para "With just a"
	line "little beep, you"
	cont "get a gift."
	done

GoldenrodDeptStore5FCarrieMysteryGiftRequiresGBCText:
	text "The MYSTERY GIFT"
	line "option requires a"
	cont "Game Boy Color."
	done

GoldenrodDeptStore5FLassText:
	text "On Sundays, a lady"
	line "comes to check out"
	cont "#MON."

	para "She even gives"
	line "away TMs!"
	done

GoldenrodDeptStore5FPokefanMText:
	text "You can't rename a"
	line "#MON you get in"
	cont "a trade."

	para "The name is a re-"
	line "flection of the"

	para "original trainer's"
	line "feelings for it."
	done

GoldenrodDeptStore5FDirectoryText:
	text "Customize Your"
	line "#MON"

	para "5F TM CORNER"
	done

GoldenrodDeptStore5F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 12,  0, GOLDENROD_DEPT_STORE_4F, 1
	warp_event 15,  0, GOLDENROD_DEPT_STORE_6F, 1
	warp_event  2,  0, GOLDENROD_DEPT_STORE_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 14,  0, BGEVENT_READ, GoldenrodDeptStore5FDirectory
	bg_event  3,  0, BGEVENT_READ, GoldenrodDeptStore5FElevatorButton

	def_object_events
	object_event  8,  5, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStore5FClerkScript, -1
	object_event  3,  6, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStore5FLassScript, -1
	object_event  6,  3, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Mike, -1
	object_event 13,  5, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WANDER, 2, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStore5FPokefanMScript, -1
	object_event 9, 1, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStore5FMysteryGiftOfferScript, -1
	object_event  7,  5, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStore5FReceptionistScript, EVENT_GOLDENROD_DEPT_STORE_5F_HAPPINESS_EVENT_LADY

GoldenrodDeptStore5FMysteryGiftOfferScript:
	faceplayer
	opentext
	writetext GoldenrodDeptStore5FMysteryGiftIntroText
	yesorno
	iffalse GoldenrodDeptStore5FMysteryGiftDeclinedScript
	writetext GoldenrodDeptStore5FLinkUpText
	promptbutton
	checkflag ENGINE_MT_MOON_SQUARE_CLEFAIRY
	iftrue GoldenrodDeptStore5FMysteryGiftAlreadyUsedScript
	random 40
	callasm GetDepartmentStorePrize
	getitemname STRING_BUFFER_3, USE_SCRIPT_VAR
	giveitem ITEM_FROM_MEM
	iffalse GoldenrodDeptStore5FMysteryGiftLinkScript
	writetext GoldenrodDeptStore5FReceivedMysteryGiftText
	playsound SFX_1ST_PLACE
	special WaitSFX
	writetext GoldenrodDeptStore5FPutAwayGiftText
	waitbutton
	closetext
	setflag ENGINE_MT_MOON_SQUARE_CLEFAIRY
	end

GoldenrodDeptStore5FMysteryGiftDeclinedScript:
	writetext GoldenrodDeptStore5FMysteryGiftDeclinedText
	waitbutton
	closetext
	end

GoldenrodDeptStore5FMysteryGiftAlreadyUsedScript:
	writetext GoldenrodDeptStore5FMysteryGiftAlreadyUsedText
	waitbutton
	closetext
	end

GoldenrodDeptStore5FMysteryGiftLinkScript:
	writetext GoldenrodDeptStore5FMysteryGiftLinkPromptText
	waitbutton
	closetext
	end

GoldenrodDeptStore5FMysteryGiftIntroText:
	text "MYSTERY GIFT is"
	line "so fun!"

	para "With just a little"
	line "beep, you get a"
	cont "gift!"

	para "Do you wanna"
	line "MYSTERY GIFT with"
	cont "me today?"
	done

GoldenrodDeptStore5FMysteryGiftDeclinedText:
	text "Aww, that's too"
	line "bad!"
	done

GoldenrodDeptStore5FLinkUpText:
	text "Awesome!"

	para "Let's just link up"
	line "the IR Ports on"
	cont "our Gameboys…"
	done

GoldenrodDeptStore5FMysteryGiftAlreadyUsedText:
	text "Aww, we can only"
	line "do that once per"
	cont "day."

	para "We'll have to wait"
	line "until tomorrow."
	done

GoldenrodDeptStore5FMysteryGiftLinkPromptText:
	text "Hmm, if we link up"
	line "now, you won't"
	cont "have room for the"
	cont "item."

	para "I'll wait until"
	line "you make room."
	done

GoldenrodDeptStore5FReceivedMysteryGiftText:
	text "<PLAYER> received a"
	line "MYSTERY GIFT!"
	done

GoldenrodDeptStore5FPutAwayGiftText:
	text "<PLAYER> put away"
	line "@"
	text_ram wStringBuffer3
	text "."
	done
