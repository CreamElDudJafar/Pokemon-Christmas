	object_const_def
	const CINNABARISLAND_LASS

CinnabarIsland_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, CinnabarIslandFlypointCallback

CinnabarIslandFlypointCallback:
	setflag ENGINE_FLYPOINT_CINNABAR
	endcallback

CinnabarIslandGiovanniScript:
	jumptextfaceplayer CinnabarIslandGiovanniText

	writetext CinnabarIslandGiovanniText
	waitbutton
	closetext
	playsound SFX_WARP_TO
	applymovement CINNABARISLAND_LASS, CinnabarIslandGiovanniTeleport
	disappear CINNABARISLAND_LASS
	clearevent EVENT_VIRIDIAN_GYM_GIOVANNI
	end

CinnabarIslandGymSign:
	jumptext CinnabarIslandGymSignText

CinnabarIslandSign:
	jumptext CinnabarIslandSignText

CinnabarIslandPokecenterSign:
	jumpstd PokecenterSignScript

CinnabarIslandHiddenRareCandy:
	hiddenitem RARE_CANDY, EVENT_CINNABAR_ISLAND_HIDDEN_RARE_CANDY

CinnabarIslandGiovanniTeleport:
	teleport_from
	step_end

CinnabarIslandGiovanniText:
	text "There isn't much"
	line "to do here these"
	cont "days."

	para "At least they've"
	line "started clearing"

	para "some of this"
	line "rubble out of the"
	cont "way, finally."
	done

CinnabarIslandGymSignText:
	text "CINNABAR ISLAND"
	line "#MON GYM"

	para "LEADER: BLAINE"

	para "The Hotheaded"
	line "quiz master."
	done

CinnabarIslandSignText:
	text "CINNABAR ISLAND"

	para "The Fiery Town of"
	line "Burning Desire"
	done

SwimmermHaroldSeenText:
	text "Have you ever gone"
	line "swimming in the"
	cont "sea at night?"
	done

SwimmermHaroldBeatenText:
	text "Glub…"
	done

SwimmermHaroldAfterBattleText:
	text "At night, the sea"
	line "turns black. It"

	para "feels like it will"
	line "swallow you up."
	done

SwimmermTuckerSeenText:
	text "Pant, pant…"
	line "Just… a little…"

	para "farther… to…"
	line "FUCHSIA…"
	done

SwimmermTuckerBeatenText:
	text "I'm drowning!"
	done

SwimmermTuckerAfterBattleText:
	text "I… asked my girl-"
	line "friend to swim to"
	cont "FUCHSIA… Gasp…"
	done

SwimmerfDawnSeenText:
	text "I'm disgusted by"
	line "wimpy people!"
	done

SwimmerfDawnBeatenText:
	text "I could beat you"
	line "at swimming…"
	done

SwimmerfDawnAfterBattleText:
	text "It's a quick swim"
	line "between FUCHSIA"

	para "and SEAFOAM IS-"
	line "LANDS…"

	para "Sheesh, some big"
	line "man my boyfriend"

	para "is! What a wimp!"
	done

SwimmermJeromeSeenText:
	text "Swimming?"
	line "I'm lousy at it."

	para "I'm just splashing"
	line "around in these"
	cont "shallow waters."
	done

SwimmermJeromeBeatenText:
	text "I thought I could"
	line "win."
	done

SwimmermJeromeAfterBattleText:
	text "I might be bad at"
	line "swimming, but I"
	cont "love the sea."
	done

Route19Fisher1Text_RocksCleared:
	text "I'm all sweaty."
	line "Time for a swim!"
	done

Route19Fisher2Text:
	text "Who knows how long"
	line "it would take to"
	cont "move this boulder…"
	done

CinnabarIsland_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 11, 11, CINNABAR_POKECENTER_1F, 1
	warp_event 18, 4, SEAFOAM_GYM, 1

	def_coord_events

	def_bg_events
	bg_event 12, 11, BGEVENT_READ, CinnabarIslandPokecenterSign
	bg_event 16, 4, BGEVENT_READ, CinnabarIslandGymSign
	bg_event 9, 9, BGEVENT_READ, CinnabarIslandSign
	bg_event 10, 2, BGEVENT_ITEM, CinnabarIslandHiddenRareCandy

	def_object_events
	object_event 6, 9, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 4, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CinnabarIslandGiovanniScript, -1
