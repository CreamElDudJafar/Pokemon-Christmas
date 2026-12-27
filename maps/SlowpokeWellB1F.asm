	object_const_def
	const SLOWPOKEWELLB1F_ROCKET1
	const SLOWPOKEWELLB1F_ROCKET_GIRL
	const SLOWPOKEWELLB1F_ROCKET3
	const SLOWPOKEWELLB1F_ROCKET_GIRL2
	const SLOWPOKEWELLB1F_BIRD
	const SLOWPOKEWELLB1F_BIRD2
	const SLOWPOKEWELLB1F_KURT
	const SLOWPOKEWELLB1F_BIRD3
	const SLOWPOKEWELLB1F_POKE_BALL

SlowpokeWellB1F_MapScripts:
	def_scene_scripts

	def_callbacks

SlowpokeWellB1FKurtScript:
	jumptextfaceplayer SlowpokeWellB1FKurtText

TrainerGruntM29:
	trainer GRUNTM, GRUNTM_29, EVENT_BEAT_ROCKET_GRUNTM_29, GruntM29SeenText, GruntM29BeatenText, 0, TrainerGruntM29Script

TrainerGruntM29Script:
	endifjustbattled
	opentext
	writetext GruntM29AfterBattleText
	waitbutton
	closetext
	end

TrainerExecutiveFAdmin:
	trainer EXECUTIVEF, EXECUTIVEF_ADMIN, EVENT_BEAT_ROCKET_GRUNTM_1, GruntM1SeenText, GruntM1BeatenText, 0, TrainerExecutiveFAdminScript

TrainerExecutiveFAdminScript:
	opentext
	writetext TrainerGruntM1WhenTalkText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear SLOWPOKEWELLB1F_ROCKET1
	disappear SLOWPOKEWELLB1F_ROCKET_GIRL
	disappear SLOWPOKEWELLB1F_ROCKET3
	disappear SLOWPOKEWELLB1F_ROCKET_GIRL2
	pause 15
	special FadeInFromBlack
	disappear SLOWPOKEWELLB1F_KURT
	moveobject SLOWPOKEWELLB1F_KURT, 10, 4
	appear SLOWPOKEWELLB1F_KURT
	applymovement SLOWPOKEWELLB1F_KURT, SlowpokeWellB1FKurtWalksSoutheastMovement
	turnobject PLAYER, UP
	opentext
	writetext KurtLeaveSlowpokeWellText
	waitbutton
	closetext
	setevent EVENT_CLEARED_SLOWPOKE_WELL
	variablesprite SPRITE_AZALEA_ROCKET, SPRITE_RIVAL
	setmapscene AZALEA_TOWN, SCENE_AZALEATOWN_RIVAL_BATTLE
	clearevent EVENT_ILEX_FOREST_APPRENTICE
	clearevent EVENT_ILEX_FOREST_FARFETCHD_1
	setevent EVENT_CHARCOAL_KILN_FARFETCH_D
	setevent EVENT_CHARCOAL_KILN_APPRENTICE
	setevent EVENT_SLOWPOKE_WELL_SLOWPOKES
	setevent EVENT_SLOWPOKE_WELL_KURT
	clearevent EVENT_AZALEA_TOWN_SLOWPOKES
	clearevent EVENT_KURTS_HOUSE_SLOWPOKE
	clearevent EVENT_KURTS_HOUSE_KURT_1
	special FadeOutToWhite
	special HealParty
	pause 15
	warp KURTS_HOUSE, 3, 3
	end

TrainerGruntM2:
	trainer GRUNTM, GRUNTM_2, EVENT_BEAT_ROCKET_GRUNTM_2, GruntM2SeenText, GruntM2BeatenText, 0, TrainerGruntM2Script

TrainerGruntM2Script:
	endifjustbattled
	opentext
	writetext GruntM2AfterBattleText
	waitbutton
	closetext
	end

TrainerGruntF1:
	trainer GRUNTF, GRUNTF_1, EVENT_BEAT_ROCKET_GRUNTF_1, GruntF1SeenText, GruntF1BeatenText, 0, TrainerGruntF1Script

TrainerGruntF1Script:
	endifjustbattled
	opentext
	writetext GruntF1AfterBattleText
	waitbutton
	closetext
	end

SlowpokeWellB1FSlowpokeWithMailScript:
	faceplayer
	opentext
	cry DELIBIRD
	writetext SlowpokeWellB1FSlowpokeWithMailText
	yesorno
	iftrue SlowpokeWellB1FSlowpokeWithMailScript_ReadMail
	closetext
	end

SlowpokeWellB1FSlowpokeWithMailScript_ReadMail:
	writetext SlowpokeWellB1FSlowpokeMailText
	waitbutton
	closetext
	end

SlowpokeWellB1FTaillessSlowpokeScript:
	faceplayer
	opentext
	cry DELIBIRD
	writetext SlowpokeWellB1FTaillessSlowpokeText
	waitbutton
	closetext
	end

SlowpokeWellB1FSuperPotion:
	itemball SUPER_POTION

SlowpokeWellB1FKurtWalksSoutheastMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end
	step_end
	step UP
	step_sleep 8
	step_sleep 8
	step_sleep 8
	turn_head LEFT
	step_end

SlowpokeWellB1FKurtText:
	text "KURT: Hey there,"
	line "<PLAYER>!"

	para "The guards out"
	line "there took off"
	cont "when I shouted at"
	cont "them."

	para "But my #MON"
	line "are old, like me."

	para "They're not strong"
	line "enough to take on"
	cont "TEAM ROCKET these"
	cont "days. "

	para "<PLAYER>, I know"
	line "you can teach them"
	cont "a thing or two in"
	cont "my place. "

	para "I need you to save"
	line "those DELIBIRD and"
	cont "save Christmas! "
	done

KurtLeaveSlowpokeWellText:
	text "KURT: Way to go,"
	line "<PLAYER>! "

	para "TEAM ROCKET has"
	line "taken off, and the"
	cont "DELIBIRD are safe!"

	para "Let's go back! "
	done

GruntM29SeenText:
	text "What, surprised to"
	line "see TEAM ROCKET?"

	para "That's funny,"
	line "thinking we all"

	para "disbanded over the"
	line "summer."

	para "This is just the"
	line "start of our come"
	cont "back tour."

	para "I'll show you what"
	line "we've got!"
	done

GruntM29BeatenText:
	text "Don't think you're"
	line "so tough."
	done

GruntM29AfterBattleText:
	text "Sure, we've been"
	line "stealing presents"

	para "off DELIBIRD and"
	line "selling them."

	para "Everything we do"
	line "is for profit."

	para "That's right!"
	line "We're TEAM ROCKET,"

	para "and we'll do any-"
	line "thing for money!"
	done

GruntM1SeenText:
	text "What do you want?"

	para "If you interrupt"
	line "our work, don't"
	cont "expect any mercy!"
	done

GruntM1BeatenText:
	text "You did OK today,"
	line "punk, but wait"
	cont "'til next time!"
	done

TrainerGruntM1WhenTalkText:
	text "This is bigger"
	line "than you think,"
	cont "kid."

	para "Sure, we're taking"
	line "presents, but that"
	cont "isn't all."

	para "It's all part of"
	line "the BOSS's plan."

	para "You'll find out"
	line "soon enough! "
	done

GruntM2SeenText:
	text "Oh, you're gonna"
	line "stop us from"
	cont "stealing presents?"

	para "Don't make me"
	line "laugh kid."

	para "Let's go!"
	done

GruntM2BeatenText:
	text "Just…"
	line "Too strong…"
	done

GruntM2AfterBattleText:
	text "We weren't warned"
	line "about punks like "
	cont "you when I joined."

	para "This is so"
	line "embarrassing. "
	done

GruntF1SeenText:
	text "Stop taking gifts?"

	para "Yeah, just try to"
	line "defeat all of us!"
	done

GruntF1BeatenText:
	text "You rotten brat!"
	done

GruntF1AfterBattleText:
	text "The BOSS wants us"
	line "to steal gifts,"
	cont "we do it."

	para "That's how it is."
	done

SlowpokeWellB1FSlowpokeWithMailText:
	text "A DELIBIRD without"
	line "any presents… "

	para "Huh? It has MAIL."
	line "Read it?"
	done

SlowpokeWellB1FSlowpokeMailText:
	text "<PLAYER> read the"
	line "MAIL. "

	para "Dear SANTA,"

	para "I want a PONYTA,"
	line "and a BICYCLE,"
	cont "and a 3DS! "

	para "Love, Cindy "
	done

SlowpokeWellB1FTaillessSlowpokeText:
	text "A DELIBIRD without"
	line "any presents… "
	done

SlowpokeWellB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 4, 15, AZALEA_TOWN, 6
	warp_event 17, 3, SLOWPOKE_WELL_B2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 8, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerGruntM29, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event 15, 9, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerExecutiveFAdmin, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event 13, 6, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerGruntM2, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event 6, 2, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerGruntF1, EVENT_SLOWPOKE_WELL_ROCKETS
	object_event 15, 8, SPRITE_BIRD, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FSlowpokeWithMailScript, EVENT_SLOWPOKE_WELL_SLOWPOKES
	object_event 13, 9, SPRITE_BIRD, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FTaillessSlowpokeScript, EVENT_SLOWPOKE_WELL_SLOWPOKES
	object_event 3, 14, SPRITE_KURT, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FKurtScript, EVENT_SLOWPOKE_WELL_KURT
	object_event 9, 6, SPRITE_BIRD, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SlowpokeWellB1FTaillessSlowpokeScript, EVENT_SLOWPOKE_WELL_SLOWPOKES
	object_event 16, 13, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SlowpokeWellB1FSuperPotion, EVENT_SLOWPOKE_WELL_B1F_SUPER_POTION
