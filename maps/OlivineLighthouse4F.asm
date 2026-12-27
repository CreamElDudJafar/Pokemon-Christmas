OlivineLighthouse4F_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineLighthouse4FLassConnie1:
	trainer LASS, CONNIE1, EVENT_BEAT_LASS_CONNIE, LassConnie1SeenText, LassConnie1BeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext LassConnie1AfterBattleText
	waitbutton
	closetext
	end
	trainer SAILOR, KENT, EVENT_BEAT_SAILOR_KENT, SailorKentSeenText, SailorKentBeatenText, 0, TrainerSailorKent_Script

TrainerSailorKent_Script:
	endifjustbattled
	opentext
	writetext SailorKentAfterBattleText
	waitbutton
	closetext
	end

SailorKentSeenText:
	text "JASMINE must be"
	line "worried sick about"
	cont "the #MON here."

	para "She won't even"
	line "smile these days."
	done

SailorKentBeatenText:
	text "I can't manage a"
	line "smile either…"
	done

SailorKentAfterBattleText:
	text "Speaking of sick,"
	line "I've heard there's"

	para "a good PHARMACY in"
	line "CIANWOOD."
	done

LassConnie1SeenText:
	text "JASMINE is this"
	line "city's GYM LEADER."

	para "I mean to bring"
	line "her back with me."

	para "Nobody had better"
	line "get in my way!"
	done

LassConnie1BeatenText:
	text "Aaack! My #MON!"
	done

LassConnie1AfterBattleText:
	text "Right. Anybody"
	line "would be worried"
	cont "if his or her own"
	cont "#MON were hurt."

	para "I'll pray for the"
	line "#MON here, so"

	para "JASMINE can come"
	line "back to the GYM."
	done

OlivineLighthouse4FCheckJasmineScript:
	faceplayer
	opentext
	checkevent EVENT_OLIVINE_GYM_JASMINE
	iffalse OlivineLighthouse4FNoRocketsScript
	writetext OlivineLighthouse4FStolenWeavileText
	waitbutton
	closetext
	end

OlivineLighthouse4FNoRocketsScript:
	writetext OlivineLighthouse4FNoRocketsText
	waitbutton
	closetext
	end

OlivineLighthouse4FWeavileCryScript:
	jumptext OlivineLighthouse4FWeavileCryText

OlivineLighthouse4FBideTutorScript:
	faceplayer
	setval BIDE
	farsjump MoveTutorScript

OlivineLighthouse4FQuickAttackTutorScript:
	faceplayer
	setval QUICK_ATTACK
	farsjump MoveTutorScript

OlivineLighthouse4FStolenWeavileText:
	text "Those stupid punks"
	line "took off with my"
	cont "WEAVILE!"

	para "If I get my hands"
	line "on one of them…"
	done

OlivineLighthouse4FNoRocketsText:
	text "No sign of TEAM"
	line "ROCKET, but my"

	para "WEAVILE found his"
	line "way home."

	para "What were TEAM"
	line "ROCKET even doing"
	cont "here, though?"

	para "I thought they"
	line "were disbanded"
	cont "this summer."
	done

OlivineLighthouse4FWeavileCryText:
	text "WEAVILE: Weavi!"
	done

TrainerGruntM32SeenText:
	text "Hold it!"

	para "We can't have some"
	line "snoopy kid getting"
	cont "in our way!"
	done

TrainerGruntM32BeatenText:
	text "You just got lucky"
	line "this time."
	done

TrainerGruntM33SeenText:
	text "So, you thought"
	line "you made it out of"
	cont "here?"

	para "NOPE! TEAM ROCKET."
	done

TrainerGruntM33BeatenText:
	text "My #MON failed"
	line "me."
	done

TrainerGruntF7SeenText:
	text "Where do you think"
	line "you're going?"
	done

TrainerGruntF7BeatenText:
	text "That was a cheap"
	line "shot!"
	done

TrainerGruntF8SeenText:
	text "Gah! The amount of"
	line "bugs in this tree"
	cont "is too damn high!"
	done

TrainerGruntF8BeatenText:
	text "Whatever, you'll"
	line "still never stop"
	cont "us!"
	done

TrainerExecutiveMAdminSeenText:
	text "Hold it right"
	line "there, kid."

	para "You don't have any"
	line "business here."

	para "This is between me"
	line "and my GYM LEADER"
	cont "friend here."

	para "What, you still"
	line "want to go?"

	para "So be it."
	done

OlivineLighthouse4F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 3, 17, OLIVINE_LIGHTHOUSE_2F, 1
	warp_event 4, 17, OLIVINE_LIGHTHOUSE_2F, 1
	warp_event 15, 7, SILVER_CAVE_ROOM_2, 2
	warp_event 16, 7, SILVER_CAVE_ROOM_2, 2

	def_coord_events

	def_bg_events
	bg_event 7, 3, BGEVENT_READ, ObjectEvent
	bg_event 8, 3, BGEVENT_READ, ObjectEvent

	def_object_events
	object_event 17, 3, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OlivineLighthouse4FQuickAttackTutorScript, EVENT_OLIVINE_GYM_JASMINE
	object_event 14, 3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, OlivineLighthouse4FBideTutorScript, EVENT_OLIVINE_GYM_JASMINE
	object_event 5, 13, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineLighthouse4FCheckJasmineScript, -1
	object_event 1, 15, SPRITE_GROWLITHE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineLighthouse4FWeavileCryScript, EVENT_OLIVINE_GYM_JASMINE
