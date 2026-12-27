AzaleaPokecenter1F_MapScripts:
	def_scene_scripts
	scene_script AzaleaPokecenter1FNoopScene ; unusable

	def_callbacks

AzaleaPokecenter1FNoopScene:
	end

AzaleaPokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

	jumptextfaceplayer AzaleaPokecenter1FGentlemanText

AzaleaPokecenter1FFishingGuruScript:
	jumptextfaceplayer AzaleaPokecenter1FFishingGuruText

AzaleaPokecenter1FPokefanFScript:
	jumptextfaceplayer AzaleaPokecenter1FPokefanFText

AzaleaPokecenter1FGentlemanText:
	text "Snow on the ground"
	line "Snow on the ground"

	para "Lookin' like a"
	line "FOOL with snow on"
	cont "the ground!"
	done

AzaleaPokecenter1FFishingGuruText:
	text "I heard that"
	line "JOSEFIG once"
	cont "bought Linux.  "
	done

AzaleaPokecenter1FPokefanFText:
	text "Do you know about"
	line "APRICORNS? "

	para "They don't grow "
	line "in winter. "

	para "The trees will"
	line "still grow normal"
	cont "BERRIES though. "

	para "At least KURT has "
	line "a stock of custom"
	cont "balls he sells in"
	cont "the winter time. "
	done

AzaleaPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 5, 7, AZALEA_TOWN, 1
	warp_event 6, 7, AZALEA_TOWN, 1
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 5, 1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaPokecenter1FNurseScript, -1
	object_event 9, 4, SPRITE_ROCKER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaPokecenter1FCoolestThingScript, -1
	object_event 2, 5, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaPokecenter1FFishingGuruScript, -1
	object_event 11, 2, SPRITE_POKEFAN_F, SPRITEMOVEDATA_WANDER, 1, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, AzaleaPokecenter1FPokefanFScript, -1

AzaleaPokecenter1FCoolestThingScript:
	faceplayer
	opentext
	writetext AzaleaPokecenter1FCoolestThingQuestionText
	yesorno
	iftrue AzaleaPokecenter1FCoolestThingAgreeScript
	writetext AzaleaPokecenter1FCoolestThingDisagreeText
	promptbutton
	callasm AzaleaPokecenter1FNameCoolestThing
	writetext AzaleaPokecenter1FCoolestThingNewAnswerText
	waitbutton
	closetext
	end

AzaleaPokecenter1FCoolestThingAgreeScript:
	writetext AzaleaPokecenter1FCoolestThingAgreeText
	waitbutton
	closetext
	end

AzaleaPokecenter1FCoolestThingQuestionText:
	text "No matter where"
	line "you go, <MOM> is"
	cont "the coolest thing"
	cont "around!"

	para "Isn't that so?"
	done

AzaleaPokecenter1FCoolestThingDisagreeText:
	text "What?! <MOM>"
	line "isn't the coolest"
	cont "thing around?"

	para "Well, what IS the"
	line "coolest thing"
	cont "these days?"
	done

AzaleaPokecenter1FCoolestThingNewAnswerText:
	text "Oh, yeah! I got it"
	line "now!"

	para "<MOM> is totally"
	line "the best thing"
	cont "ever!"
	done

AzaleaPokecenter1FCoolestThingAgreeText:
	text "You know it! I"
	line "just can't get"
	cont "enough of <MOM>!"
	done

AzaleaPokecenter1FNameCoolestThing:
	ld b, NAME_MOM
	ld de, wMomsName
	farcall _NamingScreen
	ld hl, wMomsName
	ld de, .DefaultName
	call InitName
	ret

.DefaultName:
	db "RARITY@"
