	object_const_def
	const CIANWOODSAFARIZONE_RECEPTIONIST
	const CIANWOODSAFARIZONE_RIVAL

CianwoodSafariZone_MapScripts:
	def_scene_scripts

	def_callbacks

CianwoodSafariZoneSignText:
	text "Everything is"
	line "Thrilling!"

	para "Explore to Find"
	line "Wild #MON!"

	para "WARDEN BAOBA's"
	line "SAFARI ZONE"
	done

CianwoodSafariZoneGuideText:
	text "Did you know?"

	para "There's a SAFARI"
	line "ZONE just around"
	cont "the corner."

	para "It's really fun!"
	done

CianwoodSafariZoneRoute47ClosedText:
	text "nfortunately,"
	line "ROUTE 47 is too"
	cont "icy to travel."

	para "You should come"
	line "back by in the"
	cont "Spring!"
	done

CianwoodSafariZoneSign:
	jumptext CianwoodSafariZoneSignText

CianwoodSafariZoneGuideScript:
	jumptextfaceplayer CianwoodSafariZoneGuideText

TrainerCooltrainerMJakeSeenText:
	text "Yo, <PLAYER>!"
	line "It's been a while!"

	para "It was what, like"
	line "a year ago last"
	cont "time I saw you? "

	para "Good to see you"
	line "became a trainer"
	cont "too. "

	para "So, what are we"
	line "wasting time for? "

	para "Let's have a"
	line "battle! "
	done

TrainerCooltrainerMJakeBeatenText:
	text "Whoa! You're good!"
	done

CianwoodSafariZone_MapEvents:
	db 0, 0

	def_warp_events
	warp_event 32, 18, CIANWOOD_CITY, 7
	warp_event 19, 29, CIANWOOD_SAFARI_PARK, 1
	warp_event 7, 9, CIANWOOD_SAFARI_PARK, 2
	warp_event 3, 3, CIANWOOD_SAFARI_ZONE, 7
	warp_event 5, 21, CIANWOOD_SAFARI_PARK, 3
	warp_event 7, 21, CIANWOOD_SAFARI_ZONE, 9
	warp_event 3, 19, CIANWOOD_SAFARI_ZONE, 4
	warp_event 5, 33, CIANWOOD_SAFARI_PARK, 4
	warp_event 7, 29, CIANWOOD_SAFARI_ZONE, 6

	def_coord_events

	def_bg_events
	bg_event 29, 15, BGEVENT_READ, CianwoodSafariZoneSign
	bg_event 30, 21, BGEVENT_ITEM, CianwoodSafariZoneHiddenItem

	def_object_events
	object_event 26, 15, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodSafariZoneGuideScript, -1
	object_event 28, 18, SPRITE_RIVAL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerRival1Totodile, EVENT_OLIVINE_LIGHTHOUSE_5F_HIDDEN_HYPER_POTION

CianwoodSafariZoneHiddenItem:
	hiddenitem HEART_SCALE, EVENT_BEAT_SWIMMERF_WENDY

TrainerRival1Totodile:
	trainer RIVAL1, RIVAL1_1_TOTODILE, EVENT_OLIVINE_LIGHTHOUSE_5F_HIDDEN_HYPER_POTION, TrainerRival1TotodileSeenText, TrainerRival1TotodileBeatenText, 0, TrainerRival1TotodileScript

TrainerRival1TotodileScript:
	opentext
	writetext CianwoodSafariZoneRivalAdviceText
	waitbutton
	closetext
	applymovement PLAYER, CianwoodSafariZonePlayerTurnsBackMovement
	applymovement CIANWOODSAFARIZONE_RIVAL, CianwoodSafariZoneRivalStepsRightMovement
	disappear CIANWOODSAFARIZONE_RIVAL
	special WaitSFX
	playsound SFX_EXIT_BUILDING
	end

CianwoodSafariZonePlayerTurnsBackMovement:
	step UP
	turn_head DOWN
	step_end

CianwoodSafariZoneRivalStepsRightMovement:
	step RIGHT
	step_end

TrainerRival1TotodileSeenText:
	text "<RIVAL>: Oh, hey"
	line "<PLAYER>!"

	para "I was just coming"
	line "back from the"
	cont "SAFARI ZONE."

	para "Let me show you my"
	line "new #MON!"
	done

TrainerRival1TotodileBeatenText:
	text "Hmm, guess that"
	line "wasn't enough."
	done

CianwoodSafariZoneRivalAdviceText:
	text "<RIVAL>: You need"
	line "to check out the"
	cont "SAFARI ZONE!"

	para "They're doing this"
	line "thing called a"
	cont "FRIEND SAFARI."

	para "Different kinds of"
	line "#MON show up"

	para "based on whose"
	line "SAFARI you choose!"

	para "Anyway, I need to"
	line "get going."

	para "See ya, <PLAYER>!"
	done
