DEF CELADONDEPTSTORE6F_HOT_COCOA_PRICE EQU 200
DEF CELADONDEPTSTORE6F_COFFEE_PRICE EQU 300
DEF CELADONDEPTSTORE6F_ESPRESSO_PRICE EQU 350

CeladonDeptStore6F_MapScripts:
	def_scene_scripts

	def_callbacks

CeladonDeptStore6FSuperNerdScript:
	jumptextfaceplayer CeladonDeptStore6FSuperNerdText

CeladonDeptStore6FYoungsterScript:
	jumptextfaceplayer CeladonDeptStore6FYoungsterText

CeladonDeptStore6FVendingMachine:
	opentext
	writetext CeladonVendingText

CeladonDeptStore6FVendingMachine_Start:
	special PlaceMoneyTopRight
	loadmenu CeladonDeptStore6FMenuHeader1
	verticalmenu
	closewindow
	ifequal 1, CeladonDeptStore6FVendingMachine_HotCocoa
	ifequal 2, CeladonDeptStore6FVendingMachine_Coffee
	ifequal 3, CeladonDeptStore6FVendingMachine_Espresso
	closetext
	end

CeladonDeptStore6FVendingMachine_HotCocoa:
	checkmoney YOUR_MONEY, CELADONDEPTSTORE6F_HOT_COCOA_PRICE
	ifequal HAVE_LESS, CeladonDeptStore6FVendingMachine_NotEnoughMoney
	giveitem HOT_COCOA
	iffalse CeladonDeptStore6FVendingMachine_NotEnoughSpace
	takemoney YOUR_MONEY, CELADONDEPTSTORE6F_HOT_COCOA_PRICE
	getitemname STRING_BUFFER_3, HOT_COCOA
	sjump CeladonDeptStore6FVendingMachine_VendItem

CeladonDeptStore6FVendingMachine_Coffee:
	checkmoney YOUR_MONEY, CELADONDEPTSTORE6F_COFFEE_PRICE
	ifequal HAVE_LESS, CeladonDeptStore6FVendingMachine_NotEnoughMoney
	giveitem COFFEE
	iffalse CeladonDeptStore6FVendingMachine_NotEnoughSpace
	takemoney YOUR_MONEY, CELADONDEPTSTORE6F_COFFEE_PRICE
	getitemname STRING_BUFFER_3, COFFEE
	sjump CeladonDeptStore6FVendingMachine_VendItem

CeladonDeptStore6FVendingMachine_Espresso:
	checkmoney YOUR_MONEY, CELADONDEPTSTORE6F_ESPRESSO_PRICE
	ifequal HAVE_LESS, CeladonDeptStore6FVendingMachine_NotEnoughMoney
	giveitem ESPRESSO
	iffalse CeladonDeptStore6FVendingMachine_NotEnoughSpace
	takemoney YOUR_MONEY, CELADONDEPTSTORE6F_ESPRESSO_PRICE
	getitemname STRING_BUFFER_3, ESPRESSO
	sjump CeladonDeptStore6FVendingMachine_VendItem

CeladonDeptStore6FVendingMachine_VendItem:
	pause 10
	playsound SFX_ENTER_DOOR
	writetext CeladonClangText
	promptbutton
	itemnotify
	sjump CeladonDeptStore6FVendingMachine_Start

CeladonDeptStore6FVendingMachine_NotEnoughMoney:
	writetext CeladonVendingNoMoneyText
	waitbutton
	sjump CeladonDeptStore6FVendingMachine_Start

CeladonDeptStore6FVendingMachine_NotEnoughSpace:
	writetext CeladonVendingNoSpaceText
	waitbutton
	sjump CeladonDeptStore6FVendingMachine_Start

CeladonDeptStore6FMenuHeader1:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "HOT COCOA    ¥{d:CELADONDEPTSTORE6F_HOT_COCOA_PRICE}@"
	db "COFFEE       ¥{d:CELADONDEPTSTORE6F_COFFEE_PRICE}@"
	db "ESPRESSO     ¥{d:CELADONDEPTSTORE6F_ESPRESSO_PRICE}@"
	db "CANCEL@"

CeladonDeptStore6FDirectory:
	jumptext CeladonDeptStore6FDirectoryText

CeladonDeptStore6FElevatorButton: ; unreferenced
	jumpstd ElevatorButtonScript

CeladonVendingText:
	text "A vending machine!"
	line "Here's the menu."
	done

CeladonClangText:
	text "Clang!"

	para "@"
	text_ram wStringBuffer3
	text_start
	line "popped out."
	done

CeladonVendingNoMoneyText:
	text "Oops, not enough"
	line "money…"
	done

CeladonVendingNoSpaceText:
	text "There's no more"
	line "room for stuff…"
	done

CeladonDeptStore6FSuperNerdText:
	text "I missed the promo"
	line "event this Fall."

	para "I wonder when the"
	line "next one will be?"
	done

CeladonDeptStore6FYoungsterText:
	text "I wish they gave"
	line "free refills on"
	cont "the coffee."
	done

CeladonDeptStore6FDirectoryText:
	text "6F: ROOFTOP SQUARE"
	line "VENDING MACHINES"
	done

CeladonDeptStore6F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15,  0, CELADON_DEPT_STORE_5F, 2
	warp_event  2,  0, CELADON_DEPT_STORE_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 14,  0, BGEVENT_READ, CeladonDeptStore6FDirectory
	bg_event  3,  0, BGEVENT_READ, CeladonDeptStore1FElevatorButton
	bg_event  8,  1, BGEVENT_UP, CeladonDeptStore6FVendingMachine
	bg_event  9,  1, BGEVENT_UP, CeladonDeptStore6FVendingMachine
	bg_event 10,  1, BGEVENT_UP, CeladonDeptStore6FVendingMachine
	bg_event 11,  1, BGEVENT_UP, CeladonDeptStore6FVendingMachine

	def_object_events
	object_event 4, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CeladonDeptStore6FSuperNerdScript, -1
	object_event 12, 5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, CeladonDeptStore6FYoungsterScript, -1
