	object_const_def
	const ECRUTEAKTINTOWERBACKENTRANCE_OFFICER
	const ECRUTEAKTINTOWERBACKENTRANCE_ROCKET

EcruteakTinTowerBackEntrance_MapScripts:
	def_scene_scripts

	def_callbacks

EcruteakTinTowerBackEntrance_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 4, 7, SILVER_CAVE_OUTSIDE, 3
	warp_event 5, 7, SILVER_CAVE_OUTSIDE, 3
	warp_event 4, 0, OLIVINE_LIGHTHOUSE_2F, 3
	warp_event 5, 0, OLIVINE_LIGHTHOUSE_2F, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, EcruteakTinTowerBackEntranceAfterAttackScript, EVENT_OLIVINE_GYM_JASMINE
	object_event 4, 4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM12, EVENT_JASMINE_EXPLAINED_AMPHYS_SICKNESS

EcruteakTinTowerBackEntranceAfterAttackScript:
	jumptextfaceplayer EcruteakTinTowerBackEntranceAfterAttackText

TrainerGruntM12Script:
	opentext
	writetext EcruteakTinTowerBackEntranceRecognizePlayerText
	waitbutton
	closetext
	applymovement ECRUTEAKTINTOWERBACKENTRANCE_ROCKET, EcruteakTinTowerBackEntranceRocketWalksNorthMovement
	disappear ECRUTEAKTINTOWERBACKENTRANCE_ROCKET
	playsound SFX_ENTER_DOOR
	waitsfx
	end

	db "QQQQQQ"

EcruteakTinTowerBackEntranceRocketWalksNorthMovement:
	step UP
	step UP
	step UP
	step UP
	step_end

EcruteakTinTowerBackEntranceAfterAttackText:
	text "After that attack"
	line "from TEAM ROCKET,"

	para "we've increased"
	line "security here."

	para "They won't steal"
	line "any #MON on my"
	cont "watch!"
	done

EcruteakTinTowerBackEntranceRecognizePlayerText:
	text "Wait, I've heard"
	line "about you."

	para "Yeah! The boss"
	line "warned us about a"
	cont "kid named <PLAYER>."

	para "I have to go warn"
	line "the others!"
	done

TrainerGruntM12SeenText:
	text "Hey kid, you"
	line "scared?"

	para "You should be!"
	done

TrainerGruntM12BeatenText:
	text "There's no way"
	line "this could happen!"
	done

TrainerGruntM12:
	trainer GRUNTM, GRUNTM_12, EVENT_JASMINE_EXPLAINED_AMPHYS_SICKNESS, TrainerGruntM12SeenText, TrainerGruntM12BeatenText, 0, TrainerGruntM12Script
