OlivineLighthouse3F_MapScripts:
	def_scene_scripts

	def_callbacks

	trainer BIRD_KEEPER, THEO, EVENT_BEAT_BIRD_KEEPER_THEO, BirdKeeperTheoSeenText, BirdKeeperTheoBeatenText, 0, TrainerBirdKeeperTheo_Script

TrainerBirdKeeperTheo_Script:
	endifjustbattled
	opentext
	writetext BirdKeeperTheoAfterBattleText
	waitbutton
	closetext
	end
	trainer GENTLEMAN, PRESTON, EVENT_BEAT_GENTLEMAN_PRESTON, GentlemanPrestonSeenText, GentlemanPrestonBeatenText, 0, TrainerGentlemanPreston_Script

TrainerGentlemanPreston_Script:
	endifjustbattled
	opentext
	writetext GentlemanPrestonAfterBattleText
	waitbutton
	closetext
	end
	trainer SAILOR, TERRELL, EVENT_BEAT_SAILOR_TERRELL, SailorTerrellSeenText, SailorTerrellBeatenText, 0, TrainerSailorTerrell_Script

TrainerSailorTerrell_Script:
	endifjustbattled
	opentext
	writetext SailorTerrellAfterBattleText
	waitbutton
	closetext
	end
	itemball ETHER

BirdKeeperTheoSeenText:
	text "Why are you here?"
	line "Are you just going"

	para "to gawk? I suggest"
	line "that you leave!"
	done

BirdKeeperTheoBeatenText:
	text "You really are"
	line "concerned…"
	done

BirdKeeperTheoAfterBattleText:
	text "How the heck do"
	line "you go up?"

	para "I want to visit"
	line "the sick #MON,"

	para "but I can't get up"
	line "there…"
	done

SailorTerrellSeenText:
	text "Sailors are both"
	line "kind and strong."
	cont "How about you?"
	done

SailorTerrellBeatenText:
	text "You are both kind"
	line "and strong…"
	done

SailorTerrellAfterBattleText:
	text "Every time I come"
	line "back to OLIVINE, I"
	cont "visit the GYM."

	para "The GYM LEADER's"
	line "#MON type has"

	para "changed without me"
	line "noticing."
	done

GentlemanPrestonSeenText:
	text "I travel the world"
	line "to train my #-"
	cont "MON. I wish to"
	cont "battle with you."
	done

GentlemanPrestonBeatenText:
	text "…sigh… I must"
	line "train some more…"
	done

GentlemanPrestonAfterBattleText:
	text "JASMINE used to"
	line "use rock #MON"
	cont "like ONIX."
	done

OlivineLighthouse3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 7, 2, OLIVINE_LIGHTHOUSE_2F, 5
	warp_event 7, 3, OLIVINE_LIGHTHOUSE_2F, 6
	warp_event 32, 26, OLIVINE_LIGHTHOUSE_6F, 1
	warp_event 32, 27, OLIVINE_LIGHTHOUSE_6F, 2

	def_coord_events

	def_bg_events
	bg_event 13, 7, BGEVENT_READ, OlivineLighthouse3FSouthIsleWoodsSignScript
	bg_event 23, 29, BGEVENT_READ, OlivineLighthouse3FSouthIsleWoodsSignScript

	def_object_events
	object_event 17, 6, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM32, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event 29, 15, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_TRAINER, 1, TrainerGruntF7, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event 2, 25, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_TRAINER, 3, TrainerGruntF8, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event 23, 26, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGruntM33, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event 18, 21, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, OlivineLighthouse3FIncense, EVENT_TALKED_TO_SEAFOAM_GYM_GUIDE_ONCE

OlivineLighthouse3FRarePokemonText:
	text "I haven't seen any"
	line "rare #MON here"
	cont "at all."
	done

TrainerGruntM32Script:
	endifjustbattled
	jumptextfaceplayer OlivineLighthouse3FRarePokemonText

OlivineLighthouse3FRocketGloatingText:
	text "You want to gloat"
	line "just because you"
	cont "beat a grunt?"

	para "Go on ahead. The"
	line "admins out there"
	cont "don't play around!"
	done

TrainerGruntM33Script:
	endifjustbattled
	jumptextfaceplayer OlivineLighthouse3FRocketGloatingText

OlivineLighthouse3FStillSearchingText:
	text "And we still"
	line "haven't found what"
	cont "we're lookin' for…"
	done

TrainerGruntF7Script:
	endifjustbattled
	jumptextfaceplayer OlivineLighthouse3FStillSearchingText

OlivineLighthouse3FRocketDefeatedText:
	text "So what, you beat"
	line "me then try to"
	cont "chat me up?"

	para "That's not gonna"
	line "work."
	done

TrainerGruntF8Script:
	endifjustbattled
	jumptextfaceplayer OlivineLighthouse3FRocketDefeatedText

OlivineLighthouse3FIncense:
	itemball INCENSE

TrainerGruntM32:
	trainer GRUNTM, GRUNTM_32, EVENT_MET_COPYCAT_FOUND_OUT_ABOUT_LOST_ITEM, TrainerGruntM32SeenText, TrainerGruntM32BeatenText, 0, TrainerGruntM32Script

TrainerGruntM33:
	trainer GRUNTM, GRUNTM_33, EVENT_RETURNED_LOST_ITEM_TO_COPYCAT, TrainerGruntM33SeenText, TrainerGruntM33BeatenText, 0, TrainerGruntM33Script

TrainerGruntF7:
	trainer GRUNTF, GRUNTF_7, EVENT_GOT_PASS_FROM_COPYCAT, TrainerGruntF7SeenText, TrainerGruntF7BeatenText, 0, TrainerGruntF7Script

TrainerGruntF8:
	trainer GRUNTF, GRUNTF_8, EVENT_GOT_LOST_ITEM_FROM_FAN_CLUB, TrainerGruntF8SeenText, TrainerGruntF8BeatenText, 0, TrainerGruntF8Script

OlivineLighthouse3FSouthIsleWoodsSignScript:
	jumptext OlivineLighthouse3FSouthIsleWoodsSignText

OlivineLighthouse3FSouthIsleWoodsSignText:
	text "SOUTH ISLE WOODS"
	done
