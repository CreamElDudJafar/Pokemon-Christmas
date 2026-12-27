Route43Cave_MapScripts:
Route43Cave_MapEvents:
	db 0, 0

	def_warp_events
	warp_event 9, 15, ROUTE_43, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event 9, 9, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerCooltrainerMJake, -1
	object_event 10, 4, SPRITE_BIG_SNORLAX, SPRITEMOVEDATA_BIGDOLLSYM, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route43CavePokeDollScript, -1
	object_event 4, 11, SPRITE_SURFING_PIKACHU, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_SCRIPT, 0, Route43CavePokeDollScript, -1

Route43CaveBattleAdviceText:
	text "That's the key to"
	line "being a good"
	cont "trainer."

	para "Never stop raising"
	line "#MON, that's my"
	cont "philosophy."

	para "Like my QUILAVA-"
	line "I raised it from"
	cont "an EGG my starter"
	cont "had. "

	para "But I can tell"
	line "you're that kind"
	cont "of trainer too. "

	para "Good luck on your"
	line "journey, <PLAYER>!"
	done

Route43CavePokeDollText:
	text "It's a #DOLL."
	done

TrainerCooltrainerMJake:
	trainer COOLTRAINERM, JAKE, EVENT_BEAT_COOLTRAINERM_JAKE, TrainerCooltrainerMJakeSeenText, TrainerCooltrainerMJakeBeatenText, 0, TrainerCooltrainerMJakeScript

TrainerCooltrainerMJakeScript:
	faceplayer
	opentext
	writetext Route43CaveBattleAdviceText
	waitbutton
	closetext
	end

Route43CavePokeDollScript:
	jumptext Route43CavePokeDollText
