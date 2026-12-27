BattleTowerGate_MapScripts:
	def_scene_scripts

	def_callbacks

BattleTowerGateOfficerScript:
	jumptextfaceplayer BattleTowerGateOfficerText

BattleTowerGateOfficerText:
	text "Welcome!"
	done

BattleTowerGate_MapEvents:
	db 0, 0

	def_warp_events
	warp_event 4, 7, ROUTE_40, 1
	warp_event 5, 7, ROUTE_40, 1
	warp_event 4, 0, BATTLE_TOWER_1F, 1
	warp_event 5, 0, BATTLE_TOWER_1F, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 0, 3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTowerGateOfficerScript, -1
	object_event 1, 6, SPRITE_GAMEBOY_KID, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTowerGatePracticeMachinesScript, -1
	object_event 6, 4, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTowerGateRareItemsScript, -1

BattleTowerGateRareItemsScript:
	jumptextfaceplayer BattleTowerGateRareItemsText

BattleTowerGatePracticeMachinesScript:
	faceplayer
	opentext
	checkflag ENGINE_RISINGBADGE
	iftrue BattleTowerGatePracticeMachinesReadyScript
	writetext BattleTowerGatePracticeMachinesClosedText
	waitbutton
	closetext
	end

BattleTowerGatePracticeMachinesReadyScript:
	writetext BattleTowerGatePracticeMachinesReadyText
	waitbutton
	closetext
	end

BattleTowerGateRareItemsText:
	text "A few people sell"
	line "rare items for"

	para "COINS outside the"
	line "BATTLE TOWER."
	done

BattleTowerGatePracticeMachinesClosedText:
	text "I hope they get"
	line "the PRACTICE"
	cont "BATTLE MACHINES"
	cont "running soon!"
	done

BattleTowerGatePracticeMachinesReadyText:
	text "Hey, they got the"
	line "BATTLE MACHINES"
	cont "running!"

	para "Now I can earn"
	line "free COINS!"
	done
