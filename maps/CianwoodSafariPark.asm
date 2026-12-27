	object_const_def
	const CIANWOODSAFARIPARK_GENTLEMAN
	const CIANWOODSAFARIPARK_POKE_BALL
	const CIANWOODSAFARIPARK_POKE_BALL2
	const CIANWOODSAFARIPARK_SUPER_NERD
	const CIANWOODSAFARIPARK_GENTLEMAN2
	const CIANWOODSAFARIPARK_YOUNGSTER
	const CIANWOODSAFARIPARK_COOLTRAINER_F
	const CIANWOODSAFARIPARK_SUPER_NERD2
	const CIANWOODSAFARIPARK_GENTLEMAN3
	const CIANWOODSAFARIPARK_COOLTRAINER_F2
	const CIANWOODSAFARIPARK_SUPER_NERD3

CianwoodSafariPark_MapScripts:
	def_scene_scripts

	def_callbacks

	end

SSAquaCaptain:
	faceplayer
	opentext
	checkevent EVENT_FAST_SHIP_FIRST_TIME
	iftrue SSAquaCaptain_LaterTrip
	writetext SSAquaCaptainExhaustingText
	waitbutton
	closetext
	end

SSAquaCaptain_LaterTrip:
	writetext SSAquaCaptainHowDoYouLikeText
	waitbutton
	closetext
	end

	turnobject CIANWOODSAFARIPARK_SUPER_NERD, RIGHT
	opentext
	writetext SSAquaGranddaughterCaptainPlayWithMeText
	waitbutton
	closetext
	faceplayer
	opentext
	writetext SSAquaGranddaughterHasToFindGrandpaText
	waitbutton
	closetext
	special FadeOutToBlack
	special ReloadSpritesNoPalettes
	disappear CIANWOODSAFARIPARK_SUPER_NERD
	applymovement PLAYER, SSAquaCaptainsCabinWarpsToGrandpasCabinMovement
	moveobject CIANWOODSAFARIPARK_POKE_BALL2, 3, 19
	appear CIANWOODSAFARIPARK_POKE_BALL2
	turnobject PLAYER, UP
	turnobject CIANWOODSAFARIPARK_POKE_BALL2, UP
	special FadeInFromBlack
	turnobject CIANWOODSAFARIPARK_POKE_BALL, DOWN
	showemote EMOTE_SHOCK, CIANWOODSAFARIPARK_POKE_BALL, 15
	applymovement CIANWOODSAFARIPARK_POKE_BALL2, SSAquaGranddaughterEntersCabinMovement
	turnobject CIANWOODSAFARIPARK_POKE_BALL, RIGHT
	opentext
	writetext SSAquaGranddaughterWasPlayingMText
	waitbutton
	closetext
	turnobject CIANWOODSAFARIPARK_SUPER_NERD, DOWN
	applymovement CIANWOODSAFARIPARK_POKE_BALL, SSAquaGrandpaApproachesPlayerMovement
	opentext
	writetext SSAquaEntertainedGranddaughterText
	promptbutton
	setevent EVENT_VERMILION_PORT_SAILOR_AT_GANGWAY
	setmapscene FAST_SHIP_1F, SCENE_FASTSHIP1F_NOOP
	sjump SSAquaMetalCoatAndDocking
	faceplayer
	opentext
	checkevent EVENT_GOT_METAL_COAT_FROM_GRANDPA_ON_SS_AQUA
	iftrue SSAquaGotMetalCoat
	checkevent EVENT_CIANWOOD_SAFARI_PARK_TWIN_2
	iftrue SSAquaFoundGranddaughter
	writetext SSAquaCantFindGranddaughterText
	waitbutton
	closetext
	setmapscene FAST_SHIP_1F, SCENE_FASTSHIP1F_NOOP
	end

SSAquaMetalCoatAndDocking:
	writetext SSAquaGrandpaHaveThisText
	promptbutton
	verbosegiveitem METAL_COAT
	iffalse .NoRoom
	setevent EVENT_GOT_METAL_COAT_FROM_GRANDPA_ON_SS_AQUA
.NoRoom:
	closetext
	waitsfx
	playsound SFX_ELEVATOR_END
	pause 30
	opentext
	writetext SSAquaHasArrivedVermilionText
	waitbutton
	setevent EVENT_FAST_SHIP_HAS_ARRIVED
	setevent EVENT_CIANWOOD_SAFARI_PARK_TWIN_2
	closetext
	end

SSAquaFoundGranddaughter:
	writetext SSAquaGrandpaHaveThisText
	promptbutton
	verbosegiveitem METAL_COAT
	iffalse SSAquaFoundGranddaughter_NoRoom
	setevent EVENT_GOT_METAL_COAT_FROM_GRANDPA_ON_SS_AQUA

SSAquaFoundGranddaughter_NoRoom:
	closetext
	end

SSAquaGotMetalCoat:
	writetext SSAquaGrandpaTravellingText
	waitbutton
	closetext
	end
	faceplayer
	opentext
	writetext SSAquaGranddaughterHadFunText
	waitbutton
	closetext
	end

TrainerGentlemanJack:
	trainer GENTLEMAN, GENTLEMAN_JACK, EVENT_BEAT_POKEFANM_COLIN, PokefanmColinSeenText, PokefanmColinBeatenText, 0, TrainerGentlemanJackScript

TrainerGentlemanJackScript:
	endifjustbattled
	opentext
	writetext PokefanmColinAfterBattleText
	waitbutton
	closetext
	end

TrainerTwinsMegandpeg1:
	trainer COUPLE, MEGANDPEG1, EVENT_BEAT_TWINS_MEG_AND_PEG, TwinsMegandpeg1SeenText, TwinsMegandpeg1BeatenText, 0, TrainerTwinsMegandpeg1Script

TrainerTwinsMegandpeg1Script:
	endifjustbattled
	opentext
	writetext TwinsMegandpeg1AfterBattleText
	waitbutton
	closetext
	end

TrainerTwinsMegandpeg2:
	trainer COUPLE, MEGANDPEG2, EVENT_BEAT_TWINS_MEG_AND_PEG, TwinsMegandpeg2SeenText, TwinsMegandpeg2BeatenText, 0, TrainerTwinsMegandpeg2Script

TrainerTwinsMegandpeg2Script:
	endifjustbattled
	opentext
	writetext TwinsMegandpeg2AfterBattleText
	waitbutton
	closetext
	end

TrainerPsychicTRodney:
	trainer PSYCHIC_T, RODNEY, EVENT_BEAT_PSYCHIC_RODNEY, TrainerPsychicTRodneyBeatenText, PsychicRodneyBeatenText, 0, TrainerPsychicTRodneyScript

TrainerPsychicTRodneyScript:
	endifjustbattled
	opentext
	writetext PsychicRodneyAfterBattleText
	waitbutton
	closetext
	end

TrainerGentlemanHolmes:
	trainer GENTLEMAN, GENTLEMAN_HOLMES, EVENT_BEAT_POKEFANM_JEREMY, PokefanmJeremySeenText, PokefanmJeremyBeatenText, 0, TrainerGentlemanHolmesScript

TrainerGentlemanHolmesScript:
	endifjustbattled
	opentext
	writetext PokefanmJeremyAfterBattleText
	waitbutton
	closetext
	end

TrainerPokefanfGeorgia:
	trainer POKEFANF, GEORGIA, EVENT_BEAT_POKEFANF_GEORGIA, PokefanfGeorgiaSeenText, PokefanfGeorgiaBeatenText, 0, TrainerPokefanfGeorgiaScript

TrainerPokefanfGeorgiaScript:
	endifjustbattled
	opentext
	writetext PokefanfGeorgiaAfterBattleText
	waitbutton
	closetext
	end

TrainerSuperNerdShawn:
	trainer OTAKU, SHAWN, EVENT_BEAT_SUPER_NERD_SHAWN, SupernerdShawnSeenText, SupernerdShawnBeatenText, 0, TrainerSuperNerdShawnScript

TrainerSuperNerdShawnScript:
	endifjustbattled
	opentext
	writetext SupernerdShawnAfterBattleText
	waitbutton
	closetext
	end

SSAquaGranddaughterHadFunScript:
	jumptext SSAquaGranddaughterHadFunText

SSAquaCaptainsCabinWarpsToGrandpasCabinMovement:
	big_step RIGHT
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	big_step UP
	step_end

SSAquaGranddaughterEntersCabinMovement:
	step UP
	step UP
	turn_head LEFT
	step_end

SSAquaGrandpaApproachesPlayerMovement:
	step DOWN
	step_end

SSAquaCaptainExhaustingText:
	text "There are a lot of"
	line "rare #MON in"
	cont "the SAFARI ZONE."

	para "But you already"
	line "knew that, huh?"
	done

SSAquaCaptainHowDoYouLikeText:
	text "I hear that the"
	line "SAFARI ZONE is"

	para "doing something"
	line "called FRIEND"
	cont "SAFARI now."
	done

SSAquaCantFindGranddaughterText:
	text "Hello, son…"
	line "I can't find my"
	cont "granddaughter."

	para "If she's on the"
	line "ship, that's OK."

	para "But what if she"
	line "fell overboard?"

	para "She's an energetic"
	line "child, so she may"

	para "be bugging some-"
	line "one. I'm worried…"
	done

SSAquaEntertainedGranddaughterText:
	text "<PLAYER>, was it? I"
	line "heard you enter-"
	cont "tained my grand-"
	cont "daughter."

	para "I want to thank"
	line "you for that."
	done

SSAquaGrandpaHaveThisText:
	text "I know! I'd like"
	line "you to have this!"
	done

SSAquaGrandpaTravellingText:
	text "We're traveling"
	line "around the world."
	done

SSAquaGranddaughterCaptainPlayWithMeText:
	text "CAPTAIN, play with"
	line "me, please?"

	para "I'm bored! I want"
	line "to play more!"
	done

SSAquaGranddaughterHasToFindGrandpaText:
	text "Hi! Will you play"
	line "with me?"

	para "…Oh!"

	para "Grandpa's worried"
	line "about me?"

	para "I have to go!"

	para "I have to go find"
	line "Grandpa!"
	done

SSAquaGranddaughterWasPlayingMText:
	text "Grandpa, here I"
	line "am! I was playing"

	para "with the CAPTAIN"
	line "and this guy!"
	done

SSAquaGranddaughterHadFunText:
	text "ROUTE 47 - 48"
	line "SAFARI ZONE "
	done

PokefanmColinSeenText:
	text "Hi there! Want to"
	line "have a battle? "
	done

PokefanmColinBeatenText:
	text "You're strong!"
	done

PokefanmColinAfterBattleText:
	text "I can't find the"
	line "SAFARI ZONE, so"
	cont "I'm just battling."
	done

TwinsMegandpeg1SeenText:
	text "You want a battle?"
	line "Alright, let's go!"
	done

TwinsMegandpeg1BeatenText:
	text "Oh! We lost!"
	done

TwinsMegandpeg1AfterBattleText:
	text "It's alright,"
	line "winning isn't"
	cont "everything!"
	done

TwinsMegandpeg2SeenText:
	text "What? Battle? "
	line "Sure, why not! "
	cont "Let's get to it! "
	done

TwinsMegandpeg2BeatenText:
	text "Oh! We lost!"
	done

TwinsMegandpeg2AfterBattleText:
	text "Wow, you're a boss"
	line "when it comes to "
	cont "#MON!  "
	done

TrainerPsychicTRodneyBeatenText:
	text "…I sensed it."

	para "You hoped I wasn't"
	line "a trainer."
	done

PsychicRodneyBeatenText:
	text "…I feel some-"
	line "thing!"
	done

PsychicRodneyAfterBattleText:
	text "You thought right,"
	line "I'm not really  "
	cont "much of a trainer."
	done

PokefanmJeremySeenText:
	text "Winter? Ha!"

	para "The cold never"
	line "bothered me"
	cont "anyway!"
	done

PokefanmJeremyBeatenText:
	text "Grr! Just let it"
	line "go already!"
	done

PokefanmJeremyAfterBattleText:
	text "Ok, maybe the cold"
	line "did bother me a "
	cont "little bit.  "
	done

PokefanfGeorgiaSeenText:
	text "How did you find"
	line "my secluded beach"
	cont "hideout? "
	done

PokefanfGeorgiaBeatenText:
	text "Guess I have to"
	line "share. "
	done

PokefanfGeorgiaAfterBattleText:
	text "Just don't tell"
	line "anyone you found"
	cont "me here, okay? "
	done

SupernerdShawnSeenText:
	text "What kinds of #"
	line "BALLS do you have"
	cont "with you?"
	done

SupernerdShawnBeatenText:
	text "Wait! Stop! Don't!"
	line "Please!"
	done

SupernerdShawnAfterBattleText:
	text "You should use the"
	line "right BALLS to fit"
	cont "the situation."
	done

SSAquaHasArrivedVermilionText:
	text "FAST SHIP S.S.AQUA"
	line "has arrived in"
	cont "VERMILION CITY."
	done

CianwoodSafariPark_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 53, 39, CIANWOOD_SAFARI_ZONE, 2
	warp_event 37, 35, CIANWOOD_SAFARI_ZONE, 3
	warp_event 37, 41, CIANWOOD_SAFARI_ZONE, 5
	warp_event 37, 47, CIANWOOD_SAFARI_ZONE, 8
	warp_event 5, 45, CIANWOOD_SAFARI_PARK, 5
	warp_event 7, 5, TEAM_ROCKET_BASE_B3F, 7

	def_coord_events

	def_bg_events
	bg_event 15, 19, BGEVENT_READ, SSAquaGranddaughterHadFunScript
	bg_event 5, 47, BGEVENT_READ, RockClimbScript
	bg_event 5, 49, BGEVENT_READ, RockClimbScript

	def_object_events
	object_event 8, 6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SSAquaCaptain, -1
	object_event 15, 34, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CianwoodSafariParkNugget, EVENT_SAFARI_ZONE_NUGGET
	object_event 15, 46, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, CianwoodSafariParkPearl, EVENT_SAFARI_ZONE_PEARL
	object_event 54, 41, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CianwoodSafariParkNotATrainerScript, -1
	object_event 25, 44, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerGentlemanJack, -1
	object_event 42, 44, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsMegandpeg1, -1
	object_event 43, 44, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsMegandpeg2, -1
	object_event 6, 33, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerPsychicTRodney, -1
	object_event 22, 36, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerGentlemanHolmes, -1
	object_event 17, 46, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerPokefanfGeorgia, -1
	object_event 7, 12, SPRITE_SUPER_NERD, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerSuperNerdShawn, -1

CianwoodSafariParkNugget:
	itemball NUGGET

CianwoodSafariParkPearl:
	itemball PEARL

CianwoodSafariParkNotATrainerScript:
	jumptextfaceplayer CianwoodSafariParkNotATrainerText

CianwoodSafariParkNotATrainerText:
	text "Who, me? No, I'm"
	line "not a trainer."

	para "I'm just admiring"
	line "the view."
	done
