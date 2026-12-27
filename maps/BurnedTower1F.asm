	object_const_def
	const BURNEDTOWER1F_BURGLAR_RICK
	const BURNEDTOWER1F_FIREBREATHER_NED
	const BURNEDTOWER1F_ROCK1
	const BURNEDTOWER1F_ROCK2
	const BURNEDTOWER1F_SABRINA
	const BURNEDTOWER1F_BURGLAR_DARRYL
	const BURNEDTOWER1F_POKE_BALL1
	const BURNEDTOWER1F_POKE_BALL2

BurnedTower1F_MapScripts:
	def_scene_scripts
	scene_script BurnedTower1FRivalBattleScene, SCENE_BURNEDTOWER1F_RIVAL_BATTLE
	scene_script BurnedTower1FNoop1Scene,       SCENE_BURNEDTOWER1F_FIREBREATHER_DICK
	scene_script BurnedTower1FNoop2Scene,       SCENE_BURNEDTOWER1F_NOOP

	def_callbacks

BurnedTower1FRivalBattleScene:
	sdefer BurnedTower1FRivalBattleScript
	end

BurnedTower1FNoop1Scene:
	end

BurnedTower1FNoop2Scene:
	end

BurnedTower1FRivalBattleScript:
	special InitRoamMons
	setscene SCENE_BURNEDTOWER1F_FIREBREATHER_DICK
	end

BurnedTower1FMateoBattleScript:
	special FadeOutMusic
	pause 15
	turnobject BURNEDTOWER1F_SABRINA, RIGHT
	pause 10
	turnobject BURNEDTOWER1F_SABRINA, LEFT
	pause 15
	turnobject BURNEDTOWER1F_SABRINA, DOWN
	pause 15
	applymovement BURNEDTOWER1F_SABRINA, BurnedTowerMovement_MateoWalksToPlayer
	playmusic MUSIC_GAME_CORNER
	opentext
	writetext BurnedTowerMateo_BeforeText
	waitbutton
	closetext
	winlosstext BurnedTowerMateo_WinText, BurnedTowerMateo_AfterText1
	setlasttalked BURNEDTOWER1F_SABRINA
	loadtrainer MATEO, MATEO1
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	special InitRoamMons
	playmusic MUSIC_GAME_CORNER
	opentext
	writetext BurnedTowerMateo_LossText
	waitbutton
	closetext
	turnobject PLAYER, UP
	turnobject PLAYER, RIGHT
	applymovement BURNEDTOWER1F_SABRINA, BurnedTowerMovement_MateoLeaves
	playsound SFX_EXIT_BUILDING
	disappear BURNEDTOWER1F_SABRINA
	setscene SCENE_BURNEDTOWER1F_FIREBREATHER_DICK
	waitsfx
	playmapmusic
	end

FirebreatherDickFight:
	playmusic MUSIC_HIKER_ENCOUNTER
	showemote EMOTE_SHOCK, BURNEDTOWER1F_BURGLAR_RICK, 30
	applymovement BURNEDTOWER1F_BURGLAR_RICK, FirebreatherDickMovement
	turnobject PLAYER, DOWN
	opentext
	writetext FirebreatherDickBeforeText
	waitbutton
	closetext
	winlosstext FirebreatherDickBeatenText, -1
	setlasttalked BURNEDTOWER1F_BURGLAR_RICK
	loadtrainer CUE_BALL, DICK
	startbattle
	iftrue BurnedTower1FFinishRivalBattleScript
	disappear BURNEDTOWER1F_BURGLAR_RICK
	appear BURNEDTOWER1F_BURGLAR_DARRYL
	reloadmapafterbattle
	setevent EVENT_BEAT_FIREBREATHER_DICK
	setscene SCENE_BURNEDTOWER1F_NOOP
	clearevent EVENT_BURNED_TOWER_FIREBREATHER_DICK_NORMAL
	setevent EVENT_BURNED_TOWER_FIREBREATHER_DICK_ASHES
	end

BurnedTower1FFinishRivalBattleScript:
	reloadmapafterbattle
	end

TrainerBurglarRickScript:
	endifjustbattled
	jumptextfaceplayer FirebreatherDickAfterText

TrainerFirebreatherNed:
	trainer CUE_BALL, NED, EVENT_BEAT_FIREBREATHER_NED, FirebreatherNedSeenText, FirebreatherNedBeatenText, 0, TrainerFirebreatherNedScript

TrainerFirebreatherNedScript:
	endifjustbattled
	opentext
	writetext FirebreatherNedAfterText
	waitbutton
	closetext
	end

	jumpstd SmashRockScript

BurnedTower1FHiddenEther:
	hiddenitem ETHER, EVENT_BURNED_TOWER_1F_HIDDEN_ETHER

BurnedTower1FBurnHeal:
	itemball BURN_HEAL

BurnedTower1FXSpeed:
	itemball X_SPEED

BurnedTowerMovement_MateoWalksToPlayer:
	step DOWN
	step DOWN
	step_end

BurnedTowerMovement_MateoLeaves:
	step RIGHT
	step DOWN
	step_end

FirebreatherDickMovement:
	step UP
	step_end

BurnedTowerMateo_BeforeText:
	text "…Oh hey!"

	para "I wasn't expecting"
	line "to see you here."

	para "Oh, that's right,"
	line "you're looking for"

	para "the legendary"
	line "#MON that are"
	cont "usually here."

	para "Well, I already"
	line "ran them off"

	para "during my test, so"
	line "you can find them"

	para "in the grass"
	line "around JOHTO now."

	para "…Oh, right."
	line "I never introduced"
	cont "myself."

	para "I'm MATEO, the"
	line "hack's creator. "

	para "You know, you met"
	line "me in the intro. "

	para "Anyway while I'm"
	line "here, let's have a"
	cont "battle! "
	done

BurnedTowerMateo_WinText:
	text "Looks like your "
	line "run is going a bit"

	para "more smoothly than"
	line "mine is, haha!"
	done

BurnedTowerMateo_AfterText1:
	text "Looks like your"
	line "run is going a bit"

	para "less stout than"
	line "mine is, sheck!"
	done

BurnedTowerMateo_LossText:
	text "Oh well, I must be"
	line "getting on my way."

	para "I'll be seeing you"
	line "around later!  "
	done

FirebreatherDickBeforeText:
	text "Hey, don't look at"
	line "me like that!"

	para "Nobody's using"
	line "anything here. "
	done

FirebreatherDickBeatenText:
	text "I'm not a bad guy"
	line "or anything."
	done

FirebreatherDickAfterText:
	text "The stuff in here"
	line "is abandoned."

	para "I may as well use"
	line "it."
	done

FirebreatherNedSeenText:
	text "My soul is on"
	line "fire. I'll show"

	para "you how hot it"
	line "burns!"
	done

FirebreatherNedBeatenText:
	text "Still not hot"
	line "enough…"
	done

FirebreatherNedAfterText:
	text "In the past, there"
	line "were these #MON"

	para "that ran through"
	line "grass at super-"
	cont "high speed."

	para "They say that they"
	line "run like the wind."

	para "If you run into"
	line "one in grass, it"
	cont "will likely bolt."
	done

BurnedTower1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 9, 15, ECRUTEAK_CITY, 5
	warp_event 10, 15, ECRUTEAK_CITY, 5
	warp_event  5,  4, BURNED_TOWER_B1F, 1
	warp_event  5,  5, BURNED_TOWER_B1F, 1
	warp_event  5,  6, BURNED_TOWER_B1F, 1
	warp_event  4,  6, BURNED_TOWER_B1F, 1
	warp_event 15,  4, BURNED_TOWER_B1F, 2
	warp_event 15,  5, BURNED_TOWER_B1F, 2
	warp_event 10,  7, BURNED_TOWER_B1F, 3
	warp_event  5, 14, BURNED_TOWER_B1F, 4
	warp_event  4, 14, BURNED_TOWER_B1F, 4
	warp_event 14, 14, BURNED_TOWER_B1F, 5
	warp_event 15, 14, BURNED_TOWER_B1F, 5
	warp_event  7, 15, BURNED_TOWER_B1F, 6

	def_coord_events
	coord_event 2, 0, SCENE_BURNEDTOWER1F_FIREBREATHER_DICK, FirebreatherDickFight

	def_bg_events
	bg_event  8,  7, BGEVENT_ITEM, BurnedTower1FHiddenEther

	def_object_events
	object_event 8, 3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerBurglarRick, -1
	object_event 16,  8, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerFirebreatherNed, -1
	object_event 19, 17, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_NEW_BARK_TOWN
	object_event 18, 17, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_NEW_BARK_TOWN
	object_event 9, 12, SPRITE_SABRINA, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerMediumBethany, -1
	object_event 5, 7, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerBurglarDarryl, -1
	object_event 15,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BurnedTower1FBurnHeal, EVENT_BURNED_TOWER_1F_X_SPEED
	object_event  7,  5, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, BurnedTower1FXSpeed, EVENT_BURNED_TOWER_1F_BURN_HEAL

TrainerBurglarRick:
	trainer BURGLAR, BURGLAR_RICK, EVENT_SECURITY_CAMERA_2, FirebreatherDickBeforeText, FirebreatherDickBeatenText, 0, TrainerBurglarRickScript

TrainerMediumBethany:
	trainer CHANNELER, BETHANY, EVENT_SECURITY_CAMERA_4, TrainerMediumBethanySeenText, TrainerMediumBethanyBeatenText, 0, TrainerMediumBethanyScript

TrainerBurglarDarryl:
	trainer BURGLAR, BURGLAR_DARRYL, EVENT_SECURITY_CAMERA_3, TrainerBurglarDarrylSeenText, TrainerBurglarDarrylBeatenText, 0, TrainerBurglarDarrylScript

TrainerMediumBethanySeenText:
	text "You can't be in"
	line "here!"

	para "This tower is the"
	line "training spot of"

	para "The Great and"
	line "Powerful TRIXIE!"
	done

TrainerMediumBethanyBeatenText:
	text "How?! How could I"
	line "lose to a kid?"
	done

BurnedTower1FReluctantRetreatText:
	text "Hmph, fine then."

	para "The Great and"
	line "Powerful TRIXIE"

	para "will just find a"
	line "new spot to train!"
	done

TrainerMediumBethanyScript:
	endifjustbattled
	jumptextfaceplayer BurnedTower1FReluctantRetreatText

TrainerBurglarDarrylSeenText:
	text "There isn't a lot"
	line "of useful stuff in"
	cont "here."

	para "How about we have"
	line "a battle instead?"
	done

TrainerBurglarDarrylBeatenText:
	text "I think I liked"
	line "being bored better"
	cont "than being beaten…"
	done

BurnedTower1FStrangePokemonText:
	text "I saw some crazy"
	line "looking #MON"
	cont "run off earlier."

	para "I wonder what they"
	line "were about?"
	done

TrainerBurglarDarrylScript:
	endifjustbattled
	jumptextfaceplayer BurnedTower1FStrangePokemonText

	jumptextfaceplayer BurnedTower1FRebuildingText

BurnedTower1FRebuildingText:
	text "There's been talk"
	line "of rebuilding this"
	cont "old tower."

	para "I wonder if that"
	line "will ever actually"
	cont "happen?"
	done
