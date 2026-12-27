IcePathB3F_MapScripts:
	def_scene_scripts

	def_callbacks

IcePathB3FNevermeltice:
	itemball NEVERMELTICE
	jumpstd SmashRockScript

IcePathB3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 3, 9, ICE_PATH_B2F_MAHOGANY_SIDE, 2
	warp_event 11, 15, ICE_PATH_B2F_BLACKTHORN_SIDE, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 7, 9, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, IcePathB3FNevermeltice, EVENT_ICE_PATH_B3F_NEVERMELTICE
	object_event 16, 5, SPRITE_VIRTUAL_BOY, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_OW_EMOTE, OBJECTTYPE_SCRIPT, 0, IcePathB3FIceRockScript, -1
	object_event 9, 12, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_BLUE, OBJECTTYPE_TRAINER, 2, TrainerBoarderJoe, -1
	object_event 12, 10, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_TRAINER, 2, TrainerSkierLeann, -1
	object_event 11, 5, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_TRAINER, 1, TrainerSkierMartina, -1

TrainerSkierTrishaSeenText:
	text "Oh, hey! It's a"
	line "trainer!"
	done

IcePathB3FSkierMartinaAfterBattleText:
	text "Actually, I'm just"
	line "not very good at"
	cont "battling."
	done

TrainerSkierMartinaScript:
	endifjustbattled
	jumptextfaceplayer IcePathB3FSkierMartinaAfterBattleText

TrainerSkierLeannSeenText:
	text "I'm a better"
	line "trainer than my"
	cont "sister is."
	done

TrainerSkierLeannBeatenText:
	text "…Apparently I'm"
	line "not good enough"
	cont "yet!"
	done

IcePathB3FSkierLeannAfterBattleText:
	text "Maybe I need a"
	line "change of scenery?"
	done

TrainerSkierLeannScript:
	endifjustbattled
	jumptextfaceplayer IcePathB3FSkierLeannAfterBattleText

TrainerBoarderJoeSeenText:
	text "Skiing on a hill"
	line "is boring."

	para "Cave skiing is"
	line "where its at!"
	done

TrainerBoarderJoeBeatenText:
	text "You're pretty"
	line "extreme too!"
	done

IcePathB3FBoarderJoeAfterBattleText:
	text "You gotta watch"
	line "out for these big"
	cont "ice blocks!"

	para "They'll mess you"
	line "up big time when"
	cont "you're boarding!"
	done

TrainerBoarderJoeScript:
	endifjustbattled
	jumptextfaceplayer IcePathB3FBoarderJoeAfterBattleText

TrainerSkierMartina:
	trainer SKIER, SKIER_MARTINA, EVENT_BEAT_SKIER_MARTINA, TrainerSkierMartinaSeenText, TrainerSkierMartinaBeatenText, 0, TrainerSkierMartinaScript

TrainerSkierLeann:
	trainer SKIER, SKIER_LEANN, EVENT_BEAT_SKIER_LEANN, TrainerSkierLeannSeenText, TrainerSkierLeannBeatenText, 0, TrainerSkierLeannScript

TrainerBoarderJoe:
	trainer BOARDER, BOARDER_JOE, EVENT_BEAT_BOARDER_JOE, TrainerBoarderJoeSeenText, TrainerBoarderJoeBeatenText, 0, TrainerBoarderJoeScript

IcePathB3FIceRockScript:
	opentext
	writetext IcePathB3FIceRockText
	yesorno
	iffalse IcePathB3FCloseIceRockScript
	callasm EvolveWithBicycle
	reloadmap
	closetext
	end

IcePathB3FCloseIceRockScript:
	closetext
	end

IcePathB3FIceRockText:
	text "It's a glowing,"
	line "icy stone."

	para "Expose a #MON"
	line "to it?"
	done
