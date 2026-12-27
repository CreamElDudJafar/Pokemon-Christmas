SECTION "Load Player Backpic", ROMX

LoadPlayerBackpic:
	ld a, [wBattleType]
	cp BATTLETYPE_TUTORIAL
	jr nz, .check_gender
	ld b, BANK(DudeBackpic)
	ld hl, DudeBackpic
	jp .copy
.check_gender
	ld a, [wPlayerGender]
	cp FEMALE
	jr nz, .hiro
	ld b, BANK(MeiBackpic)
	ld hl, MeiBackpic
	jp .copy
.hiro
	ld b, BANK(ChrisBackpic)
	ld hl, ChrisBackpic
	jp .copy
.copy
	ld de, vTiles2 tile $31
	ld c, 7 * 7
	predef DecompressGet2bpp
	ret

SECTION "Load Fishing GFX", ROMX

LoadFishingGFX:
	call GetFishingFrame0
	ld hl, vTiles0 tile 2
	lb bc, BANK(HiroFishingGFX), 2
	call Get2bpp
	call GetFishingFrame1
	ld hl, vTiles0 tile 6
	lb bc, BANK(HiroFishingGFX), 2
	call Get2bpp
	call GetFishingFrame2
	ld hl, vTiles0 tile 10
	lb bc, BANK(HiroFishingGFX), 2
	call Get2bpp
	ld de, FishingRodTiles
	ld hl, vTiles1 tile $7c
	lb bc, BANK(HiroFishingGFX), 2
	call Get2bpp
	ret

SECTION "Place Mei Naming Sprite", ROMX

PlaceMeiNamingSprite:
	call LoadMeiStandingTiles
	push de
	ld hl, vTiles0
	lb bc, BANK(MeiSpriteGFX), 4
	call Request2bpp
	pop de
	ld hl, 12 tiles
	add hl, de
	ld e, l
	ld d, h
	ld hl, vTiles0 tile 4
	lb bc, BANK(MeiSpriteGFX), 4
	call Request2bpp
	xor a
	ld hl, wSpriteAnimDict
	ld [hli], a
	ld [hl], a
	depixel 4, 4, 4, 0
	ld a, SPRITE_ANIM_OBJ_RED_WALK
	call InitSpriteAnimStruct
	ret

LoadMeiStandingTiles:
	ld de, MeiSpriteGFX
	ld hl, vTiles0
	lb bc, BANK(MeiSpriteGFX), 4
	jp Get2bpp

SECTION "Get Trainer Card GFX", ROMX

GetTrainerCardGFX:
	ld hl, GfxPlayerHiroCard
	ld a, [wMap1ObjectHour1]
	bit 2, a
	jr nz, .done
	ld a, [wPlayerGender]
	bit 0, a
	jr z, .done
	ld hl, GfxPlayerMeiCard
.done
	ret

SECTION "Player Map Tiles", ROMX

SelectPlayerTiles:
	call LoadHiroTiles
	ld a, [wMap1ObjectHour1]
	bit 2, a
	jr nz, .done
	ld a, [wPlayerGender]
	bit 0, a
	jr z, .done
	call LoadMeiTiles
.done
	ret

LoadHiroTiles:
	farcall CopyHiroTiles
	ret

LoadMeiTiles:
	farcall CopyMeiTiles
	ret

GetPlayerTileBank:
	lb bc, BANK(ChrisSpriteGFX), 4
	bit 2, a
	jr nz, .done
	ld a, [wPlayerGender]
	bit 0, a
	jr z, .done
	lb bc, BANK(MeiSpriteGFX), 4
.done
	ret

GetStandingTiles:
	ld de, ChrisSpriteGFX
	bit 2, a
	jr nz, .done
	ld a, [wPlayerGender]
	bit 0, a
	jr z, .done
	ld de, MeiSpriteGFX
.done
	ret

GetWalkingTiles:
	ld de, ChrisSpriteGFX tile 12
	bit 2, a
	jr nz, .done
	ld a, [wPlayerGender]
	bit 0, a
	jr z, .done
	ld de, MeiSpriteGFX tile 12
.done
	ret

SECTION "Copy Player Tiles", ROMX

CopyHiroTiles:
	ld hl, ChrisSpriteGFX
	ld de, vTiles0 tile $10
	ld bc, 4 tiles
	ld a, BANK(ChrisSpriteGFX)
	call FarCopyBytes
	ld hl, ChrisSpriteGFX tile 12
	ld de, vTiles0 tile $14
	ld bc, 4 tiles
	ld a, BANK(ChrisSpriteGFX)
	call FarCopyBytes
	ret

CopyMeiTiles:
	ld hl, MeiSpriteGFX
	ld de, vTiles0 tile $10
	ld bc, 4 tiles
	ld a, BANK(MeiSpriteGFX)
	call FarCopyBytes
	ld hl, MeiSpriteGFX tile 12
	ld de, vTiles0 tile $14
	ld bc, 4 tiles
	ld a, BANK(MeiSpriteGFX)
	call FarCopyBytes
	ret

SECTION "Player Sprite State", ROMX

SetPlayerSprite:
	call GetPlayerSprite
	ld a, [wMap1ObjectHour1]
	bit 2, a
	jr nz, .done
	ld a, [wPlayerGender]
	bit 0, a
	jr z, .done
	call GetMeiSprite
.done
	ret

GetMeiSprite:
	ld a, [wPlayerState]
	ld hl, MeiStateSprites
.loop
	ld a, [hli]
	cp c
	jr z, .found
	inc hl
	cp -1
	jr nz, .loop
	xor a
	ld [wPlayerState], a
	ld a, SPRITE_CHRIS
	jr .store
.found
	ld a, [hl]
.store
	ld [wUsedSprites], a
	ld [wPlayerSprite], a
	ld [wPlayerObjectSprite], a
	ret

MeiStateSprites:
	db PLAYER_NORMAL,    SPRITE_MEI
	db PLAYER_BIKE,      SPRITE_MEI_BIKE
	db PLAYER_SURF,      SPRITE_SURF
	db PLAYER_SURF_PIKA, SPRITE_SURFING_PIKACHU
	db -1 ; end

SECTION "Player Naming Graphics", ROMX

NamingScreenPlayer:
	call NamingScreenJumptable.LoadSprite
	ld a, [wMap1ObjectHour1]
	bit 2, a
	jr nz, .done
	ld a, [wPlayerGender]
	bit 0, a
	jr z, .done
	call LoadMeiNamingSprite
.done
	ret

LoadMeiNamingSprite:
	farcall PlaceMeiNamingSprite
	ret

SECTION "Fishing Frames", ROMX

GetFishingFrame0:
	ld de, MeiFishingGFX
	ld a, [wPlayerGender]
	cp FEMALE
	ret z
	ld de, HiroFishingGFX
	ret

GetFishingFrame1:
	ld de, MeiFishingGFX tile 2
	ld a, [wPlayerGender]
	cp FEMALE
	ret z
	ld de, HiroFishingGFX tile 2
	ret

GetFishingFrame2:
	ld de, MeiFishingGFX tile 4
	ld a, [wPlayerGender]
	cp FEMALE
	ret z
	ld de, HiroFishingGFX tile 4
	ret
