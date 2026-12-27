Route28Port_MapScripts:
Route28Port_MapEvents:
	db 0, 0

	def_warp_events
	warp_event 5, 0, ROUTE_28, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event 4, 3, SPRITE_FISHING_GURU, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route28PortSailorScript, -1

Route28PortVoyageDeclinedText:
	text "Oh well, that's"
	line "too bad then!"
	done

Route28PortDeclineVoyageScript:
	writetext Route28PortVoyageDeclinedText
	waitbutton
	closetext
	end

Route28PortSailorScript:
	faceplayer
	opentext
	writetext Route28PortSailToOlivineText
	promptbutton
	yesorno
	iffalse Route28PortDeclineVoyageScript
	writetext CianwoodPhotoStudioAllAboardText
	waitbutton
	closetext
	special ReloadSpritesNoPalettes
	pause 15
	warpfacing UP, CIANWOOD_PHOTO_STUDIO, 5, 3
	special FadeInFromBlack
	end

Route28PortSailToOlivineText:
	text "I'll soon set sail"
	line "for OLIVINE. "

	para "Will you be coming"
	line "aboard?"
	done
