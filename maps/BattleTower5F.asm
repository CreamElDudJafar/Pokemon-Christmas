	object_const_def
	const BATTLETOWER5F_DIRECTOR
	const BATTLETOWER5F_ROCKET
	const BATTLETOWER5F_ROCKET_GIRL
	const BATTLETOWER5F_ROCKER

BattleTower5F_MapScripts:
	def_scene_scripts
	scene_script BattleTower5FNoop1Scene, SCENE_BATTLETOWER5F_FAKE_DIRECTOR
	scene_script BattleTower5FNoop2Scene, SCENE_BATTLETOWER5F_ROCKET_BOSS
	scene_script BattleTower5FNoop3Scene, SCENE_BATTLETOWER5F_NOOP

	def_callbacks

BattleTower5FNoop1Scene:
	end

BattleTower5FNoop2Scene:
	end

BattleTower5FNoop3Scene:
	end

FakeDirectorScript:
	turnobject BATTLETOWER5F_DIRECTOR, UP
	showemote EMOTE_SHOCK, BATTLETOWER5F_DIRECTOR, 15
	opentext
	writetext FakeDirectorTextBefore1
	waitbutton
	closetext
	applymovement BATTLETOWER5F_DIRECTOR, FakeDirectorMovement
	playmusic MUSIC_ROCKET_ENCOUNTER
	opentext
	writetext FakeDirectorTextBefore2
	waitbutton
	closetext
	winlosstext FakeDirectorWinText, 0
	setlasttalked BATTLETOWER5F_DIRECTOR
	loadtrainer EXECUTIVEM, EXECUTIVEM_3
	startbattle
	reloadmapafterbattle
	opentext
	writetext FakeDirectorTextAfter
	promptbutton
	verbosegiveitem BASEMENT_KEY, 1
	closetext
	setscene SCENE_BATTLETOWER5F_ROCKET_BOSS
	setevent EVENT_BEAT_ROCKET_EXECUTIVEM_3
	end

Director:
	faceplayer
	opentext
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue Director_TrueDirector
	writetext FakeDirectorTextAfter
	waitbutton
	closetext
	end

Director_TrueDirector:
	writetext BattleTower5FDirectorText
	waitbutton
	closetext
	end

TrainerExecutiveF1:
	trainer EXECUTIVEF, EXECUTIVEF_1, EVENT_BEAT_ROCKET_EXECUTIVEF_1, Executivef1SeenText, Executivef1BeatenText, 0, TrainerExecutiveF1Script

TrainerExecutiveF1Script:
	endifjustbattled
	opentext
	writetext Executivef1AfterBattleText
	waitbutton
	closetext
	end

BattleTower5FRocketBossScript:
	applymovement PLAYER, BattleTower5FPlayerTwoStepsLeftMovement
	playmusic MUSIC_ROCKET_ENCOUNTER
	turnobject BATTLETOWER5F_ROCKET, RIGHT
	opentext
	writetext BattleTower5FRocketBossBeforeText
	waitbutton
	closetext
	winlosstext BattleTower5FRocketBossWinText, 0
	setlasttalked BATTLETOWER5F_ROCKET
	loadtrainer EXECUTIVEM, EXECUTIVEM_1
	startbattle
	reloadmapafterbattle
	opentext
	writetext BattleTower5FRocketBossAfterText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear BATTLETOWER5F_ROCKET
	disappear BATTLETOWER5F_ROCKET_GIRL
	pause 15
	special FadeInFromBlack
	setevent EVENT_BEAT_ROCKET_EXECUTIVEM_1
	setevent EVENT_CLEARED_RADIO_TOWER
	clearflag ENGINE_ROCKETS_IN_RADIO_TOWER
	setevent EVENT_GOLDENROD_CITY_ROCKET_SCOUT
	setevent EVENT_GOLDENROD_CITY_ROCKET_TAKEOVER
	setevent EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	clearevent EVENT_MAHOGANY_MART_OWNERS
	clearflag ENGINE_ROCKETS_IN_MAHOGANY
	clearevent EVENT_GOLDENROD_CITY_CIVILIANS
	clearevent EVENT_RADIO_TOWER_CIVILIANS_AFTER
	setevent EVENT_BLACKTHORN_CITY_SUPER_NERD_BLOCKS_GYM
	clearevent EVENT_BLACKTHORN_CITY_SUPER_NERD_DOES_NOT_BLOCK_GYM
	special PlayMapMusic
	disappear BATTLETOWER5F_DIRECTOR
	moveobject BATTLETOWER5F_DIRECTOR, 12, 0
	appear BATTLETOWER5F_DIRECTOR
	applymovement BATTLETOWER5F_DIRECTOR, BattleTower5FDirectorWalksIn
	turnobject PLAYER, RIGHT
	opentext
	writetext BattleTower5FDirectorThankYouText
	promptbutton
	checkver
	iftrue BattleTower5FRocketBossScript_SilverWing
	verbosegiveitem GS_BALL, 1
	writetext BattleTower5FDirectorDescribeRainbowWingText
	waitbutton
	closetext
	setscene SCENE_BATTLETOWER5F_NOOP
	setevent EVENT_GOT_RAINBOW_WING
	setevent EVENT_TEAM_ROCKET_DISBANDED
	sjump BattleTower5FRocketBossScript_GotWing

BattleTower5FRocketBossScript_SilverWing:
	verbosegiveitem RAINBOW_WING, 1
	writetext BattleTower5FDirectorDescribeSilverWingText
	waitbutton
	closetext
	setscene SCENE_BATTLETOWER5F_NOOP
	setevent EVENT_GOT_SILVER_WING

BattleTower5FRocketBossScript_GotWing:
	applymovement BATTLETOWER5F_DIRECTOR, BattleTower5FDirectorWalksOut
	playsound SFX_EXIT_BUILDING
	disappear BATTLETOWER5F_DIRECTOR
	end

Ben:
	jumptextfaceplayer BenText

BattleTower5FDirectorsOfficeSign:
	jumptext BattleTower5FDirectorsOfficeSignText

BattleTower5FStudio1Sign:
	jumptext BattleTower5FStudio1SignText

BattleTower5FBookshelf:
	jumpstd MagazineBookshelfScript

FakeDirectorMovement:
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

BattleTower5FDirectorWalksIn:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step DOWN
	step LEFT
	step_end

BattleTower5FDirectorWalksOut:
	step RIGHT
	step UP
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

BattleTower5FPlayerTwoStepsLeftMovement:
	step LEFT
	step LEFT
	step_end

FakeDirectorTextBefore1:
	text "Y-you! You came to"
	line "rescue me?"
	done

FakeDirectorTextBefore2:
	text "Is that what you"
	line "were expecting?"

	para "Wrong!"
	line "I'm an imposter!"

	para "I pretended to be"
	line "the real thing to"

	para "prepare for our"
	line "takeover."

	para "Do you want to"
	line "know where we hid"
	cont "the real CHAIRMAN?"

	para "Sure, I'll tell"
	line "you. But only if"
	cont "you can beat me!"
	done

FakeDirectorWinText:
	text "OK, OK. I'll tell"
	line "you where he is."
	done

FakeDirectorTextAfter:
	text "We stashed the"
	line "real CHAIRMAN in"

	para "the STORE ROOM"
	line "downstairs. "

	para "It's at the right"
	line "side on the ground"
	cont "floor. "

	para "But I doubt you'll"
	line "make it! "
	done

Executivef1SeenText:
	text "So you managed to"
	line "make it this far,"
	cont "did you? "

	para "Well guess what! "
	line "I'm not gonna show"
	cont "you any mercy! "
	done

Executivef1BeatenText:
	text "This can't be"
	line "happening!"

	para "I fought hard, but"
	line "I still lost…"
	done

Executivef1AfterBattleText:
	text "<PLAYER>, isn't it?"

	para "A brat like you"
	line "won't appreciate"

	para "the magnificence"
	line "of TEAM ROCKET."

	para "That's too bad."
	line "I really admire"
	cont "your power."
	done

BattleTower5FRocketBossBeforeText:
	text "Oh? You managed to"
	line "get this far?"

	para "You must be quite"
	line "the trainer."

	para "We intend to take"
	line "over this BATTLE"

	para "TOWER and make a"
	line "come-back."

	para "Then we can show"
	line "GIOVANNI we aren't"

	para "a bunch of screw"
	line "ups like before!"

	para "Once GIOVANNI"
	line "comes back, we can"

	para "regain our former"
	line "glory once again!"

	para "You won't stop us"
	line "then! "
	done

BattleTower5FRocketBossWinText:
	text "No! Forgive me,"
	line "GIOVANNI!"
	done

BattleTower5FRocketBossAfterText:
	text "How could this be?"

	para "Our dreams have"
	line "come to naught."

	para "I wasn't up to the"
	line "task after all."

	para "Like GIOVANNI did"
	line "before me, I will"

	para "disband TEAM"
	line "ROCKET here today."

	para "Farewell."
	done

BattleTower5FDirectorThankYouText:
	text "CHAIRMAN: <PLAYER>,"
	line "thank you!"

	para "Your courageous"
	line "actions have saved"

	para "#MON nation-"
	line "wide."

	para "I know it's not"
	line "much, but please"
	cont "take this."
	done

BattleTower5FDirectorDescribeRainbowWingText:
	text "There used to be a"
	line "BATTLE FRONTIER"
	cont "out here."

	para "But it was old and"
	line "abandoned."

	para "So we replaced it"
	line "with our BATTLE"
	cont "TOWER."

	para "During the tear-"
	line "down, we found"
	cont "that in the"
	cont "process."

	para "I don't know what"
	line "it is, but it does"
	cont "look like a #-"
	cont "BALL."

	para "Maybe KURT over in"
	line "AZALEA TOWN will"
	cont "know what it does?"

	para "You should let him"
	line "take a look at it."

	para "OK, I better get "
	line "back to my office."
	done

BattleTower5FDirectorDescribeSilverWingText:
	text "There used to be a"
	line "tower right here"
	cont "in GOLDENROD CITY."

	para "But it was old and"
	line "creaky."

	para "So we replaced it"
	line "with our RADIO"
	cont "TOWER."

	para "During the tear-"
	line "down, we found"
	cont "that at the top."

	para "I heard that giant"
	line "#MON used to"

	para "fly over GOLDENROD"
	line "in the past."

	para "Maybe that fell"
	line "off a #MON."

	para "Maybe like the one"
	line "that appears at"

	para "WHIRL ISLANDS near"
	line "CIANWOOD."

	para "OK, I better go to"
	line "my OFFICE."
	done

BattleTower5FDirectorText:
	text "CHAIRMAN: Hello,"
	line "<PLAYER>!"

	para "You know, I love"
	line "#MON."

	para "I built the BATTLE"
	line "TOWER so I could"

	para "express my love"
	line "of #MON."

	para "It would be nice"
	line "if people enjoyed"
	cont "our facility."
	done

BenText:
	text "BOB: I'm not a "
	line "Trainer, myself. "
	done

BattleTower5FDirectorsOfficeSignText:
	text "4F CHAIRMAN'S"
	line "   OFFICE"
	done

BattleTower5FStudio1SignText:
	text "4F STUDIO 1"
	done

BattleTower5F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 1, 0, BATTLE_TOWER_4F, 1
	warp_event 13, 0, BATTLE_TOWER_4F, 3

	def_coord_events
	coord_event 0, 3, SCENE_BATTLETOWER5F_FAKE_DIRECTOR, FakeDirectorScript
	coord_event 16, 5, SCENE_BATTLETOWER5F_ROCKET_BOSS, BattleTower5FRocketBossScript

	def_bg_events
	bg_event 8, 0, BGEVENT_READ, BattleTower5FDirectorsOfficeSign
	bg_event 8, 0, BGEVENT_READ, BattleTower5FStudio1Sign
	bg_event 8, 0, BGEVENT_READ, BattleTower5FStudio1Sign
	bg_event 16,  1, BGEVENT_READ, BattleTower5FBookshelf
	bg_event 17,  1, BGEVENT_READ, BattleTower5FBookshelf

	def_object_events
	object_event  3,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Director, -1
	object_event 13, 5, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_CYNDAQUIL_POKEBALL_IN_ELMS_LAB
	object_event 17, 2, SPRITE_ROCKET_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerExecutiveF1, EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	object_event 13, 5, SPRITE_ROCKER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Ben, EVENT_RADIO_TOWER_CIVILIANS_AFTER
