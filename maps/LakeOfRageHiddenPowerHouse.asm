	object_const_def
	const LAKEOFRAGEHIDDENPOWERHOUSE_FISHER

LakeOfRageHiddenPowerHouse_MapScripts:
	def_scene_scripts

	def_callbacks

HiddenPowerGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM10_HIDDEN_POWER
	iftrue HiddenPowerGuy_AlreadyGotItem
	writetext HiddenPowerGuyText1
	promptbutton
	verbosegiveitem TM_BLIZZARD
	iffalse HiddenPowerGuy_Done
	setevent EVENT_GOT_TM10_HIDDEN_POWER
	writetext HiddenPowerGuyText2
	waitbutton
	closetext
	end

HiddenPowerGuy_AlreadyGotItem:
	writetext HiddenPowerGuyText3
	waitbutton

HiddenPowerGuy_Done:
	closetext
	end

LakeOfRageHiddenPowerHouseDifficultBookshelfScript:
	jumpstd DifficultBookshelfScript

HiddenPowerGuyText1:
	text "The world is"
	line "covered in a"
	cont "blanket of snow."

	para "In times like"
	line "these, no #MON"
	cont "skill is better"
	cont "suited than this."

	para "I want you to have"
	line "this TM, and use"
	cont "it."
	done

HiddenPowerGuyText2:
	text "That TM teaches"
	line "BLIZZARD. "

	para "Your #MON will"
	line "be as powerful as"
	cont "the winter wind. "

	para "They will blow"
	line "away your opponent"
	cont "like winter blows"
	cont "away the autumn. "
	done

HiddenPowerGuyText3:
	text "I am meditating…"
	done

LakeOfRageHiddenPowerHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, LAKE_OF_RAGE, 1
	warp_event  3,  7, LAKE_OF_RAGE, 1

	def_coord_events

	def_bg_events
	bg_event 0, 1, BGEVENT_READ, LakeOfRageHiddenPowerHouseDifficultBookshelfScript
	bg_event 1, 1, BGEVENT_READ, LakeOfRageHiddenPowerHouseDifficultBookshelfScript

	def_object_events
	object_event  2,  3, SPRITE_FISHER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, HiddenPowerGuy, -1
