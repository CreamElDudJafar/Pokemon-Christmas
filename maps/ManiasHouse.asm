	object_const_def
	const MANIASHOUSE_ROCKER

ManiasHouse_MapScripts:
	def_scene_scripts

	def_callbacks

ManiasHouseManiaTakeCareScript:
	faceplayer
	opentext
	trade NPC_TRADE_SOUPY_LEAFEON
	waitbutton
	closetext
	end

	checkflag ENGINE_GOT_SHUCKIE_TODAY
	iffalse ManiaScript_returnshuckie
	writetext ManiaText_TakeCareOfShuckle
	waitbutton
	closetext
	end
	writetext ManiaText_PartyFull
	waitbutton
	closetext
	end
	writetext ManiaText_IfHeComesBack
	waitbutton
	closetext
	end

ManiaScript_returnshuckie:
	writetext ManiaText_CanIHaveMyMonBack
	yesorno
	iffalse ManiaScript_refused
	special ReturnShuckie
	ifequal SHUCKIE_WRONG_MON, ManiaScript_wrong
	ifequal SHUCKIE_REFUSED, ManiaScript_refused
	ifequal SHUCKIE_HAPPY, ManiaScript_superhappy
	ifequal SHUCKIE_FAINTED, ManiaScript_default_postevent
	writetext ManiaText_ThankYou
	waitbutton
	closetext
	setevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	end

ManiaScript_wrong:
	writetext ManiaText_ShuckleNotThere
	waitbutton
	closetext
	end

ManiaScript_superhappy:
	writetext ManiaText_ShuckleLikesYou
	waitbutton
	closetext
	setevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	end

ManiaScript_refused:
	writetext ManiaText_SameAsBeingRobbed
	waitbutton
	closetext
	end

.nothingleft ; unreferenced
	writetext ManiaText_ShuckleIsYourLastMon
	waitbutton
	closetext
	end

ManiaScript_default_postevent:
	writetext ManiaText_HappinessSpeech
	waitbutton
	closetext
	end

ManiasHouseUnusedBookshelf: ; unreferenced
	jumpstd PictureBookshelfScript

ManiaText_AskLookAfterShuckle:
	text "Hey, do you think"
	line "you could do me a"
	cont "favor? "

	para "I've been raising"
	line "#MON, but with"

	para "all this work I "
	line "don't have a lot "

	para "of time for them "
	line "right now. "

	para "Think you could "
	line "possibly take this"
	cont "SHUCKLE off me for"
	cont "a while?  "

	para "It would be a huge"
	line "help.  "
	done

ManiaText_TakeCareOfShuckle:
	text "Oh, thank you!"

	para "Take good care of"
	line "it, please!"
	done

ManiaText_GotShuckle:
	text "<PLAYER> received a"
	line "#MON."
	done

ManiaText_PartyFull:
	text "Your #MON party"
	line "is full."
	done

ManiaText_IfHeComesBack:
	text "Aww man. "

	para "You sure you don't"
	line "want to? "
	done

ManiaText_CanIHaveMyMonBack:
	text "Hi! How's my #-"
	line "MON?"

	para "I think I'm good"
	line "now, so may I have"
	cont "it back?"
	done

ManiaText_ThankYou:
	text "Thank you!"
	done

ManiaText_ShuckleNotThere:
	text "Hey, you don't"
	line "have my #MON"
	cont "with you."
	done

ManiaText_ShuckleLikesYou:
	text "My #MON has"
	line "come to like you."

	para "All right, you"
	line "should keep it."

	para "But promise to"
	line "be good to it!"
	done

ManiaText_SameAsBeingRobbed:
	text "Oh, no, no… That's"
	line "the same as being"
	cont "robbed."
	done

ManiaText_HappinessSpeech:
	text "For #MON, hap-"
	line "piness is being"

	para "with a person who"
	line "treats them well."
	done

ManiaText_ShuckleIsYourLastMon:
	text "If I take my #-"
	line "MON back, what are"

	para "you going to use"
	line "in battle?"
	done

ManiasHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 1
	warp_event  3,  7, CIANWOOD_CITY, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 2, 4, SPRITE_ROCKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ManiasHouseManiaTakeCareScript, -1
