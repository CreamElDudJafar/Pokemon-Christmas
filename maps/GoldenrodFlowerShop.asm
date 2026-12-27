	object_const_def
	const GOLDENRODFLOWERSHOP_TEACHER
	const GOLDENRODFLOWERSHOP_FLORIA

GoldenrodFlowerShop_MapScripts:
	def_scene_scripts

	def_callbacks

FlowerShopTeacherScript:
	checkevent EVENT_GOT_SQUIRTBOTTLE
	iftrue FlowerShopTeacherScript_Lalala
	checkflag ENGINE_PLAINBADGE
	iffalse FlowerShopTeacherScript_Lalala
	faceplayer
	opentext
	writetext GoldenrodFlowerShopTeacherBetterThanWhitneyText
	promptbutton
	verbosegiveitem LEAF_STONE, 1
	setevent EVENT_GOT_SQUIRTBOTTLE
	closetext

FlowerShopTeacherScript_Lalala:
	turnobject GOLDENRODFLOWERSHOP_TEACHER, LEFT
	opentext
	writetext GoldenrodFlowerShopTeacherLalalaHavePlentyOfWaterText
	waitbutton
	closetext
	end

FlowerShopFloriaScript:
	faceplayer
	opentext
	checkflag ENGINE_PLAINBADGE
	iffalse FlowerShopFloriaScript_NoPlainBadge
	writetext GoldenrodFlowerShopFloriaJumpsInSurpriseText
	waitbutton
	closetext
	end

FlowerShopFloriaScript_NoPlainBadge:
	writetext GoldenrodFlowerShopFloriaMustBeAMonText
	waitbutton
	closetext
	end

FlowerShopShelf1: ; unreferenced
	jumpstd PictureBookshelfScript

FlowerShopShelf2: ; unreferenced
	jumpstd MagazineBookshelfScript

FlowerShopRadio: ; unreferenced
	jumpstd Radio2Script

GoldenrodFlowerShopTeacherBetterThanWhitneyText:
	text "Nice, you beat"
	line "WHITNEY! "

	para "Here, take this"
	line "LEAF STONE as a"
	cont "gift."

	para "That will make"
	line "certain GRASS type"
	cont "#MON evolve."

	para "I'm sure a trainer"
	line "like you will put"
	cont "that to good use!"
	done

GoldenrodFlowerShopTeacherLalalaHavePlentyOfWaterText:
	text "Lalala lalalala."
	line "Have plenty of"
	cont "water, my lovely!"
	done

GoldenrodFlowerShopFloriaMustBeAMonText:
	text "I love tending to"
	line "these plants."

	para "In the winter, we"
	line "even sell these"
	cont "Christmas trees."
	done

GoldenrodFlowerShopOfferText:
	text "ou know what?"
	line "If you can beat"

	para "WHITNEY, I'll give"
	line "you something"
	cont "special!"
	done

GoldenrodFlowerShopFloriaJumpsInSurpriseText:
	text "This summer there"
	line "was a wiggly tree"
	cont "near VIOLET."

	para "It turned out to"
	line "be a #MON!"
	done

GoldenrodFlowerShop_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, GOLDENROD_CITY, 6
	warp_event  3,  7, GOLDENROD_CITY, 6

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, FlowerShopTeacherScript, -1
	object_event  5,  6, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, FlowerShopFloriaScript, -1
