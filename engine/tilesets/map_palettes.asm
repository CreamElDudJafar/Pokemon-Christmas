.LoadOverworldAttrmapPals::
	ld hl, wTilemap
	ld de, wAttrmap
	ld b, SCREEN_HEIGHT
.row
	ld c, SCREEN_WIDTH
.load_tile
	ld a, [hl]
	push hl
	srl a
	jr c, .load_odd
	ld hl, wTilesetPalettes
	add a, [hl]
	ld l, a
	ld a, [wTilesetPalettes + 1]
	adc a, 0
	ld h, a
	ld a, [hl]
	and $0f
	jr .load_store

.load_odd
	ld hl, wTilesetPalettes
	add a, [hl]
	ld l, a
	ld a, [wTilesetPalettes + 1]
	adc a, 0
	ld h, a
	ld a, [hl]
	swap a
	and $0f
.load_store
	pop hl
	ld [de], a
	res 7, [hl]
	inc hl
	inc de
	dec c
	jr nz, .load_tile
	dec b
	jr nz, .row
	ret

.ScrollBGMapPalettes::
	ld hl, wBGMapBuffer
	ld de, wBGMapPalBuffer
.scroll_tile
	ld a, [hl]
	push hl
	srl a
	jr c, .scroll_odd
	ld hl, wTilesetPalettes
	add a, [hl]
	ld l, a
	ld a, [wTilesetPalettes + 1]
	adc a, 0
	ld h, a
	ld a, [hl]
	and $0f
	jr .scroll_store

.scroll_odd
	ld hl, wTilesetPalettes
	add a, [hl]
	ld l, a
	ld a, [wTilesetPalettes + 1]
	adc a, 0
	ld h, a
	ld a, [hl]
	swap a
	and $0f
.scroll_store
	pop hl
	ld [de], a
	res 7, [hl]
	inc hl
	inc de
	dec c
	jr nz, .scroll_tile
	ret
