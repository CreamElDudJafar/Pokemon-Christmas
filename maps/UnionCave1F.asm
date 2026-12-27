	object_const_def
	const UNIONCAVE1F_NEIGHBOR
	const UNIONCAVE1F_SUPER_NERD
	const UNIONCAVE1F_POKEFAN_M2
	const UNIONCAVE1F_FISHER1
	const UNIONCAVE1F_FISHER2
	const UNIONCAVE1F_POKE_BALL1
	const UNIONCAVE1F_POKE_BALL2
	const UNIONCAVE1F_POKE_BALL3
	const UNIONCAVE1F_POKE_BALL4

UnionCave1F_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerPokemaniacLarry:
	trainer POKEMANIAC, LARRY, EVENT_BEAT_POKEMANIAC_LARRY, PokemaniacLarrySeenText, PokemaniacLarryBeatenText, 0, TrainerPokemaniacLarryScript

	endifjustbattled
	opentext
	writetext PokemaniacLarryAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerRussell:
	trainer HIKER, RUSSELL, EVENT_BEAT_HIKER_RUSSELL, HikerRussellSeenText, HikerRussellBeatenText, 0, TrainerHikerRussellScript

TrainerHikerRussellScript:
	endifjustbattled
	opentext
	writetext HikerRussellAfterBattleText
	waitbutton
	closetext
	end

	trainer HIKER, DANIEL, EVENT_BEAT_HIKER_DANIEL, HikerDanielSeenText, HikerDanielBeatenText, 0, TrainerHikerDaniel_Script

TrainerHikerDaniel_Script:
	endifjustbattled
	opentext
	writetext HikerDanielAfterBattleText
	waitbutton
	closetext
	end

TrainerFirebreatherBill:
	trainer CUE_BALL, BILL, EVENT_BEAT_FIREBREATHER_BILL, FirebreatherBillSeenText, FirebreatherBillBeatenText, 0, TrainerFirebreatherBillScript

TrainerFirebreatherBillScript:
	endifjustbattled
	opentext
	writetext FirebreatherBillAfterBattleText
	waitbutton
	closetext
	end

TrainerFirebreatherRay:
	trainer CUE_BALL, RAY, EVENT_BEAT_FIREBREATHER_RAY, FirebreatherRaySeenText, FirebreatherRayBeatenText, 0, TrainerFirebreatherRayScript

TrainerFirebreatherRayScript:
	endifjustbattled
	opentext
	writetext FirebreatherRayAfterBattleText
	waitbutton
	closetext
	end

UnionCave1FGreatBall:
	itemball GREAT_BALL

UnionCave1FPotion:
	itemball POTION

UnionCave1FXAttack:
	itemball X_ATTACK

UnionCave1FAwakening:
	itemball AWAKENING

UnionCave1FUnusedSign: ; unreferenced
	jumptext UnionCave1FUnusedSignText

HikerRussellSeenText:
	text "You're headed to"
	line "AZALEA, are you?"

	para "Let my #MON see"
	line "if you are good"
	cont "enough to battle."
	done

HikerRussellBeatenText:
	text "Oh, oh, oh!"
	done

HikerRussellAfterBattleText:
	text "All right, then!"
	line "I've decided."

	para "I'm not leaving"
	line "until my #MON"
	cont "get tougher!"
	done

PokemaniacLarrySeenText:
	text "I roam far and"
	line "wide in search of"
	cont "#MON."

	para "Are you looking"
	line "for #MON too?"

	para "Then you're my"
	line "collecting rival!"
	done

PokemaniacLarryBeatenText:
	text "Ugh. My poor #-"
	line "MON…"
	done

PokemaniacLarryAfterBattleText:
	text "Every Friday, you"
	line "can hear #MON"

	para "roars from deep"
	line "inside the cave."
	done

HikerDanielSeenText:
	text "Whoa! What a"
	line "surprise!"

	para "I didn't expect to"
	line "see anyone here!"
	done

HikerDanielBeatenText:
	text "Whoa! I'm beaten"
	line "big time!"
	done

HikerDanielAfterBattleText:
	text "I was conned into"
	line "buying a bootleg"
	cont "NINTENDO 3DS. "

	para "I feel like a jerk"
	line "now. "
	done

FirebreatherBillSeenText:
	text "Ya know what I"
	line "love most about"
	cont "exploring caves"
	cont "like this?"

	para "ALL THE ZUBATS!"
	done

FirebreatherBillBeatenText:
	text "Oh, dang it! "
	done

FirebreatherBillAfterBattleText:
	text "Yep, like I said."

	para "ALL THE ZUBATS!"
	done

FirebreatherRaySeenText:
	text "I'm a boss at "
	line "raising #MON! "

	para "Let's see what a"
	line "kid like you can "
	cont "do! "
	done

FirebreatherRayBeatenText:
	text "Whoah!"
	done

FirebreatherRayAfterBattleText:
	text "You seem pretty"
	line "good at #MON"
	cont "yourself, kid!"
	done

UnionCave1FUnusedSignText:
	text "UNION CAVE"
	done

UnionCave1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5, 19, UNION_CAVE_B1F, 3
	warp_event  3, 33, UNION_CAVE_B1F, 4
	warp_event 17, 31, ROUTE_33, 1
	warp_event 17,  3, ROUTE_32, 4

	def_coord_events

	def_bg_events

	def_object_events
	object_event 11, 27, SPRITE_NEIGHBOR, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_RIVAL_CHERRYGROVE_CITY
	object_event 17, 27, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerPokemaniacLarry, -1
	object_event 15,  8, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerHikerRussell, -1
	object_event 4, 4, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerFirebreatherRay, -1
	object_event 15, 15, SPRITE_FISHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerFirebreatherBill, -1
	object_event 17, 21, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCave1FGreatBall, EVENT_UNION_CAVE_1F_GREAT_BALL
	object_event  4,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCave1FPotion, EVENT_UNION_CAVE_1F_POTION
	object_event  4, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCave1FXAttack, EVENT_UNION_CAVE_1F_X_ATTACK
	object_event 12, 33, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, UnionCave1FAwakening, EVENT_UNION_CAVE_1F_AWAKENING

TrainerPokemaniacLarryScript:
	checkevent EVENT_SECURITY_CAMERA_5
	iftrue UnionCave1FOtherChallengerScript
	appear UNIONCAVE1F_NEIGHBOR
	applymovement UNIONCAVE1F_NEIGHBOR, UnionCave1FNeighborApproachesMovement
	turnobject PLAYER, LEFT
	opentext
	checkevent EVENT_ROUTE_2_HIDDEN_REVIVE
	iftrue UnionCave1FHiroBattleScript
	writetext UnionCave1FMeiGreetingText
	loadtrainer MEI, MEI1
	winlosstext UnionCave1FMeiBeatenText, UnionCave1FMeiWonText
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	reloadmap
	opentext
	writetext UnionCave1FMeiFarewellText
	waitbutton
	sjump UnionCave1FCloseBattleScript

UnionCave1FHiroBattleScript:
	writetext UnionCave1FHiroGreetingText
	loadtrainer HIRO, HIRO1
	winlosstext UnionCave1FHiroBeatenText, UnionCave1FHiroWonText
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	reloadmap
	opentext
	writetext UnionCave1FHiroFarewellText
	waitbutton

UnionCave1FCloseBattleScript:
	closetext
	applymovement PLAYER, UnionCave1FPlayerFacesNeighborMovement
	applymovement UNIONCAVE1F_NEIGHBOR, UnionCave1FNeighborLeavesMovement
	disappear UNIONCAVE1F_NEIGHBOR
	special WaitSFX
	playsound SFX_EXIT_BUILDING
	setevent EVENT_SECURITY_CAMERA_5
	end

UnionCave1FOtherChallengerScript:
	jumptextfaceplayer UnionCave1FOtherChallengerText

UnionCave1FNeighborApproachesMovement:
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step_end

UnionCave1FPlayerFacesNeighborMovement:
	step DOWN
	step RIGHT
	turn_head LEFT
	step_end

UnionCave1FNeighborLeavesMovement:
	step RIGHT
	step DOWN
	step DOWN
	step RIGHT
	step DOWN
	step DOWN
	step_end

UnionCave1FMeiGreetingText:
	text "MEI: Hi, <PLAYER>!"
	line "Didn't think I'd"
	cont "run into you here."

	para "I know! We should"
	line "have a battle!"

	para "I want to show you"
	line "my new #MON."
	done

UnionCave1FMeiBeatenText:
	text "I guess I wasn't"
	line "ready for that!"
	done

UnionCave1FMeiWonText:
	text "Sorry, I guess you"
	line "wern't ready for"
	cont "that!"
	done

UnionCave1FMeiFarewellText:
	text "MEI: That was fun,"
	line "<PLAYER>!"

	para "We should do this"
	line "again some time."

	para "Well, I'd better"
	line "be going."

	para "See ya, <PLAYER>!"
	done

UnionCave1FHiroGreetingText:
	text "HIRO: Hey there,"
	line "<PLAYER>."

	para "Fancy seeing you"
	line "here!"

	para "Since we're here,"
	line "how about we have"
	cont "a battle?"

	para "You can check out"
	line "my new #MON!"
	done

UnionCave1FHiroBeatenText:
	text "Ha! I just got"
	line "owned."
	done

UnionCave1FHiroWonText:
	text "Oh hey! I won!"
	done

UnionCave1FHiroFarewellText:
	text "HIRO: That was"
	line "legit!"

	para "We'll have to do"
	line "this again some"
	cont "time."

	para "Anyway, I'm off to"
	line "AZALEA TOWN for"
	cont "some of KURT's"
	cont "#BALLS."

	para "See ya, <PLAYER>!"
	done

UnionCave1FOtherChallengerText:
	text "Looks like you"
	line "have another"

	para "collecting rival,"
	line "not just me!"
	done
