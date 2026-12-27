BattleTower1F_MapScripts:
	def_scene_scripts

	def_callbacks

BattleTowerStoneMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, 17, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "DAWN STONE  500@"
	db "MOON STONE  500@"
	db "SUN STONE   500@"
	db "CANCEL@"

BattleTowerMedicineMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, 17, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "MAX REVIVE 2100@"
	db "MAX ETHER  2100@"
	db "MAX ELIXER 2100@"
	db "CANCEL@"

BattleTowerItemMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, 17, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "RARE CANDY  800@"
	db "PP UP       500@"
	db "#DOLL    400@"
	db "CANCEL@"

BattleTowerStoneVendor:
	faceplayer
	opentext
	writetext BattleTowerStoneGreetingText
	waitbutton
	checkitem COIN_CASE
	iffalse .NoCase
	sjump .Menu

.Menu:
	writetext BattleTowerStoneOfferText
	special DisplayCoinCaseBalance
	loadmenu BattleTowerStoneMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .DawnStone
	ifequal 2, .MoonStone
	ifequal 3, .SunStone
	sjump .Goodbye

.Goodbye:
	writetext BattleTowerStoneGoodbyeText
	waitbutton
	closetext
	end

.NoCase:
	writetext BattleTowerStoneNoCaseText
	waitbutton
	closetext
	end

.Confirm:
	writetext BattleTowerStoneConfirmText
	yesorno
	end

.NoCoins:
	writetext BattleTowerStoneNoCoinsText
	waitbutton
	closetext
	end

.NoRoom:
	writetext BattleTowerStoneNoRoomText
	waitbutton
	closetext
	end

.DawnStone:
	checkcoins 500
	ifequal HAVE_LESS, .NoCoins
	scall .Confirm
	iffalse .Menu
	verbosegiveitem DAWN_STONE, 1
	iffalse .NoRoom
	takecoins 500
	sjump .Goodbye

.MoonStone:
	checkcoins 500
	ifequal HAVE_LESS, .NoCoins
	scall .Confirm
	iffalse .Menu
	verbosegiveitem MOON_STONE, 1
	iffalse .NoRoom
	takecoins 500
	sjump .Goodbye

.SunStone:
	checkcoins 500
	ifequal HAVE_LESS, .NoCoins
	scall .Confirm
	iffalse .Menu
	verbosegiveitem SUN_STONE, 1
	iffalse .NoRoom
	takecoins 500
	sjump .Goodbye

BattleTowerStoneGreetingText:
	text "Hello hello!"

	para "I collect rare"
	line "evolution stones"
	cont "and sell them!"
	done

BattleTowerStoneOfferText:
	text "What would you"
	line "like to buy?"
	done

BattleTowerStoneNoCaseText:
	text "I'm sorry, you"
	line "don't seem to have"
	cont "a COIN CASE."
	done

BattleTowerStoneGoodbyeText:
	text "Come again!"
	done

BattleTowerStoneConfirmText:
	text "Are you sure?"
	done

BattleTowerStoneNoCoinsText:
	text "I'm sorry, you"
	line "don't have enough"
	cont "for that."
	done

BattleTowerStoneNoRoomText:
	text "You don't have"
	line "room for that…"
	done

BattleTowerMedicineVendor:
	faceplayer
	opentext
	writetext BattleTowerMedicineGreetingText
	waitbutton
	checkitem COIN_CASE
	iffalse .NoCase
	sjump .Menu

.Menu:
	writetext BattleTowerMedicineOfferText
	special DisplayCoinCaseBalance
	loadmenu BattleTowerMedicineMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .MaxRevive
	ifequal 2, .MaxEther
	ifequal 3, .MaxElixer
	sjump .Goodbye

.Goodbye:
	writetext BattleTowerMedicineGoodbyeText
	waitbutton
	closetext
	end

.NoCase:
	writetext BattleTowerMedicineNoCaseText
	waitbutton
	closetext
	end

.Confirm:
	writetext BattleTowerMedicineConfirmText
	yesorno
	end

.NoCoins:
	writetext BattleTowerMedicineNoCoinsText
	waitbutton
	closetext
	end

.NoRoom:
	writetext BattleTowerMedicineNoRoomText
	waitbutton
	closetext
	end

.MaxRevive:
	checkcoins 2100
	ifequal HAVE_LESS, .NoCoins
	scall .Confirm
	iffalse .Menu
	verbosegiveitem MAX_REVIVE, 1
	iffalse .NoRoom
	takecoins 2100
	sjump .Goodbye

.MaxEther:
	checkcoins 2100
	ifequal HAVE_LESS, .NoCoins
	scall .Confirm
	iffalse .Menu
	verbosegiveitem MAX_ETHER, 1
	iffalse .NoRoom
	takecoins 2100
	sjump .Goodbye

.MaxElixer:
	checkcoins 2100
	ifequal HAVE_LESS, .NoCoins
	scall .Confirm
	iffalse .Menu
	verbosegiveitem MAX_ELIXER, 1
	iffalse .NoRoom
	takecoins 2100
	sjump .Goodbye

BattleTowerMedicineGreetingText:
	text "Hey there! I sell"
	line "rare healing items"
	cont "for your #MON."
	done

BattleTowerMedicineOfferText:
	text "What do you need?"
	done

BattleTowerMedicineNoCaseText:
	text "Sorry, but you"
	line "have no coins…"
	done

BattleTowerMedicineGoodbyeText:
	text "Come back and see"
	line "me again!"
	done

BattleTowerMedicineConfirmText:
	text "Is that the one"
	line "you want?"
	done

BattleTowerMedicineNoCoinsText:
	text "Hmm, you can't"
	line "afford that…"
	done

BattleTowerMedicineNoRoomText:
	text "You don't have"
	line "room for that…"
	done

BattleTowerItemVendor:
	faceplayer
	opentext
	writetext BattleTowerItemGreetingText
	waitbutton
	checkitem COIN_CASE
	iffalse .NoCase
	sjump .Menu

.Menu:
	writetext BattleTowerItemOfferText
	special DisplayCoinCaseBalance
	loadmenu BattleTowerItemMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .RareCandy
	ifequal 2, .PPUp
	ifequal 3, .PokeDoll
	sjump .Goodbye

.Goodbye:
	writetext BattleTowerItemGoodbyeText
	waitbutton
	closetext
	end

.NoCase:
	writetext BattleTowerItemNoCaseText
	waitbutton
	closetext
	end

.Confirm:
	writetext BattleTowerItemConfirmText
	yesorno
	end

.NoCoins:
	writetext BattleTowerItemNoCoinsText
	waitbutton
	closetext
	end

.NoRoom:
	writetext BattleTowerItemNoRoomText
	waitbutton
	closetext
	end

.RareCandy:
	checkcoins 800
	ifequal HAVE_LESS, .NoCoins
	scall .Confirm
	iffalse .Menu
	verbosegiveitem RARE_CANDY, 1
	iffalse .NoRoom
	takecoins 800
	sjump .Goodbye

.PPUp:
	checkcoins 500
	ifequal HAVE_LESS, .NoCoins
	scall .Confirm
	iffalse .Menu
	verbosegiveitem PP_UP, 1
	iffalse .NoRoom
	takecoins 500
	sjump .Goodbye

.PokeDoll:
	checkcoins 400
	ifequal HAVE_LESS, .NoCoins
	scall .Confirm
	iffalse .Menu
	verbosegiveitem POKE_DOLL, 1
	iffalse .NoRoom
	takecoins 400
	sjump .Goodbye

BattleTowerItemGreetingText:
	text "What's up?"
	done

BattleTowerItemOfferText:
	text "Do you want to buy"
	line "something?"
	done

BattleTowerItemNoCaseText:
	text "Apparently not a"
	line "COIN CASE…"
	done

BattleTowerItemGoodbyeText:
	text "Come again!"
	done

BattleTowerItemConfirmText:
	text "Are you sure?"
	done

BattleTowerItemNoCoinsText:
	text "Well, I can't just"
	line "GIVE it away…"
	done

BattleTowerItemNoRoomText:
	text "Where would you"
	line "put it?"
	done

BattleTowerPrizeSign:
	jumptext BattleTowerPrizeSignText

BattleTowerPrizeSignText:
	text "BATTLE TOWER"

	para "Enjoy the PRACTICE"
	line "BATTLE MACHINES,"

	para "earn coins for"
	line "great prizes!"
	done

BattleTower1F_MapEvents:
	db 0, 0

	def_warp_events
	warp_event 8, 21, BATTLE_TOWER_GATE, 3
	warp_event 9, 21, BATTLE_TOWER_GATE, 4
	warp_event 8, 9, BATTLE_TOWER_2F, 1
	warp_event 9, 9, BATTLE_TOWER_2F, 2

	def_coord_events

	def_bg_events
	bg_event 10, 10, BGEVENT_READ, BattleTowerPrizeSign

	def_object_events
	object_event 6, 12, SPRITE_LASS, SPRITEMOVEDATA_SPINRANDOM_SLOW, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTowerMedicineVendor, -1
	object_event 13, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WANDER, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTowerItemVendor, -1
	object_event 13, 17, SPRITE_GRAMPS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTowerStoneVendor, -1
	object_event 12, 24, SPRITE_LASS, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_ROUTE_40_MONICA_OF_MONDAY
