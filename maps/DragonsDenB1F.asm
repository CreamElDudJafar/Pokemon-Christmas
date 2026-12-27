	object_const_def
	const DRAGONSDENB1F_POKE_BALL1
	const DRAGONSDENB1F_ROCKET
	const DRAGONSDENB1F_ROCKET2
	const DRAGONSDENB1F_ROCKET3
	const DRAGONSDENB1F_ROCKET_GIRL
	const DRAGONSDENB1F_ROCKET4
	const DRAGONSDENB1F_ROCKET_GIRL2
	const DRAGONSDENB1F_ROCKET_GIRL3
	const DRAGONSDENB1F_ROCKET5
	const DRAGONSDENB1F_CLAIR

DragonsDenB1F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, DragonsDenB1FCheckRivalCallback

DragonsDenB1FCheckRivalCallback:
	endcallback

	checkevent EVENT_BEAT_RIVAL_IN_MT_MOON
	iftrue DragonsDenB1FCheckRivalCallback_CheckDay
	disappear DRAGONSDENB1F_ROCKET2
	endcallback

DragonsDenB1FCheckRivalCallback_CheckDay:
	readvar VAR_WEEKDAY
	ifequal TUESDAY, DragonsDenB1FCheckRivalCallback_AppearRival
	ifequal THURSDAY, DragonsDenB1FCheckRivalCallback_AppearRival
	disappear DRAGONSDENB1F_ROCKET2
	endcallback

DragonsDenB1FCheckRivalCallback_AppearRival:
	appear DRAGONSDENB1F_ROCKET2
	endcallback
	giveitem DRAGON_FANG
	iffalse DragonsDenB1FDragonFangScript_BagFullDragonFang
	disappear DRAGONSDENB1F_POKE_BALL1
	opentext
	getitemname STRING_BUFFER_3, DRAGON_FANG
	writetext Text_FoundDragonFang
	playsound SFX_ITEM
	waitsfx
	itemnotify
	closetext
	readvar VAR_FACING
	ifequal RIGHT, DragonsDenB1FDragonFangScript_next
	sjump DragonsDenB1FDragonFangScript_next2

DragonsDenB1FDragonFangScript_next:
	moveobject DRAGONSDENB1F_ROCKET, 34, 21

DragonsDenB1FDragonFangScript_next2:
	appear DRAGONSDENB1F_ROCKET
	applymovement DRAGONSDENB1F_ROCKET, MovementDragonsDen_ClairWalksToYou
	turnobject PLAYER, DOWN
	opentext
	writetext ClairText_GiveDragonbreathDragonDen
	promptbutton
	waitsfx
	writetext DragonShrinePlayerReceivedRisingBadgeText
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_RISINGBADGE
	specialphonecall SPECIALCALL_MASTERBALL
	writetext DragonShrineRisingBadgeExplanationText
	promptbutton
	verbosegiveitem TM_DRAGONBREATH
	iffalse DragonsDenB1FDragonFangScript_ClairLastText
	setevent EVENT_GOT_TM24_DRAGONBREATH
	writetext ClairText_DescribeDragonbreathDragonDen
	promptbutton
	sjump DragonsDenB1FDragonFangScript_ClairLastText

DragonsDenB1FDragonFangScript_ClairLastText:
	writetext ClairText_CollectedAllBadges
	waitbutton
	closetext
	applymovement DRAGONSDENB1F_ROCKET, MovementDragonsDen_ClairWalksAway
	disappear DRAGONSDENB1F_ROCKET
	end

DragonsDenB1FDragonFangScript_BagFullDragonFang:
	opentext
	getitemname STRING_BUFFER_3, DRAGON_FANG
	writetext Text_FoundDragonFang
	promptbutton
	writetext Text_NoRoomForDragonFang
	waitbutton
	closetext
	end
	playmusic MUSIC_LASS_ENCOUNTER
	faceplayer
	opentext
	checkevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	iftrue DragonsDenB1FRivalScript_RivalTalkAgain
	writetext RivalText_Training1
	waitbutton
	closetext
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	special RestartMapMusic
	end

DragonsDenB1FRivalScript_RivalTalkAgain:
	writetext RivalText_Training2
	waitbutton
	closetext
	special RestartMapMusic
	end

DragonShrineSignpost:
	jumptext DragonShrineSignpostText

DragonsDenB1FHiddenRevive:
	hiddenitem REVIVE, EVENT_DRAGONS_DEN_B1F_HIDDEN_REVIVE

DragonsDenB1FHiddenMaxPotion:
	hiddenitem MAX_POTION, EVENT_DRAGONS_DEN_B1F_HIDDEN_MAX_POTION

DragonsDenB1FHiddenMaxElixer:
	hiddenitem MAX_ELIXER, EVENT_DRAGONS_DEN_B1F_HIDDEN_MAX_ELIXER

MovementDragonsDen_ClairWalksToYou:
	step UP
	step UP
	step UP
	step UP
	step_end

MovementDragonsDen_ClairWalksAway:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

ClairText_GiveDragonbreathDragonDen:
	text "CLAIR: All right."
	line "I recognize your"

	para "true power. This"
	line "BADGE is yours."
	done

DragonShrinePlayerReceivedRisingBadgeText:
	text "<PLAYER> received"
	line "RISINGBADGE."
	done

DragonShrineRisingBadgeExplanationText:
	text "RISINGBADGE will"
	line "enable your"

	para "#MON to use the"
	line "move for climbing"
	cont "waterfalls."

	para "Also, all #MON"
	line "will recognize you"

	para "as a trainer and"
	line "obey your every"

	para "command without"
	line "question."

	para "I also want you to"
	line "have this TM."
	done

Text_ReceivedTM24: ; unreferenced
	text "<PLAYER> received"
	line "TM24."
	done

ClairText_DescribeDragonbreathDragonDen:
	text "That contains"
	line "DRAGONBREATH."

	para "No, it doesn't"
	line "have anything to"
	cont "do with my breath."

	para "If you don't want"
	line "it, you don't have"
	cont "to take it."
	done

ClairText_CollectedAllBadges:
	text "So, you've col-"
	line "lected all the"
	cont "BADGES."

	para "Your destination"
	line "is the #MON"

	para "LEAGUE in INDIGO"
	line "PLATEAU."

	para "Do you know how to"
	line "get there?"

	para "From here, go to"
	line "NEW BARK TOWN."

	para "Then SURF east."
	line "The route there is"
	cont "very tough."

	para "Don't you dare"
	line "lose at the #-"
	cont "MON LEAGUE!"

	para "If you do, I'll"
	line "feel even worse"

	para "about having lost"
	line "to you!"
	done

DragonShrineSignpostText:
	text "DRAGON SHRINE"

	para "A shrine honoring"
	line "the dragon #MON"

	para "said to have lived"
	line "in DRAGON'S DEN."
	done

RivalText_Training1:
	text "Hi, <PLAYER>!"

	para "Oh, no I don't"
	line "want to battle"
	cont "right now."

	para "I came to visit"
	line "this visit this"
	cont "shrine here."

	para "This place really"
	line "shows how dedi-"
	cont "cated people are"
	cont "to #MON."

	para "It's so amazing. "
	done

RivalText_Training2:
	text "I love visiting  "
	line "this shrine here. "
	done

Text_FoundDragonFang:
	text "<PLAYER> found a"
	line "@"
	text_ram wStringBuffer3
	text "!"
	done

Text_NoRoomForDragonFang:
	text "But <PLAYER> can't"
	line "carry any more"
	cont "items."
	done

DragonsDenB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 21, 3, DRAGONS_DEN_1F, 3
	warp_event 19, 29, OLIVINE_PORT, 1

	def_coord_events

	def_bg_events
	bg_event 18, 30, BGEVENT_READ, DragonShrineSignpost
	bg_event 31,  4, BGEVENT_ITEM, DragonsDenB1FHiddenRevive
	bg_event 21, 17, BGEVENT_ITEM, DragonsDenB1FHiddenMaxPotion
	bg_event 31, 15, BGEVENT_ITEM, DragonsDenB1FHiddenMaxElixer

	def_object_events
	object_event 35, 8, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, DragonsDenB1FDragonFang, EVENT_DRAGONS_DEN_B1F_DRAGON_FANG
	object_event 19, 30, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DragonsDenB1FRocketWarningScript, EVENT_CLEARED_DRAGONS_DEN_ROCKETS
	object_event 23, 30, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_RIGHT, 2, 2, -1, -1, 0, OBJECTTYPE_TRAINER, 2, DragonsDenB1FGruntM8, EVENT_CLEARED_DRAGONS_DEN_ROCKETS
	object_event 24, 4, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntM3, EVENT_CLEARED_DRAGONS_DEN_ROCKETS
	object_event 18, 4, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerGruntF2, EVENT_CLEARED_DRAGONS_DEN_ROCKETS
	object_event 18, 24, SPRITE_ROCKET, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, DragonsDenB1FGruntM9, EVENT_CLEARED_DRAGONS_DEN_ROCKETS
	object_event 9, 22, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, DragonsDenB1FGruntF3, EVENT_CLEARED_DRAGONS_DEN_ROCKETS
	object_event 34, 16, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerGruntF4, EVENT_CLEARED_DRAGONS_DEN_ROCKETS
	object_event 35, 11, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerExecutiveM1, EVENT_CLEARED_DRAGONS_DEN_ROCKETS
	object_event 34, 11, SPRITE_CLAIR, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_CLEARED_DRAGONS_DEN_ROCKETS

DragonsDenB1FDragonFang:
	itemball DRAGON_FANG

DragonsDenB1FRocketWarningScript:
	jumptextfaceplayer DragonsDenB1FRocketWarningText

TrainerGruntM3Script:
	endifjustbattled
	jumptextfaceplayer DragonsDenB1FRocketImpatientText

TrainerGruntF2Script:
	endifjustbattled
	jumptextfaceplayer DragonsDenB1FRocketDefeatedText

TrainerGruntF3Script:
	endifjustbattled
	jumptextfaceplayer DragonsDenB1FRocketDragonArmyText

DragonsDenB1FGruntM8Script:
	endifjustbattled
	jumptextfaceplayer DragonsDenB1FRocketStoleDragonText

TrainerGruntF4Script:
	endifjustbattled
	jumptextfaceplayer DragonsDenB1FRocketThreatText

DragonsDenB1FGruntM9Script:
	endifjustbattled
	jumptextfaceplayer DragonsDenB1FRocketBoastText

TrainerExecutiveM1Script:
	faceplayer
	opentext
	writetext DragonsDenB1FRocketSurrendersText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	clearevent EVENT_GOLDENROD_CITY_CIVILIANS
	clearevent EVENT_BLACKTHORN_CITY_SUPER_NERD_DOES_NOT_BLOCK_GYM
	setevent EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	setevent EVENT_BLACKTHORN_CITY_SUPER_NERD_BLOCKS_GYM
	disappear DRAGONSDENB1F_ROCKET
	disappear DRAGONSDENB1F_ROCKET2
	disappear DRAGONSDENB1F_ROCKET3
	disappear DRAGONSDENB1F_ROCKET_GIRL
	disappear DRAGONSDENB1F_ROCKET4
	disappear DRAGONSDENB1F_ROCKET_GIRL2
	disappear DRAGONSDENB1F_ROCKET_GIRL3
	disappear DRAGONSDENB1F_ROCKET5
	pause 15
	special FadeInFromBlack
	applymovement DRAGONSDENB1F_CLAIR, DragonsDenB1FClairApproachesMovement
	opentext
	writetext DragonsDenB1FThanksForStoppingThugsText
	waitbutton
	closetext
	applymovement PLAYER, DragonsDenB1FPlayerFacesClairMovement
	applymovement DRAGONSDENB1F_CLAIR, DragonsDenB1FClairLeavesMovement
	disappear DRAGONSDENB1F_CLAIR
	end

DragonsDenB1FClairApproachesMovement:
	step RIGHT
	step DOWN
	step DOWN
	step_end

DragonsDenB1FPlayerFacesClairMovement:
	step DOWN
	step DOWN
	step LEFT
	turn_head RIGHT
	step_end

DragonsDenB1FClairLeavesMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

DragonsDenB1FRocketWarningText:
	text "Scram, kid!"

	para "There's nothing in"
	line "this shrine for"
	cont "you!"
	done

TrainerGruntM3SeenText:
	text "Hold it right"
	line "there, you brat!"

	para "We can't have you"
	line "getting in the way"
	cont "of our work!"
	done

TrainerGruntM3BeatenText:
	text "Gah! No! This"
	line "can't be happening"
	cont "again!"
	done

DragonsDenB1FRocketImpatientText:
	text "Don't stand there"
	line "looking all smug."
	done

TrainerGruntF2SeenText:
	text "You'll never get"
	line "past both of us."

	para "There's no way!"

	para "The two of us are"
	line "unstoppable."
	done

TrainerGruntF2BeatenText:
	text "Inconceivable!"
	done

DragonsDenB1FRocketDefeatedText:
	text "Great, kid. Don't"
	line "get cocky!"
	done

TrainerGruntF3SeenText:
	text "Dragon #MON are"
	line "crazy strong."

	para "The BOSS is gonna"
	line "love the haul we"
	cont "bring in!"
	done

TrainerGruntF3BeatenText:
	text "No! I can't lose"
	line "to a kid!"
	done

DragonsDenB1FRocketDragonArmyText:
	text "With an army of"
	line "Dragons, TEAM"
	cont "ROCKET would be"
	cont "unstoppable."
	done

DragonsDenB1FGruntM8SeenText:
	text "That DRAGON ELDER"
	line "in the shrine is a"
	cont "chump."

	para "He hid before we"
	line "could get to him."

	para "I'm gonna take my"
	line "frustration out on"
	cont "you instead!"
	done

DragonsDenB1FGruntM8BeatenText:
	text "That didn't work"
	line "at all!"

	para "Now I'm beyond"
	line "frustrated!"
	done

DragonsDenB1FRocketStoleDragonText:
	text "At least I snagged"
	line "one of the DRAGON"
	cont "ELDER's TMs."
	done

TrainerGruntF4SeenText:
	text "Hold it, punk!"

	para "That's the end of"
	line "the road for you!"
	done

TrainerGruntF4BeatenText:
	text "Tch, fine. Go on."
	line "I'm just a GRUNT."

	para "You'll never beat"
	line "an ADMIN!"
	done

DragonsDenB1FRocketThreatText:
	text "You're in for a"
	line "world of hurt up"
	cont "there."
	done

DragonsDenB1FGruntM9SeenText:
	text "Hey! You aren't"
	line "supposed to be in"
	cont "here!"
	done

DragonsDenB1FGruntM9BeatenText:
	text "No way! This can't"
	line "be happening!"
	done

DragonsDenB1FRocketBoastText:
	text "You'll never stop"
	line "all of us."
	done

TrainerExecutiveM1SeenText:
	text "Who do you think"
	line "you are, punk?"

	para "Coming in here"
	line "like this, messing"
	cont "up our operation."

	para "Here's a newsflash"
	line "for ya kid."
	cont "We're TEAM ROCKET!"

	para "And we won't let"
	line "some random kid"
	cont "put a stop to us"
	cont "this time."

	para "Since the GRUNTS"
	line "couldn't handle"
	cont "this, I'll take"
	cont "you out myself!"
	done

TrainerExecutiveM1BeatenText:
	text "What the?! How?!"

	para "How is it possible"
	line "that I was beaten"
	cont "by a kid?!"
	done

DragonsDenB1FRocketSurrendersText:
	text "Fine, you beat me."
	line "I'll admit it."

	para "This doesn't mean"
	line "anything though."

	para "It's only a minor"
	line "setback in the"
	cont "master plan."

	para "Just because we"
	line "stop hunting for"
	cont "Dragons doesn't"
	cont "mean we're gone."

	para "Trust me, you"
	line "haven't seen the"
	cont "last of TEAM"
	cont "ROCKET!"
	done

DragonsDenB1FThanksForStoppingThugsText:
	text "Thank you for"
	line "taking care of"
	cont "those thugs."

	para "Disrespecting the"
	line "sacred DRAGON's"
	cont "DEN…"

	para "TEAM ROCKET have"
	line "reached a new low"

	para "in their search"
	line "for power."

	para "Oh, I forgot to"
	line "introduce myself."

	para "I'm CLAIR, the"
	line "leader of the"
	cont "BLACKTHORN GYM."

	para "I was doing some"
	line "endurance training"

	para "and it left my"
	line "#MON too tired"

	para "to fend off those"
	line "ROCKETS."

	para "Now that the"
	line "DRAGON's DEN is"

	para "safe again, I must"
	line "return to the GYM."

	para "I look forward to"
	line "seeing you there."
	done

TrainerGruntM3:
	trainer GRUNTM, GRUNTM_3, EVENT_TEAM_ROCKET_BASE_B1F_HYPER_POTION, TrainerGruntM3SeenText, TrainerGruntM3BeatenText, 0, TrainerGruntM3Script

TrainerGruntF2:
	trainer GRUNTF, GRUNTF_2, EVENT_TEAM_ROCKET_BASE_B1F_NUGGET, TrainerGruntF2SeenText, TrainerGruntF2BeatenText, 0, TrainerGruntF2Script

DragonsDenB1FGruntF3:
	trainer GRUNTF, GRUNTF_3, EVENT_TEAM_ROCKET_BASE_B1F_X_ACCURACY, TrainerGruntF3SeenText, TrainerGruntF3BeatenText, 0, TrainerGruntF3Script

DragonsDenB1FGruntM8:
	trainer GRUNTM, GRUNTM_8, EVENT_TEAM_ROCKET_BASE_B2F_TM_THIEF, DragonsDenB1FGruntM8SeenText, DragonsDenB1FGruntM8BeatenText, 0, DragonsDenB1FGruntM8Script

TrainerGruntF4:
	trainer GRUNTF, GRUNTF_4, EVENT_TEAM_ROCKET_BASE_B3F_FULL_HEAL, TrainerGruntF4SeenText, TrainerGruntF4BeatenText, 0, TrainerGruntF4Script

DragonsDenB1FGruntM9:
	trainer GRUNTM, GRUNTM_9, EVENT_TEAM_ROCKET_BASE_B3F_DIRE_HIT, DragonsDenB1FGruntM9SeenText, DragonsDenB1FGruntM9BeatenText, 0, DragonsDenB1FGruntM9Script

TrainerExecutiveM1:
	trainer EXECUTIVEM, EXECUTIVEM_1, EVENT_TEAM_ROCKET_BASE_B3F_PROTEIN, TrainerExecutiveM1SeenText, TrainerExecutiveM1BeatenText, 0, TrainerExecutiveM1Script
