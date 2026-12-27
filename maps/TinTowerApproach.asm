	object_const_def
	const TINTOWERAPPROACH_TWIN
	const TINTOWERAPPROACH_ROCKY
	const TINTOWERAPPROACH_POKE_BALL
	const TINTOWERAPPROACH_SAGE1
	const TINTOWERAPPROACH_SAGE2

TinTowerApproach_MapScripts:
	def_scene_scripts

	def_callbacks

TinTowerApproachTeruTeruBozuScript:
	jumptext TinTowerApproachTeruTeruBozuText

TinTowerApproachTwinRockyScript:
	jumptextfaceplayer TinTowerApproachTwinRockyText

TinTowerApproachRockyScript:
	opentext
	writetext TinTowerApproachRockyCryText
	cry ZIGZAGOON
	waitbutton
	closetext
	end

TinTowerApproachSageMortyRequiredScript:
	jumptextfaceplayer TinTowerApproachSageMortyRequiredText

TinTowerApproachSageHoOhScript:
	jumptextfaceplayer TinTowerApproachSageHoOhText

TinTowerApproachAwakening:
	itemball AWAKENING

TinTowerApproachTeruTeruBozuText:
	text "It's a Teru Teru"
	line "Bozu doll."
	done

TinTowerApproachTwinRockyText:
	text "My ZIGZAGOON is"
	line "named ROCKY!"

	para "He helps me shoo"
	line "away ghosts."
	done

TinTowerApproachRockyCryText:
	text "ROCKY: Zagoon!"
	done

TinTowerApproachSageMortyRequiredText:
	text "This way leads to"
	line "TIN TOWER."

	para "Only trainers who"
	line "have defeated"
	cont "MORTY may enter."
	done

TinTowerApproachSageHoOhText:
	text "The legendary"
	line "HO-OH roosts atop"
	cont "this tower."
	done

TinTowerApproach_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 5, 31, ECRUTEAK_CITY, 6
	warp_event 6, 31, ECRUTEAK_CITY, 7
	warp_event 5, 25, ECRUTEAK_TIN_TOWER_ENTRANCE, 1
	warp_event 35, 15, TIN_TOWER_1F, 1

	def_coord_events

	def_bg_events
	bg_event 6, 25, BGEVENT_READ, TinTowerApproachTeruTeruBozuScript

	def_object_events
	object_event 8, 26, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTowerApproachTwinRockyScript, -1
	object_event 9, 26, SPRITE_GROWLITHE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_OW_BROWN, OBJECTTYPE_SCRIPT, 0, TinTowerApproachRockyScript, -1
	object_event 1, 24, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, TinTowerApproachAwakening, EVENT_ECRUTEAK_CITY_HIDDEN_HYPER_POTION
	object_event 37, 19, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTowerApproachSageHoOhScript, -1
	object_event 33, 19, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TinTowerApproachSageMortyRequiredScript, EVENT_BEAT_MORTY
