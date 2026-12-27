DEF GOLDENRODDEPTSTORE6F_HOT_COCOA_PRICE EQU 200
DEF GOLDENRODDEPTSTORE6F_COFFEE_PRICE EQU 300
DEF GOLDENRODDEPTSTORE6F_ESPRESSO_PRICE EQU 350

GoldenrodDeptStore6F_MapScripts:
	def_scene_scripts

	def_callbacks

GoldenrodVendingMachine:
	opentext
	writetext GoldenrodVendingText

GoldenrodVendingMachine_Start:
	special PlaceMoneyTopRight
	loadmenu GoldenrodDeptStore6FMenuHeader1
	verticalmenu
	closewindow
	ifequal 1, GoldenrodVendingMachine_HotCocoa
	ifequal 2, GoldenrodVendingMachine_Coffee
	ifequal 3, GoldenrodVendingMachine_Espresso
	closetext
	end

GoldenrodVendingMachine_HotCocoa:
	checkmoney YOUR_MONEY, GOLDENRODDEPTSTORE6F_HOT_COCOA_PRICE
	ifequal HAVE_LESS, GoldenrodVendingMachine_NotEnoughMoney
	giveitem HOT_COCOA
	iffalse GoldenrodVendingMachine_NotEnoughSpace
	takemoney YOUR_MONEY, GOLDENRODDEPTSTORE6F_HOT_COCOA_PRICE
	getitemname STRING_BUFFER_3, HOT_COCOA
	sjump GoldenrodVendingMachine_VendItem

GoldenrodVendingMachine_Coffee:
	checkmoney YOUR_MONEY, GOLDENRODDEPTSTORE6F_COFFEE_PRICE
	ifequal HAVE_LESS, GoldenrodVendingMachine_NotEnoughMoney
	giveitem COFFEE
	iffalse GoldenrodVendingMachine_NotEnoughSpace
	takemoney YOUR_MONEY, GOLDENRODDEPTSTORE6F_COFFEE_PRICE
	getitemname STRING_BUFFER_3, COFFEE
	sjump GoldenrodVendingMachine_VendItem

GoldenrodVendingMachine_Espresso:
	checkmoney YOUR_MONEY, GOLDENRODDEPTSTORE6F_ESPRESSO_PRICE
	ifequal HAVE_LESS, GoldenrodVendingMachine_NotEnoughMoney
	giveitem ESPRESSO
	iffalse GoldenrodVendingMachine_NotEnoughSpace
	takemoney YOUR_MONEY, GOLDENRODDEPTSTORE6F_ESPRESSO_PRICE
	getitemname STRING_BUFFER_3, ESPRESSO
	sjump GoldenrodVendingMachine_VendItem

GoldenrodVendingMachine_VendItem:
	pause 10
	playsound SFX_ENTER_DOOR
	writetext GoldenrodClangText
	promptbutton
	itemnotify
	sjump GoldenrodVendingMachine_Start

GoldenrodVendingMachine_NotEnoughMoney:
	writetext GoldenrodVendingNoMoneyText
	waitbutton
	sjump GoldenrodVendingMachine_Start

GoldenrodVendingMachine_NotEnoughSpace:
	writetext GoldenrodVendingNoSpaceText
	waitbutton
	sjump GoldenrodVendingMachine_Start

GoldenrodDeptStore6FMenuHeader1:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "HOT COCOA    ¥{d:GOLDENRODDEPTSTORE6F_HOT_COCOA_PRICE}@"
	db "COFFEE       ¥{d:GOLDENRODDEPTSTORE6F_COFFEE_PRICE}@"
	db "ESPRESSO     ¥{d:GOLDENRODDEPTSTORE6F_ESPRESSO_PRICE}@"
	db "CANCEL@"

GoldenrodDeptStore6FLassScript:
	jumptextfaceplayer GoldenrodDeptStore6FLassText

GoldenrodDeptStore6FSuperNerdScript:
	jumptextfaceplayer GoldenrodDeptStore6FSuperNerdText

GoldenrodDeptStore6FDirectory:
	jumptext GoldenrodDeptStore6FDirectoryText

GoldenrodDeptStore6FElevatorButton:
	jumpstd ElevatorButtonScript

GoldenrodVendingText:
	text "A vending machine!"
	line "Here's the menu."
	done

GoldenrodClangText:
	text "Clang! A cup of"
	line "@"
	text_ram wStringBuffer3
	text_start
	cont "popped out!"
	done

GoldenrodVendingNoMoneyText:
	text "Oops, not enough"
	line "money."
	done

GoldenrodVendingNoSpaceText:
	text "There's no more"
	line "room for stuff."
	done

GoldenrodDeptStore6FLassText:
	text "Do you listen to"
	line "LUCKY CHANNEL?"

	para "If you want to"
	line "win, trade #MON"

	para "with as many peo-"
	line "ple as possible to"

	para "get different ID"
	line "numbers."
	done

GoldenrodDeptStore6FSuperNerdText:
	text "If you're tired,"
	line "try the vending"
	cont "machine's drinks."

	para "Your #MON will"
	line "love them too."
	done

GoldenrodDeptStore6FDirectoryText:
	text "Take a Break from"
	line "Shopping!"

	para "6F ROOFTOP SQUARE"
	done

GoldenrodDeptStore6F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 15,  0, GOLDENROD_DEPT_STORE_5F, 2
	warp_event  2,  0, GOLDENROD_DEPT_STORE_ELEVATOR, 1

	def_coord_events

	def_bg_events
	bg_event 14,  0, BGEVENT_READ, GoldenrodDeptStore6FDirectory
	bg_event  3,  0, BGEVENT_READ, GoldenrodDeptStore6FElevatorButton
	bg_event  8,  1, BGEVENT_UP, GoldenrodVendingMachine
	bg_event  9,  1, BGEVENT_UP, GoldenrodVendingMachine
	bg_event 10,  1, BGEVENT_UP, GoldenrodVendingMachine
	bg_event 11,  1, BGEVENT_UP, GoldenrodVendingMachine

	def_object_events
	object_event 9, 4, SPRITE_LASS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStore6FLassScript, -1
	object_event 12, 4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, GoldenrodDeptStore6FSuperNerdScript, -1
