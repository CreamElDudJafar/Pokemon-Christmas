	object_const_def
	const GOLDENRODWATERDOJO_LASS
	const GOLDENRODWATERDOJO_YOUNGSTER
	const GOLDENRODWATERDOJO_LASS2
	const GOLDENRODWATERDOJO_YOUNGSTER2
	const GOLDENRODWATERDOJO_OMANYTE
	const GOLDENRODWATERDOJO_KABUTO

GoldenrodWaterDojo_MapScripts:
	def_scene_scripts

	def_callbacks

GoldenrodWaterDojoFullRestore:
	itemball FULL_RESTORE

GoldenrodWaterDojoCarbos:
	itemball CARBOS

GoldenrodWaterDojoCalcium:
	itemball CALCIUM

GoldenrodWaterDojoNugget:
	itemball NUGGET

GoldenrodWaterDojoEscapeRope:
	itemball ESCAPE_ROPE

GoldenrodWaterDojoBoulder:
	jumpstd StrengthBoulderScript

GoldenrodWaterDojoHiddenRareCandy:
	hiddenitem RARE_CANDY, EVENT_GOLDENROD_WATER_DOJO_HIDDEN_RARE_CANDY

GoldenrodWaterDojoHiddenUltraBall:
	hiddenitem ULTRA_BALL, EVENT_GOLDENROD_WATER_DOJO_HIDDEN_ULTRA_BALL

GoldenrodWaterDojoHiddenFullRestore:
	hiddenitem FULL_RESTORE, EVENT_GOLDENROD_WATER_DOJO_HIDDEN_FULL_RESTORE

GoldenrodWaterDojo_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 4, 15, GOLDENROD_CITY, 3
	warp_event 5, 15, GOLDENROD_CITY, 3

	def_coord_events

	def_bg_events
	bg_event 4, 0, BGEVENT_READ, GoldenrodWaterDojoSign
	bg_event 5, 0, BGEVENT_READ, GoldenrodWaterDojoSign

	def_object_events
	object_event 7, 11, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 5, TrainerSwimmerFKaylee, -1
	object_event 2, 9, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 5, TrainerSwimmerMMathew, -1
	object_event 7, 7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 5, TrainerSwimmerFSusie, -1
	object_event 4, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerSwimmerMGeorge, -1
	object_event 4, 1, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodWaterDojoCheckOmanytePrizeScript, EVENT_BEAT_FLANNERY1
	object_event 5, 1, SPRITE_POKE_BALL, SPRITEMOVEDATA_STRENGTH_BOULDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, GoldenrodWaterDojoCheckKabutoPrizeScript, EVENT_BEAT_FLANNERY2

GoldenrodWaterDojoSignText:
	text "WATER DOJO"
	done

TrainerSwimmerFKayleeSeenText:
	text "We may not be"
	line "official yet, but"
	cont "that doesn't mean"
	cont "we're pushovers!"

	para "I'll show you that"
	line "we're for real! "
	done

TrainerSwimmerFKayleeBeatenText:
	text "Whoa! You're for"
	line "real too!"
	done

GoldenrodWaterDojoNoBadgeText:
	text "We don't have a"
	line "badge, but you"

	para "still win a prize"
	line "if you can defeat"
	cont "us all!"
	done

TrainerSwimmerMMathewSeenText:
	text "Hey kid! Let's"
	line "see what you've"
	cont "got!"
	done

TrainerSwimmerMMathewBeatenText:
	text "You're the real"
	line "deal, kid!"
	done

GoldenrodWaterDojoKeepGoingText:
	text "Ha, go on ahead."
	line "You've earned it."
	done

TrainerSwimmerFSusieSeenText:
	text "You seem tough! "

	para "We'll see who's"
	line "tougher! "
	done

TrainerSwimmerFSusieBeatenText:
	text "You've got what it"
	line "takes!"
	done

GoldenrodWaterDojoAlmostThereText:
	text "You're almost"
	line "there!"
	done

TrainerSwimmerMGeorgeSeenText:
	text "I'm KAI, the"
	line "GYM LEADER."

	para "If you can beat me"
	line "you'll win your"

	para "choice of a rare"
	line "WATER #MON."

	para "Let's get it"
	line "started!"
	done

TrainerSwimmerMGeorgeBeatenText:
	text "So much power!"
	line "You earned it!"
	done

GoldenrodWaterDojoChoosePrizeText:
	text "Go on and choose"
	line "one of those"
	cont "#BALLs."

	para "OMANYTE or KABUTO,"
	line "choose wisely!"
	done

TrainerSwimmerFKaylee:
	trainer SWIMMERF, KAYLEE, EVENT_BEAT_SWIMMERF_DENISE, TrainerSwimmerFKayleeSeenText, TrainerSwimmerFKayleeBeatenText, 0, TrainerSwimmerFKayleeScript

TrainerSwimmerFKayleeScript:
	jumptextfaceplayer GoldenrodWaterDojoNoBadgeText

TrainerSwimmerMMathew:
	trainer SWIMMERM, MATHEW, EVENT_BEAT_SWIMMERF_SUSIE, TrainerSwimmerMMathewSeenText, TrainerSwimmerMMathewBeatenText, 0, TrainerSwimmerMMathewScript

TrainerSwimmerMMathewScript:
	jumptextfaceplayer GoldenrodWaterDojoKeepGoingText

TrainerSwimmerFSusie:
	trainer SWIMMERF, SUSIE, EVENT_BEAT_SWIMMERF_PAULA, TrainerSwimmerFSusieSeenText, TrainerSwimmerFSusieBeatenText, 0, TrainerSwimmerFSusieScript

TrainerSwimmerFSusieScript:
	jumptextfaceplayer GoldenrodWaterDojoAlmostThereText

TrainerSwimmerMGeorge:
	trainer SWIMMERM, GEORGE, EVENT_BEAT_SWIMMERF_ELAINE, TrainerSwimmerMGeorgeSeenText, TrainerSwimmerMGeorgeBeatenText, 0, TrainerSwimmerMGeorgeScript

TrainerSwimmerMGeorgeScript:
	jumptextfaceplayer GoldenrodWaterDojoChoosePrizeText

GoldenrodWaterDojoSign:
	jumptext GoldenrodWaterDojoSignText

GoldenrodWaterDojoOmanytePromptText:
	text "So, you want"
	line "OMANYTE?"
	done

GoldenrodWaterDojoKabutoPromptText:
	text "So, you want"
	line "KABUTO?"
	done

GoldenrodWaterDojoReceivedOmanyteText:
	text "<PLAYER> received"
	line "OMANYTE!"
	done

GoldenrodWaterDojoReceivedKabutoText:
	text "<PLAYER> received"
	line "KABUTO!"
	done

GoldenrodWaterDojoAlreadyChoseText:
	text "Better not get"
	line "greedy."
	done

GoldenrodWaterDojoChooseOmanyteScript:
	checkevent EVENT_BEAT_FLANNERY2
	iftrue GoldenrodWaterDojoAlreadyChoseScript
	writetext GoldenrodWaterDojoOmanytePromptText
	promptbutton
	yesorno
	iffalse GoldenrodWaterDojoCancelOmanyteScript
	writetext GoldenrodWaterDojoReceivedOmanyteText
	promptbutton
	givepoke OMANYTE, 20, NO_ITEM, 0
	disappear GOLDENRODWATERDOJO_OMANYTE
	setevent EVENT_BEAT_FLANNERY1

GoldenrodWaterDojoCancelOmanyteScript:
	closetext
	end

GoldenrodWaterDojoAlreadyChoseScript:
	writetext GoldenrodWaterDojoAlreadyChoseText
	waitbutton
	closetext
	end

GoldenrodWaterDojoChooseKabutoScript:
	checkevent EVENT_BEAT_FLANNERY1
	iftrue GoldenrodWaterDojoAlreadyChoseScript
	writetext GoldenrodWaterDojoKabutoPromptText
	promptbutton
	yesorno
	iffalse GoldenrodWaterDojoCancelKabutoScript
	writetext GoldenrodWaterDojoReceivedKabutoText
	promptbutton
	givepoke KABUTO, 20, NO_ITEM, 0
	disappear GOLDENRODWATERDOJO_KABUTO
	setevent EVENT_BEAT_FLANNERY2

GoldenrodWaterDojoCancelKabutoScript:
	closetext
	end

GoldenrodWaterDojoPartyFullText:
	text "Your party is"
	line "full."
	done

GoldenrodWaterDojoPartyFullScript:
	opentext
	writetext GoldenrodWaterDojoPartyFullText
	waitbutton
	closetext
	end

GoldenrodWaterDojoCheckOmanytePrizeScript:
	opentext
	checkevent EVENT_BEAT_FLANNERY2
	iftrue GoldenrodWaterDojoAlreadyChoseScript
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, GoldenrodWaterDojoPartyFullScript
	sjump GoldenrodWaterDojoChooseOmanyteScript

GoldenrodWaterDojoCheckKabutoPrizeScript:
	opentext
	checkevent EVENT_BEAT_FLANNERY1
	iftrue GoldenrodWaterDojoAlreadyChoseScript
	readvar VAR_PARTYCOUNT
	ifequal PARTY_LENGTH, GoldenrodWaterDojoPartyFullScript
	sjump GoldenrodWaterDojoChooseKabutoScript
