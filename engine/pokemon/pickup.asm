CheckPickup:
	ld a, [wPartyCount]
	ld hl, wPartySpecies
	dec a
	jr z, .first
	dec a
	inc hl
	jr z, .second
	dec a
	inc hl
	jr z, .third
	dec a
	inc hl
	jr z, .fourth
	dec a
	inc hl
	jr z, .fifth
	inc hl
	jr .sixth

.sixth:
	call .CheckSpecies
	call z, .TryPickup

.fifth:
	call .CheckSpecies
	call z, .TryPickup

.fourth:
	call .CheckSpecies
	call z, .TryPickup

.third:
	call .CheckSpecies
	call z, .TryPickup

.second:
	call .CheckSpecies
	call z, .TryPickup

.first:
	call .CheckSpecies
	call z, .TryPickup
	ret

.CheckSpecies:
	ld a, [hld]
	assert LINOONE == ZIGZAGOON + 1
	sub ZIGZAGOON
	ret z
	dec a
	ret

.TryPickup:
	push hl
	ld a, l
	ld hl, wPartyMon1Item
	ld bc, PARTYMON_STRUCT_LENGTH
	sub LOW(wPartySpecies - 1)
	jr z, .checkItem
	dec a
	jr z, .slot2
	dec a
	jr z, .slot3
	dec a
	jr z, .slot4
	dec a
	jr z, .slot5
	dec a
	jr z, .slot6

.slot6:
	add hl, bc

.slot5:
	add hl, bc

.slot4:
	add hl, bc

.slot3:
	add hl, bc

.slot2:
	add hl, bc

.checkItem:
	ld a, [hl]
	and a
	ld d, h
	ld e, l
	pop hl
	ret nz
	jr .roll

.roll:
	call Random
	call .CheckRoll
	and a
	ret nz
	jr .giveItem

.CheckRoll:
	ld b, PickupItems.End - PickupItems - 1

.loop:
	dec a
	ret z
	dec b
	jr nz, .loop
	ret

.giveItem:
	push hl
	ld hl, PickupItems
	ld c, b
	ld b, 0
	add hl, bc
	ld a, [hl]
	ld [de], a
	pop hl
	ret

PickupItems:
	db ORAN_BERRY
	db ORAN_BERRY
	db POTION
	db POTION
	db POTION
	db GREAT_BALL
	db GREAT_BALL
	db FULL_RESTORE
	db FULL_RESTORE
	db FULL_HEAL
	db FULL_HEAL
	db NUGGET
	db NUGGET
	db REVIVE
	db REVIVE
	db RARE_CANDY
	db RARE_CANDY
	db DAWN_STONE
	db DAWN_STONE
	db CALCIUM
	db CARBOS
	db IRON
	db PROTEIN
	db HP_UP
	db PP_UP
	db HEART_SCALE
.End:
