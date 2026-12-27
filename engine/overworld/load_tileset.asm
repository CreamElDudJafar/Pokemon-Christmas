SECTION "Load Christmas Tileset", ROMX

LoadChristmasTileset::
	ld hl, wTilesetAddress
	ld a, [hli]
	ld b, [hl]
	ld c, a
	ld a, [wTilesetBank]
	ld e, a
	ldh a, [rSVBK]
	ld d, a
	ld hl, sp + 0

	ld a, 6
	ldh [rSVBK], a
	ld sp, $dfff
	push hl
	push de
	ld h, b
	ld l, c
	ld a, e
	ld de, $d000
	call FarDecompress

	ld hl, $d000
	ld de, vTiles2
	ld bc, 96 tiles
	call CopyBytes
	ldh a, [rVBK]
	push af
	ld a, 1
	ldh [rVBK], a
	ld hl, $d600
	ld de, vTiles2
	ld bc, 96 tiles
	call CopyBytes
	pop af
	ldh [rVBK], a

	pop de
	pop hl
	ld a, d
	ldh [rSVBK], a
	ld sp, hl
	ld a, [wMapTileset]
	cp 0
	jr z, .load_roof
	cp 0
	jr z, .load_roof
	jr .done

.load_roof
	farcall LoadMapGroupRoof
.done
	xor a
	ldh [hTileAnimFrame], a
	ret
