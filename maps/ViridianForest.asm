	object_const_def
	const VIRIDIANFOREST_POKE_BALL
	const VIRIDIANFOREST_POKE_BALL2
	const VIRIDIANFOREST_ROCKET
	const VIRIDIANFOREST_GIOVANNI
	const VIRIDIANFOREST_FRUIT_TREE
	const VIRIDIANFOREST_COOLTRAINER_F
	const VIRIDIANFOREST_BUG_CATCHER
	const VIRIDIANFOREST_LASS

Route2FruitTree:
	fruittree FRUITTREE_ROUTE_2

Route2HiddenMaxEther:
	hiddenitem MAX_ETHER, EVENT_ROUTE_2_HIDDEN_MAX_ETHER

Route2HiddenFullHeal:
	hiddenitem FULL_HEAL, EVENT_ROUTE_2_HIDDEN_FULL_HEAL

Route2HiddenFullRestore:
	hiddenitem FULL_RESTORE, EVENT_ROUTE_2_HIDDEN_FULL_RESTORE

Route2HiddenRevive:
	hiddenitem REVIVE, EVENT_ROUTE_2_HIDDEN_REVIVE

ViridianForest_MapScripts:
ViridianForest_MapEvents:
	def_scene_scripts
	def_callbacks

	def_warp_events
	warp_event 1, 5, ROUTE_2_GATE, 6
	warp_event 17, 53, ROUTE_2_GATE, 8
	warp_event 16, 53, ROUTE_2_GATE, 8

	def_coord_events

	def_bg_events
	bg_event 2, 8, BGEVENT_READ, ViridianForestSign
	bg_event 14, 30, BGEVENT_READ, ViridianForestShrine

	def_object_events
	object_event 2, 36, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestBrightPowder, EVENT_ROUTE_2_DIRE_HIT
	object_event 2, 47, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ViridianForestLightBall, EVENT_ROUTE_2_MAX_POTION
	object_event 13, 32, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ViridianForestRocketScript, EVENT_GIOVANNI_IN_CINNABAR
	object_event 14, 32, SPRITE_GIOVANNI, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_GIOVANNI_IN_CINNABAR
	object_event 29, 10, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route2FruitTree, -1
	object_event 15, 22, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_TRAINER, 3, ViridianForestTrainerCarol, -1
	object_event 29, 25, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerBugCatcherDoug, -1
	object_event 26, 47, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 0, -1, -1, PAL_OW_BLUE, OBJECTTYPE_TRAINER, 0, TrainerLassMichelle, -1

ViridianForestRocketScript:
	showemote EMOTE_SHOCK, PLAYER, 15
	opentext
	writetext ViridianForestWrongShrineText
	waitbutton
	closetext
	turnobject VIRIDIANFOREST_GIOVANNI, LEFT
	opentext
	writetext ViridianForestFakeShrineText
	waitbutton
	closetext
	showemote EMOTE_SHOCK, VIRIDIANFOREST_GIOVANNI, 15
	opentext
	writetext ViridianForestBehindYouText
	waitbutton
	closetext
	turnobject VIRIDIANFOREST_ROCKET, LEFT
	showemote EMOTE_SHOCK, VIRIDIANFOREST_ROCKET, 15
	turnobject VIRIDIANFOREST_ROCKET, RIGHT
	opentext
	writetext ViridianForestEscapeText
	waitbutton
	closetext
	playsound SFX_WARP_TO
	applymovement VIRIDIANFOREST_ROCKET, ViridianForestTeleportMovement
	disappear VIRIDIANFOREST_ROCKET
	playsound SFX_WARP_TO
	applymovement VIRIDIANFOREST_GIOVANNI, ViridianForestTeleportMovement
	disappear VIRIDIANFOREST_GIOVANNI
	clearevent EVENT_VIRIDIAN_GYM_GIOVANNI
	end

ViridianForestTeleportMovement:
	teleport_from
	step_end

ViridianForestWrongShrineText:
	text "This doesn't look"
	line "right at all."
	done

ViridianForestFakeShrineText:
	text "You fool! This"
	line "shrine isn't even"
	cont "for CELEBI!"

	para "We can't use this"
	line "at all!"
	done

ViridianForestBehindYouText:
	text "Wait, who is that"
	line "behind you?"
	done

ViridianForestEscapeText:
	text "Looks like we've"
	line "been spotted!"

	para "Boss, let's go!"
	done

ViridianForestTrainerCarolSeenText:
	text "Hey! A trainer!"
	done

ViridianForestTrainerCarolBeatenText:
	text "Darn, that didn't"
	line "cut it."
	done

ViridianForestCarolAfterBattleText:
	text "Guess I should've"
	line "minded my own"
	cont "business."
	done

TrainerBugCatcherDougSeenText:
	text "Let me show you my"
	line "#MON!"
	done

TrainerBugCatcherDougBeatenText:
	text "Maybe I should"
	line "find a SCYTHER."
	done

BugCatcherDougForestAfterBattleText:
	text "I hear BUGSY over"
	line "in JOHTO mains"
	cont "with SCYTHER."

	para "I want to be just"
	line "like him!"
	done

TrainerLassMichelleSeenText:
	text "Ah! You startled"
	line "me!"
	done

TrainerLassMichelleBeatenText:
	text "Wow, you're pretty"
	line "tough!"
	done

ViridianForestLassMichelleAfterBattleText:
	text "It's really dark"
	line "in the forest."

	para "You shouldn't be"
	line "sneaking up on"
	cont "people like that!"
	done

ViridianForestSignText:
	text "VIRIDIAN FOREST"

	para "PEWTER CITY to"
	line "VIRIDIAN CITY"
	done

ViridianForestShrineText:
	text "It resembles the"
	line "CELEBI SHRINE in"
	cont "ILEX FOREST."

	para "It is only a cheap"
	line "imitation, though."
	done

ViridianForestSign:
	jumptext ViridianForestSignText

ViridianForestShrine:
	jumptext ViridianForestShrineText

ViridianForestTrainerCarol:
	trainer COOLTRAINERF, CAROL, EVENT_ROUTE_2_HIDDEN_MAX_ETHER, ViridianForestTrainerCarolSeenText, ViridianForestTrainerCarolBeatenText, 0, ViridianForestTrainerCarolScript

ViridianForestTrainerCarolScript:
	jumptextfaceplayer ViridianForestCarolAfterBattleText

TrainerBugCatcherDoug:
	trainer BUG_CATCHER, DOUG, EVENT_ROUTE_2_HIDDEN_FULL_HEAL, TrainerBugCatcherDougSeenText, TrainerBugCatcherDougBeatenText, 0, TrainerBugCatcherDougScript

TrainerBugCatcherDougScript:
	jumptextfaceplayer BugCatcherDougForestAfterBattleText

TrainerLassMichelle:
	trainer LASS, MICHELLE, EVENT_ROUTE_2_HIDDEN_FULL_RESTORE, TrainerLassMichelleSeenText, TrainerLassMichelleBeatenText, 0, TrainerLassMichelleScript

TrainerLassMichelleScript:
	jumptextfaceplayer ViridianForestLassMichelleAfterBattleText
