OlivineLighthouse2F_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineLighthouse2FGentlemanAlfred:
	trainer GENTLEMAN, ALFRED, EVENT_BEAT_GENTLEMAN_ALFRED, GentlemanAlfredSeenText, GentlemanAlfredBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GentlemanAlfredAfterBattleText
	waitbutton
	closetext
	end
	trainer SAILOR, HUEY1, EVENT_BEAT_SAILOR_HUEY, SailorHueySeenText, SailorHueyBeatenText, 0, TrainerSailorHuey_Script

TrainerSailorHuey_Script:
	endifjustbattled
	opentext
	checkevent EVENT_HUEY_READY_FOR_REMATCH
	iftrue TrainerSailorHuey_WantsBattle
	checkcellnum PHONE_SAILOR_HUEY
	iftrue TrainerSailorHuey_NumberAccepted
	checkevent EVENT_HUEY_ASKED_FOR_PHONE_NUMBER
	iftrue TrainerSailorHuey_AskedBefore
	writetext SailorHueyAfterBattleText
	promptbutton
	setevent EVENT_HUEY_ASKED_FOR_PHONE_NUMBER
	scall TrainerSailorHuey_AskNumber1
	sjump TrainerSailorHuey_AskForNumber

TrainerSailorHuey_AskedBefore:
	scall TrainerSailorHuey_AskNumber2

TrainerSailorHuey_AskForNumber:
	askforphonenumber PHONE_SAILOR_HUEY
	ifequal PHONE_CONTACTS_FULL, TrainerSailorHuey_PhoneFull
	ifequal PHONE_CONTACT_REFUSED, TrainerSailorHuey_NumberDeclined
	gettrainername STRING_BUFFER_3, SAILOR, HUEY1
	scall TrainerSailorHuey_RegisteredNumber
	sjump TrainerSailorHuey_NumberAccepted

TrainerSailorHuey_WantsBattle:
	scall TrainerSailorHuey_Rematch
	winlosstext SailorHueyBeatenText, 0
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue TrainerSailorHuey_LoadFight2
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue TrainerSailorHuey_LoadFight1
	loadtrainer SAILOR, HUEY1
	startbattle
	reloadmapafterbattle
	clearevent EVENT_HUEY_READY_FOR_REMATCH
	end

TrainerSailorHuey_LoadFight1:
	loadtrainer SAILOR, HUEY2
	startbattle
	reloadmapafterbattle
	clearevent EVENT_HUEY_READY_FOR_REMATCH
	end

TrainerSailorHuey_LoadFight2:
	loadtrainer SAILOR, HUEY3
	startbattle
	reloadmapafterbattle
	clearevent EVENT_HUEY_READY_FOR_REMATCH
	end

TrainerSailorHuey_AskNumber1:
	jumpstd AskNumber1MScript
	end

TrainerSailorHuey_AskNumber2:
	jumpstd AskNumber2MScript
	end

TrainerSailorHuey_RegisteredNumber:
	jumpstd RegisteredNumberMScript
	end

TrainerSailorHuey_NumberAccepted:
	jumpstd NumberAcceptedMScript
	end

TrainerSailorHuey_NumberDeclined:
	jumpstd NumberDeclinedMScript
	end

TrainerSailorHuey_PhoneFull:
	jumpstd PhoneFullMScript
	end

TrainerSailorHuey_Rematch:
	jumpstd RematchMScript
	end

SailorHueySeenText:
	text "Men of the sea are"
	line "always spoiling"
	cont "for a good fight!"
	done

SailorHueyBeatenText:
	text "Urf!"
	line "I lose!"
	done

SailorHueyAfterBattleText:
	text "What power!"
	line "How would you like"

	para "to sail the seas"
	line "with me?"
	done

GentlemanAlfredSeenText:
	text "Hm? This is no"
	line "place for playing."
	done

GentlemanAlfredBeatenText:
	text "Ah! I can see that"
	line "you're serious."
	done

GentlemanAlfredAfterBattleText:
	text "Up top is a #-"
	line "MON that keeps the"
	cont "LIGHTHOUSE lit."

	para "But I hear that"
	line "it's sick now and"

	para "can't be cured by"
	line "ordinary medicine."
	done

OlivineLighthouse2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 25, 20, OLIVINE_LIGHTHOUSE_4F, 1
	warp_event 25, 5, OLIVINE_LIGHTHOUSE_4F, 3
	warp_event 21, 29, ECRUTEAK_TIN_TOWER_BACK_ENTRANCE, 3
	warp_event 22, 29, ECRUTEAK_TIN_TOWER_BACK_ENTRANCE, 4
	warp_event 29, 10, OLIVINE_LIGHTHOUSE_3F, 1
	warp_event 29, 11, OLIVINE_LIGHTHOUSE_3F, 2

	def_coord_events

	def_bg_events
	bg_event 22, 26, BGEVENT_READ, OlivineLighthouse2FRockyBeachSignScript
	bg_event 24, 10, BGEVENT_READ, OlivineLighthouse2FSouthIsleWoodsSignScript

	def_object_events
	object_event 8, 12, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, OlivineLighthouse2FRocketRematchScript, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event 21, 16, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_OW_GREEN, OBJECTTYPE_SCRIPT, 0, OlivineLighthouse2FVisitorScript, EVENT_OLIVINE_GYM_JASMINE
	object_event 24, 23, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerGruntM22, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event 21, 15, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerGruntM23, EVENT_OLIVINE_LIGHTHOUSE_JASMINE
	object_event 25, 10, SPRITE_ROCKET, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerGruntM27, EVENT_OLIVINE_LIGHTHOUSE_JASMINE

OlivineLighthouse2FRockyBeachSignScript:
	jumptext OlivineLighthouse2FRockyBeachSignText

OlivineLighthouse2FSouthIsleWoodsSignScript:
	jumptext OlivineLighthouse2FSouthIsleWoodsSignText

OlivineLighthouse2FRocketRematchScript:
	jumptextfaceplayer OlivineLighthouse2FRocketRematchText

OlivineLighthouse2FVisitorScript:
	jumptextfaceplayer OlivineLighthouse2FDefeatedTeamRocketText

OlivineLighthouse2FRockyBeachSignText:
	text "ROCKY BEACH."
	done

OlivineLighthouse2FPathSignText:
	text "TH."
	done

OlivineLighthouse2FSouthIsleWoodsSignText:
	text "SOUTH ISLE WOODS"
	done

	done

OlivineLighthouse2FRocketRematchText:
	text "Oh, you didn't get"
	line "enough back in the"
	cont "gate house?"

	para "If my #MON were"
	line "healed, I'd show"
	cont "you!"
	done

OlivineLighthouse2FDefeatedTeamRocketText:
	text "Wow, you took out"
	line "TEAM ROCKET all by"
	cont "yourself?"

	para "That's so cool!"

	para "I wish I was that"
	line "brave."

	para "I hid in the woods"
	line "when those guys"
	cont "attacked…"
	done

TrainerGruntM22SeenText:
	text "I don't remember"
	line "seeing you in town"
	cont "earlier."

	para "Doesn't matter!"

	para "If you get in our"
	line "way, don't expect"
	cont "mercy!"
	done

TrainerGruntM22BeatenText:
	text "What the?!"

	para "I should've stolen"
	line "better #MON!"
	done

OlivineLighthouse2FRocketDefeatedText:
	text "This whole thing"
	line "is pointless"
	cont "anyway."

	para "I haven't seen a"
	line "single legendary"
	cont "#MON here."
	done

TrainerGruntM22Script:
	endifjustbattled
	jumptextfaceplayer OlivineLighthouse2FRocketDefeatedText

TrainerGruntM23SeenText:
	text "You've got"
	line "#MON?"

	para "Hand them over!"
	done

TrainerGruntM23BeatenText:
	text "Well."

	para "That escalated"
	line "quickly."
	done

OlivineLighthouse2FHealPokemonText:
	text "Heal my #MON?"

	para "Nope. I make them"
	line "sit there fainted"

	para "and think about"
	line "what they've done."
	done

TrainerGruntM23Script:
	endifjustbattled
	jumptextfaceplayer OlivineLighthouse2FHealPokemonText

TrainerGruntM27SeenText:
	text "Oh, you're gonna"
	line "stop us?"

	para "Ha!"
	done

TrainerGruntM27BeatenText:
	text "No!"
	done

OlivineLighthouse2FRocketThreatText:
	text "You'll never stop"
	line "all of us."

	para "We're the great"
	line "and powerful TEAM"
	cont "ROCKET!"
	done

TrainerGruntM27Script:
	endifjustbattled
	jumptextfaceplayer OlivineLighthouse2FRocketThreatText

TrainerGruntM22:
	trainer GRUNTM, GRUNTM_22, EVENT_EXPLODING_TRAP_18, TrainerGruntM22SeenText, TrainerGruntM22BeatenText, 0, TrainerGruntM22Script

TrainerGruntM23:
	trainer GRUNTM, GRUNTM_23, EVENT_EXPLODING_TRAP_19, TrainerGruntM23SeenText, TrainerGruntM23BeatenText, 0, TrainerGruntM23Script

TrainerGruntM27:
	trainer GRUNTM, GRUNTM_27, EVENT_EXPLODING_TRAP_20, TrainerGruntM27SeenText, TrainerGruntM27BeatenText, 0, TrainerGruntM27Script
