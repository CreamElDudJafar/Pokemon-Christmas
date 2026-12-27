SECTION "Move Tutor", ROMX

GetTutorMoveName:
	ld a, [wScriptVar]
	ld [wNamedObjectIndex], a
	ld [wTutorMove], a
	call GetMoveName
	ld hl, wStringBuffer5
	call CopyName2
	ret

CheckTutorCompatibility:
	ld a, [wTutorMove]
	cp ATTRACT
	jr z, .check_attract
.check_exceptions
	ld a, [wScriptVar]
	ld b, a
	ld de, TutorExceptions
.loop
	ld a, [de]
	inc de
	cp b
	jr z, .cant_learn
	cp -1
	jr nz, .loop
.can_learn
	ld a, TRUE
	ld [wScriptVar], a
	ret
.cant_learn
	xor a
	ld [wScriptVar], a
	ld hl, TutorIncompatibleText
	call PrintText
	ret
.check_attract
	ld a, [wScriptVar]
	cp MEW
	jr z, .check_exceptions
	dec a
	call GetTutorGenderRatio
	cp GENDER_UNKNOWN
	jr z, .cant_learn
	jr nz, .check_exceptions

GetTutorGenderRatio:
	push hl
	push de
	ld hl, BaseData + BASE_GENDER
	ld bc, BASE_DATA_SIZE
	call AddNTimes
	ld a, BANK(BaseData)
	call GetFarByte
	pop de
	pop hl
	ret

GetTutorPartyItemAddress:
	ld hl, wPartyMon1Item
	ld a, [wCurPartyMon]
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ret

WriteTutorMove:
	ld a, [wTutorMove]
	ld [hl], a
	ld de, MON_PP - MON_MOVES
	add hl, de
	dec a
	call GetTutorMovePP
	ld [hl], a
	ret

GetTutorMovePP:
	push hl
	push de
	ld hl, Moves + MOVE_PP
	ld bc, MOVE_LENGTH
	call AddNTimes
	ld a, BANK(Moves)
	call GetFarByte
	pop de
	pop hl
	ret

CheckAlreadyKnowsTutorMove:
	call GetTutorPartyItemAddress
	ld a, [wTutorMove]
	ld b, NUM_MOVES
.loop
	inc hl
	cp [hl]
	jr z, .known
	dec b
	jr nz, .loop
	xor a
	ld [wScriptVar], a
	ret
.known
	ld a, TRUE
	ld [wScriptVar], a
	ld hl, TutorAlreadyKnowsText
	call PrintText
	ret

TutorExceptions:
	db CATERPIE, METAPOD, WEEDLE, KAKUNA
	db MAGIKARP, DITTO, UNOWN, WOBBUFFET, SMEARGLE, -1

FindEmptyTutorMoveSlot:
	call GetTutorPartyItemAddress
	inc hl
	ld b, NUM_MOVES
	ld c, 1
.loop
	ld a, [hli]
	cp NO_MOVE
	jr z, .empty
	inc c
	dec b
	jr nz, .loop
	ld a, TRUE
	ld [wScriptVar], a
	ret
.empty
	ld a, FALSE
	ld [wScriptVar], a
	add a, c
	ld [wTutorMoveSlot], a
	ret

TeachTutorMove:
	call GetTutorPartyItemAddress
	ld a, [wTutorMoveSlot]
	ld e, a
	ld d, 0
	add hl, de
	call WriteTutorMove
	ret

LoadTutorMenuGFX:
	ld hl, vTiles0
	ld de, $7f40
	lb bc, $27, 12
	jp Get2bpp

ChooseTutorMoveToForget:
	call GetTutorPartyItemAddress
	inc hl
	ld bc, NUM_MOVES
	ld de, wListMoves_MoveIndicesBuffer
	call CopyBytes
	hlcoord 5, 2
	ld b, 8
	ld c, 13
	call Textbox
	call WaitBGMap2
	call SetDefaultBGPAndOBP
	hlcoord 7, 4
	ld a, 2 * SCREEN_WIDTH
	ld [wListMovesLineSpacing], a
	predef ListMoves
	ld a, 4
	ld [w2DMenuCursorInitY], a
	ld a, 6
	ld [w2DMenuCursorInitX], a
	ld a, [wNumMoves]
	inc a
	ld [w2DMenuNumRows], a
	ld a, 1
	ld [w2DMenuNumCols], a
	ld [wMenuCursorY], a
	ld [wMenuCursorX], a
	ld a, PAD_A | PAD_B
	ld [wMenuJoypadFilter], a
	ld a, _2DMENU_WRAP_UP_DOWN
	ld [w2DMenuFlags1], a
	xor a
	ld [w2DMenuFlags2], a
	ld a, 2 << 4
	ld [w2DMenuCursorOffsets], a
	callfar TutorMoveMenu
	ret

ReplaceTutorMove:
	ld hl, wListMoves_MoveIndicesBuffer - 1
	ld a, [wMenuCursorY]
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetMoveName
	ld hl, wStringBuffer4
	call CopyName2
	call GetTutorPartyItemAddress
	ld a, [wMenuCursorY]
	ld e, a
	ld d, 0
	add hl, de
	call WriteTutorMove
	ret

SECTION "Tutor Move Menu", ROMX

TutorMoveMenu:
	call Place2DMenuCursor
	call _ScrollingMenuJoypad.menu_joypad_loop
	ret

SECTION "Get Department Store Prize", ROMX

GetDepartmentStorePrize:
	ld a, [wScriptVar]
	ld c, a
	ld b, 0
	ld hl, DepartmentStorePrizes
	add hl, bc
	ld a, [hl]
	ld [wScriptVar], a
	ret

DepartmentStorePrizes:
	db ORAN_BERRY
	db SITRUS_BERRY
	db PECHA_BERRY
	db CHERI_BERRY
	db ASPEAR_BERRY
	db RAWST_BERRY
	db PERSIM_BERRY
	db CHESTO_BERRY
	db LUM_BERRY
	db LEPPA_BERRY
	db BERRY_JUICE
	db HP_UP
	db PROTEIN
	db IRON
	db CARBOS
	db CALCIUM
	db RARE_CANDY
	db REPEL
	db REVIVE
	db ETHER
	db ELIXER
	db MAX_REPEL
	db MAX_REVIVE
	db MAX_ETHER
	db MAX_ELIXER
	db MOON_STONE
	db FIRE_STONE
	db THUNDERSTONE
	db WATER_STONE
	db LEAF_STONE
	db SUN_STONE
	db HEART_SCALE
	db NUGGET
	db PEARL
	db BIG_PEARL
	db STARDUST
	db STAR_PIECE
	db TM_ICY_WIND
	db TM_ICE_PUNCH
	db TM_BLIZZARD
	db TM_HYPER_BEAM
