IcePath1F_MapScripts:
	def_scene_scripts

	def_callbacks

IcePath1FHMWaterfall:
	itemball HM_WATERFALL

IcePath1FPPUp:
	itemball PP_UP

IcePath1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4, 19, ROUTE_44, 1
	warp_event 36, 27, BLACKTHORN_CITY, 7
	warp_event 37,  5, ICE_PATH_B1F, 1
	warp_event 37, 13, ICE_PATH_B1F, 7

	def_coord_events

	def_bg_events

	def_object_events
	object_event 31,  7, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, IcePath1FHMWaterfall, EVENT_GOT_HM07_WATERFALL
	object_event 18, 16, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, IcePath1FPPUp, EVENT_ICE_PATH_1F_PP_UP_BALL
	object_event 29, 3, SPRITE_ROCKER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_OW_BLUE, OBJECTTYPE_TRAINER, 1, TrainerBoarderGeorge, -1
	object_event 20, 3, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerBeautyJaclyn, -1
	object_event 23, 19, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerBeautyJulie, -1
	object_event 10, 15, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_PINK, OBJECTTYPE_TRAINER, 2, TrainerSkierTrisha, -1

TrainerSkierTrishaBeatenText:
	text "Darn…"
	done

IcePath1FSkierTrishaAfterBattleText:
	text "Oh well, back to"
	line "skiing!"
	done

TrainerSkierTrishaScript:
	endifjustbattled
	jumptextfaceplayer IcePath1FSkierTrishaAfterBattleText

TrainerBeautyJulieSeenText:
	text "Want to meet my"
	line "#MON?"

	para "They're super cute"
	line "like me!"
	done

TrainerBeautyJulieBeatenText:
	text "But… I…"
	done

IcePath1FBeautyJulieAfterBattleText:
	text "I don't do much"
	line "battling, really."
	done

TrainerBeautyJulieScript:
	endifjustbattled
	jumptextfaceplayer IcePath1FBeautyJulieAfterBattleText

TrainerBeautyJaclynBeatenText:
	text "I should have worn"
	line "something warmer…"

	para "How about a battle"
	line "to warm up?"
	done

TrainerBeautyJaclynText:
	text "Yep, that did it!"
	done

IcePath1FBeautyJaclynAfterBattleText:
	text "Ugh, now I have to"
	line "go back out on the"
	cont "ice."
	done

TrainerBeautyJaclynScript:
	endifjustbattled
	jumptextfaceplayer IcePath1FBeautyJaclynAfterBattleText

TrainerBoarderGeorgeSeenText:
	text "Whoa!"
	done

TrainerBoarderGeorgeBeatenText:
	text "I just wiped out…"
	done

IcePath1FBoarderGeorgeAfterBattleText:
	text "Snowboarding is so"
	line "rad!"
	done

TrainerBoarderGeorgeScript:
	endifjustbattled
	jumptextfaceplayer IcePath1FBoarderGeorgeAfterBattleText

TrainerSkierTrisha:
	trainer SKIER, SKIER_TRISHA, EVENT_BEAT_SKIER_TRISHA, TrainerSkierTrishaSeenText, TrainerSkierTrishaBeatenText, 0, TrainerSkierTrishaScript

TrainerBeautyJulie:
	trainer BEAUTY, JULIE, EVENT_BEAT_BEAUTY_JULIE_IN_ICE_PATH, TrainerBeautyJulieSeenText, TrainerBeautyJulieBeatenText, 0, TrainerBeautyJulieScript

TrainerBeautyJaclyn:
	trainer BEAUTY, JACLYN, EVENT_BEAT_BEAUTY_JACLYN_IN_ICE_PATH, TrainerBeautyJaclynBeatenText, TrainerBeautyJaclynText, 0, TrainerBeautyJaclynScript

TrainerBoarderGeorge:
	trainer BOARDER, BOARDER_GEORGE, EVENT_BEAT_BOARDER_GEORGE, TrainerBoarderGeorgeSeenText, TrainerBoarderGeorgeBeatenText, 0, TrainerBoarderGeorgeScript

TrainerBoarderAlanSeenText:
	text "I think I'm lost."
	done

TrainerBoarderAlanBeatenText:
	text "You sure seem to"
	line "know what you're"
	cont "doing."
	done
