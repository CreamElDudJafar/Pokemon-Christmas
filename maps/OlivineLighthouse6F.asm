	object_const_def
	const OLIVINELIGHTHOUSE6F_JASMINE
	const OLIVINELIGHTHOUSE6F_ROCKET
	const OLIVINELIGHTHOUSE6F_POKE_BALL

OlivineLighthouse6F_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineLighthouse6FSuperPotion:
	itemball SUPER_POTION

OlivineLighthouse6F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 2, 8, OLIVINE_LIGHTHOUSE_3F, 3
	warp_event 2, 9, OLIVINE_LIGHTHOUSE_3F, 4
	warp_event 3, 15, OLIVINE_LIGHTHOUSE_3F, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 3, 17, SPRITE_JASMINE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_UNCOVERED_STAIRCASE_IN_MAHOGANY_MART
	object_event 4, 17, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerExecutiveMAdmin, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event 0, 28, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, OlivineLighthouse6FSuperPotion, EVENT_OLIVINE_LIGHTHOUSE_6F_SUPER_POTION

TrainerExecutiveMAdminBeatenText:
	text "This… This can't"
	line "be!"
	done

OlivineLighthouse6FRocketDefeatedText:
	text "This has all been"
	line "a waste of time."

	para "How did I expect"
	line "to get a legendary"
	cont "#MON if some"
	cont "random kid can"
	cont "beat me?"

	para "But trust me, you"
	line "haven't seen the"
	cont "last of us!"
	done

OlivineLighthouse6FJasmineThanksText:
	text "JASMINE: Oh, thank"
	line "you for saving me."

	para "I was visiting the"
	line "shrine ruins here,"
	cont "when he jumped me."

	para "He blamed me for"
	line "scaring off a rare"
	cont "#MON from here."

	para "It was strange,"
	line "that #MON isn't"
	cont "usually seen near"
	cont "this shrine."

	para "But thanks to you,"
	line "I'm free to go."

	para "I need to get back"
	line "to my GYM over in"
	cont "OLIVINE CITY."

	para "You should come by"
	line "for a battle!"
	done

OlivineLighthouse6FJasmineApproachesMovement:
	step DOWN
	step DOWN
	step RIGHT
	turn_head DOWN
	step_end

OlivineLighthouse6FPlayerFacesUpMovement:
	step DOWN
	turn_head UP
	step_end

OlivineLighthouse6FJasmineLeavesMovement:
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step UP
	step UP
	step UP
	step_end

TrainerExecutiveMAdminScript:
	faceplayer
	opentext
	writetext OlivineLighthouse6FRocketDefeatedText
	waitbutton
	closetext
	special FadeOutToWhite
	disappear OLIVINELIGHTHOUSE6F_ROCKET
	special FadeInFromWhite
	applymovement OLIVINELIGHTHOUSE6F_JASMINE, OlivineLighthouse6FJasmineApproachesMovement
	opentext
	writetext OlivineLighthouse6FJasmineThanksText
	waitbutton
	closetext
	applymovement PLAYER, OlivineLighthouse6FPlayerFacesUpMovement
	applymovement OLIVINELIGHTHOUSE6F_JASMINE, OlivineLighthouse6FJasmineLeavesMovement
	disappear OLIVINELIGHTHOUSE6F_JASMINE
	clearevent EVENT_OLIVINE_GYM_JASMINE
	end

TrainerExecutiveMAdmin:
	trainer EXECUTIVEM, EXECUTIVEM_ADMIN, EVENT_EXPLODING_TRAP_21, TrainerExecutiveMAdminSeenText, TrainerExecutiveMAdminBeatenText, 0, TrainerExecutiveMAdminScript
