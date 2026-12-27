roms := pokegold.gbc pokegold_debug.gbc

rom_obj := home.o main.o ram.o

pokegold_obj := $(rom_obj:.o=_gold.o)
pokegold_debug_obj := $(rom_obj:.o=_gold_debug.o)

### Build tools

ifeq (,$(shell command -v sha1sum 2>/dev/null))
SHA1 := shasum
else
SHA1 := sha1sum
endif

RGBDS ?=
RGBASM  ?= $(RGBDS)rgbasm
RGBFIX  ?= $(RGBDS)rgbfix
RGBGFX  ?= $(RGBDS)rgbgfx
RGBLINK ?= $(RGBDS)rgblink

RGBASMFLAGS  ?= -Weverything -Wtruncation=1
RGBLINKFLAGS ?= -Weverything -Wtruncation=1
RGBFIXFLAGS  ?= -Weverything
RGBGFXFLAGS  ?= -Weverything


### Build targets

.SUFFIXES:
.SECONDEXPANSION:
.PRECIOUS:
.SECONDARY:
.PHONY: all gold gold_debug clean tidy compare tools edited

all: $(roms)
gold:         pokegold.gbc
gold_debug:   pokegold_debug.gbc

clean: tidy
	find gfx \
	     \( -iname "*.[12]bpp" \
	        -o -iname "*.lz" \
	        -o -iname "*.gbcpal" \
	        -o -iname "*.dimensions" \
	        -o -iname "*.sgb.tilemap" \) \
	     -delete

tidy:
	$(RM) $(roms) $(roms:.gbc=.map) $(roms:.gbc=.sym) \
	      $(pokegold_obj) $(pokegold_debug_obj) rgbdscheck.o
	$(MAKE) clean -C tools/

compare: $(roms)
	@$(SHA1) -c roms.sha1

tools:
	$(MAKE) -C tools/

RGBASMFLAGS += -Q8 -P includes.asm
ifeq ($(DEBUG),1)
RGBASMFLAGS += -E
endif

$(pokegold_obj):         RGBASMFLAGS += -D _GOLD
$(pokegold_debug_obj):   RGBASMFLAGS += -D _GOLD -D _DEBUG

rgbdscheck.o: rgbdscheck.asm
	$(RGBASM) -o $@ $<

ifeq (,$(filter clean tidy tools,$(MAKECMDGOALS)))
$(info $(shell $(MAKE) -C tools))
preinclude_deps := includes.asm $(shell tools/scan_includes includes.asm)
define DEP
$1: $2 $$(shell tools/scan_includes $2) $(preinclude_deps) Makefile | rgbdscheck.o
	$$(RGBASM) $$(RGBASMFLAGS) -o $$@ $$<
endef
$(foreach obj,$(pokegold_obj),$(eval $(call DEP,$(obj),$(obj:_gold.o=.asm))))
$(foreach obj,$(pokegold_debug_obj),$(eval $(call DEP,$(obj),$(obj:_gold_debug.o=.asm))))
endif

RGBFIXFLAGS += -Cjsv -k 01 -l 0x33 -m MBC3+TIMER+RAM+BATTERY -r 3 -p 0
pokegold.gbc:         RGBFIXFLAGS += -t POKEMON_GLD -i AAUE
pokegold_debug.gbc:   RGBFIXFLAGS += -t POKEMON_GLD -i AAUE

%.gbc: $$(%_obj) layout.link
	$(RGBLINK) $(RGBLINKFLAGS) -l layout.link -n $*.sym -m $*.map -o $@ $(filter %.o,$^)
	$(RGBFIX) $(RGBFIXFLAGS) $@
	tools/stadium $@

edited: pokegold.gbc

new_species_fronts := \
	gfx/pokemon/abomasnow/front_gold.png \
	gfx/pokemon/froslass/front_gold.png \
	gfx/pokemon/gallade/front_gold.png \
	gfx/pokemon/gardevoir/front_gold.png \
	gfx/pokemon/glaceon/front_gold.png \
	gfx/pokemon/glalie/front_gold.png \
	gfx/pokemon/kirlia/front_gold.png \
	gfx/pokemon/leafeon/front_gold.png \
	gfx/pokemon/linoone/front_gold.png \
	gfx/pokemon/luvdisc/front_gold.png \
	gfx/pokemon/mamoswine/front_gold.png \
	gfx/pokemon/ralts/front_gold.png \
	gfx/pokemon/relicanth/front_gold.png \
	gfx/pokemon/rotom/front_gold.png \
	gfx/pokemon/snorunt/front_gold.png \
	gfx/pokemon/snover/front_gold.png \
	gfx/pokemon/weavile/front_gold.png \
	gfx/pokemon/zigzagoon/front_gold.png

### LZ compression rules

# Delete this line if you don't care about matching and just want optimal compression.
include gfx/lz.mk

%.lz: %
	tools/lzcompress $(LZFLAGS) -- $< $@


### Pokemon and trainer sprite rules

define PIC
$1/back.2bpp: RGBGFXFLAGS += --columns
$1/back.2bpp: $1/back.png $1/normal.gbcpal
	$$(RGBGFX) $$(RGBGFXFLAGS) --colors gbc:$$(word 2,$$^) -o $$@ $$<
$1/front.2bpp: RGBGFXFLAGS += --columns
$1/front.2bpp: $1/front.png $1/normal.gbcpal
	$$(RGBGFX) $$(RGBGFXFLAGS) --colors gbc:$$(word 2,$$^) -o $$@ $$<
$1/normal.gbcpal: $1/front.gbcpal $1/back.gbcpal
	tools/gbcpal $$(tools/gbcpal) $$@ $$^
endef
$(foreach pic, $(wildcard gfx/pokemon/*/front.png),\
	$(eval $(call PIC,$(pic:/front.png=))))

define PIC_GOLD
$1/back.2bpp: RGBGFXFLAGS += --columns
$1/back.2bpp: $1/back.png $1/normal.gbcpal
	$$(RGBGFX) $$(RGBGFXFLAGS) --colors gbc:$$(word 2,$$^) -o $$@ $$<
$1/front_gold.2bpp: RGBGFXFLAGS += --columns
$1/front_gold.2bpp: $1/front_gold.png $1/normal.gbcpal
	$$(RGBGFX) $$(RGBGFXFLAGS) --colors gbc:$$(word 2,$$^) -o $$@ $$<
$1/normal.gbcpal: $1/front_gold.gbcpal $1/back.gbcpal
	tools/gbcpal $$(tools/gbcpal) $$@ $$^
endef
$(foreach pic, $(filter-out $(new_species_fronts),$(wildcard gfx/pokemon/*/front_gold.png)),\
	$(eval $(call PIC_GOLD,$(pic:/front_gold.png=))))

gfx/trainers/%.2bpp: RGBGFXFLAGS += --columns
gfx/trainers/%.2bpp: gfx/trainers/%.png gfx/trainers/%.gbcpal
	$(RGBGFX) $(RGBGFXFLAGS) --colors gbc:$(word 2,$^) -o $@ $<

gfx/pokemon/%/back_gold.2bpp: gfx/pokemon/%/back.2bpp ; cp -f $^ $@

# Egg does not have a back sprite, so it only uses egg.gbcpal
gfx/pokemon/egg/egg.2bpp: gfx/pokemon/egg/egg.png gfx/pokemon/egg/egg.gbcpal
gfx/pokemon/egg/egg.2bpp: RGBGFXFLAGS += --columns --colors gbc:$(word 2,$^)

# Unown letters share one normal.gbcpal
unown_pngs := $(wildcard gfx/pokemon/unown_*/front.png) $(wildcard gfx/pokemon/unown_*/back.png)
$(foreach png, $(unown_pngs),\
	$(eval $(png:.png=.2bpp): $(png) gfx/pokemon/unown/normal.gbcpal))
gfx/pokemon/unown_%/back.2bpp: RGBGFXFLAGS += --colors gbc:$(word 2,$^)
gfx/pokemon/unown_%/front.2bpp: RGBGFXFLAGS += --colors gbc:$(word 2,$^)
gfx/pokemon/unown/normal.gbcpal: $(subst .png,.gbcpal,$(unown_pngs))
	tools/gbcpal $(tools/gbcpal) $@ $^


### Misc file-specific graphics rules

gfx/pokemon/squirtle/normal.gbcpal: tools/gbcpal += --reverse
gfx/pokemon/wartortle/normal.gbcpal: tools/gbcpal += --reverse
gfx/pokemon/caterpie/normal.gbcpal: tools/gbcpal += --reverse
gfx/pokemon/farfetch_d/normal.gbcpal: tools/gbcpal += --reverse
gfx/pokemon/hitmonlee/normal.gbcpal: tools/gbcpal += --reverse
gfx/pokemon/scyther/normal.gbcpal: tools/gbcpal += --reverse
gfx/pokemon/bellossom/normal.gbcpal: tools/gbcpal += --reverse
gfx/pokemon/porygon2/normal.gbcpal: tools/gbcpal += --reverse

gfx/trainers/swimmer_m.gbcpal: tools/gbcpal += --reverse

gfx/intro/fire.2bpp: tools/gfx += --remove-whitespace
gfx/intro/fire1.2bpp: gfx/intro/charizard1.2bpp gfx/intro/charizard2_top.2bpp gfx/intro/space.2bpp ; cat $^ > $@
gfx/intro/fire2.2bpp: gfx/intro/charizard2_bottom.2bpp gfx/intro/charizard3.2bpp ; cat $^ > $@
gfx/intro/fire3.2bpp: gfx/intro/fire.2bpp gfx/intro/unused_blastoise_venusaur.2bpp ; cat $^ > $@

gfx/new_game/shrink1.2bpp: RGBGFXFLAGS += --columns
gfx/new_game/shrink2.2bpp: RGBGFXFLAGS += --columns

gfx/mail/dragonite.1bpp: tools/gfx += --remove-whitespace
gfx/mail/large_note.1bpp: tools/gfx += --remove-whitespace
gfx/mail/surf_mail_border.1bpp: tools/gfx += --remove-whitespace
gfx/mail/flower_mail_border.1bpp: tools/gfx += --remove-whitespace
gfx/mail/litebluemail_border.1bpp: tools/gfx += --remove-whitespace

gfx/pokedex/pokedex.2bpp: tools/gfx += --trim-whitespace
gfx/pokedex/pokedex_sgb.2bpp: tools/gfx += --trim-whitespace
gfx/pokedex/question_mark.2bpp: RGBGFXFLAGS += --columns
gfx/pokedex/slowpoke.2bpp: tools/gfx += --trim-whitespace

gfx/pokegear/pokegear.2bpp: RGBGFXFLAGS += --trim-end 2
gfx/pokegear/pokegear_sprites.2bpp: tools/gfx += --trim-whitespace

gfx/mystery_gift/mystery_gift.2bpp: tools/gfx += --trim-whitespace
gfx/mystery_gift/question_mark.1bpp: tools/gfx += --remove-whitespace

gfx/title/logo_bottom_gold.2bpp: tools/gfx += --trim-whitespace
gfx/title/hooh_gold.2bpp: tools/gfx += --interleave --png=$<

gfx/trade/ball.2bpp: tools/gfx += --remove-whitespace
gfx/trade/game_boy.2bpp: tools/gfx += --remove-duplicates --preserve=0x23,0x27
gfx/trade/game_boy_cable.2bpp: gfx/trade/game_boy.2bpp gfx/trade/link_cable.2bpp ; cat $^ > $@

gfx/slots/slots_1.2bpp: tools/gfx += --trim-whitespace
gfx/slots/slots_2.2bpp: tools/gfx += --interleave --png=$<
gfx/slots/slots_3.2bpp: tools/gfx += --interleave --png=$< --remove-duplicates --keep-whitespace --remove-xflip

gfx/card_flip/card_flip_1.2bpp: tools/gfx += --trim-whitespace
gfx/card_flip/card_flip_2.2bpp: tools/gfx += --remove-whitespace

gfx/battle_anims/angels.2bpp: tools/gfx += --trim-whitespace
gfx/battle_anims/beam.2bpp: tools/gfx += --remove-xflip --remove-yflip --remove-whitespace
gfx/battle_anims/bubble.2bpp: tools/gfx += --trim-whitespace
gfx/battle_anims/charge.2bpp: tools/gfx += --trim-whitespace
gfx/battle_anims/egg.2bpp: tools/gfx += --remove-whitespace
gfx/battle_anims/explosion.2bpp: tools/gfx += --remove-whitespace
gfx/battle_anims/hit.2bpp: tools/gfx += --remove-whitespace
gfx/battle_anims/horn.2bpp: tools/gfx += --remove-whitespace
gfx/battle_anims/lightning.2bpp: tools/gfx += --remove-whitespace
gfx/battle_anims/misc.2bpp: tools/gfx += --remove-duplicates --remove-xflip
gfx/battle_anims/noise.2bpp: tools/gfx += --remove-whitespace
gfx/battle_anims/objects.2bpp: tools/gfx += --remove-whitespace --remove-xflip
gfx/battle_anims/pokeball.2bpp: tools/gfx += --remove-xflip --keep-whitespace
gfx/battle_anims/reflect.2bpp: tools/gfx += --remove-whitespace
gfx/battle_anims/rocks.2bpp: tools/gfx += --remove-whitespace
gfx/battle_anims/skyattack.2bpp: tools/gfx += --remove-whitespace
gfx/battle_anims/status.2bpp: tools/gfx += --remove-whitespace

gfx/player/chris.2bpp: RGBGFXFLAGS += --columns
gfx/player/chris_back.2bpp: RGBGFXFLAGS += --columns

gfx/trainer_card/leaders.2bpp: tools/gfx += --trim-whitespace

gfx/overworld/chris_fish.2bpp: tools/gfx += --trim-whitespace

gfx/sprites/big_onix.2bpp: tools/gfx += --remove-whitespace --remove-xflip

gfx/battle/dude.2bpp: RGBGFXFLAGS += --columns

gfx/font/unused_bold_font.1bpp: tools/gfx += --trim-whitespace

gfx/sgb/gold_border.2bpp: tools/gfx += --trim-whitespace
gfx/sgb/gold_border.sgb.tilemap: gfx/sgb/gold_border.bin ; tr < $< -d '\000' > $@


### Catch-all graphics rules

%.2bpp: %.png
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) -o $@ $<
	$(if $(tools/gfx),\
		tools/gfx $(tools/gfx) -o $@ $@ || $$($(RM) $@ && false))

%.1bpp: %.png
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) --depth 1 -o $@ $<
	$(if $(tools/gfx),\
		tools/gfx $(tools/gfx) --depth 1 -o $@ $@ || $$($(RM) $@ && false))

%.gbcpal: %.png
	$(RGBGFX) -p $@ $<
	tools/gbcpal $(tools/gbcpal) $@ $@ || $$($(RM) $@ && false)

%.dimensions: %.png
	tools/png_dimensions $< $@


### File extensions that are never generated and should be manually created

%.asm: ;
%.inc: ;
%.png: ;
%.pal: ;
%.bin: ;
%.blk: ;
%.rle: ;

edited_pics := \
	gfx/pokemon/abomasnow/back.2bpp \
	gfx/pokemon/abomasnow/front_gold.2bpp \
	gfx/pokemon/froslass/back.2bpp \
	gfx/pokemon/froslass/front_gold.2bpp \
	gfx/pokemon/gallade/back.2bpp \
	gfx/pokemon/gallade/front_gold.2bpp \
	gfx/pokemon/gardevoir/back.2bpp \
	gfx/pokemon/gardevoir/front_gold.2bpp \
	gfx/pokemon/glaceon/back.2bpp \
	gfx/pokemon/glaceon/front_gold.2bpp \
	gfx/pokemon/glalie/back.2bpp \
	gfx/pokemon/glalie/front_gold.2bpp \
	gfx/pokemon/kirlia/back.2bpp \
	gfx/pokemon/kirlia/front_gold.2bpp \
	gfx/pokemon/leafeon/back.2bpp \
	gfx/pokemon/leafeon/front_gold.2bpp \
	gfx/pokemon/linoone/back.2bpp \
	gfx/pokemon/linoone/front_gold.2bpp \
	gfx/pokemon/luvdisc/back.2bpp \
	gfx/pokemon/luvdisc/front_gold.2bpp \
	gfx/pokemon/mamoswine/back.2bpp \
	gfx/pokemon/mamoswine/front_gold.2bpp \
	gfx/pokemon/ralts/back.2bpp \
	gfx/pokemon/ralts/front_gold.2bpp \
	gfx/pokemon/relicanth/back.2bpp \
	gfx/pokemon/relicanth/front_gold.2bpp \
	gfx/pokemon/rotom/back.2bpp \
	gfx/pokemon/rotom/front_gold.2bpp \
	gfx/pokemon/snorunt/back.2bpp \
	gfx/pokemon/snorunt/front_gold.2bpp \
	gfx/pokemon/snover/back.2bpp \
	gfx/pokemon/snover/front_gold.2bpp \
	gfx/pokemon/weavile/back.2bpp \
	gfx/pokemon/weavile/front_gold.2bpp \
	gfx/pokemon/zigzagoon/back.2bpp \
	gfx/pokemon/zigzagoon/front_gold.2bpp \
	gfx/trainers/beauty.2bpp \
	gfx/trainers/blaine.2bpp \
	gfx/trainers/giovanni.2bpp \
	gfx/trainers/brock.2bpp \
	gfx/trainers/bug_catcher.2bpp \
	gfx/trainers/hiro.2bpp \
	gfx/trainers/champion.2bpp \
	gfx/trainers/cooltrainer_f.2bpp \
	gfx/trainers/cooltrainer_m.2bpp \
	gfx/trainers/cue_ball.2bpp \
	gfx/trainers/fisher.2bpp \
	gfx/trainers/grunt_f.2bpp \
	gfx/trainers/koga.2bpp \
	gfx/trainers/lass.2bpp \
	gfx/trainers/channeler.2bpp \
	gfx/trainers/misty.2bpp \
	gfx/trainers/leaf.2bpp \
	gfx/trainers/flannery.2bpp \
	gfx/trainers/pryce.2bpp \
	gfx/trainers/mateo.2bpp \
	gfx/trainers/rival1.2bpp \
	gfx/trainers/mei.2bpp \
	gfx/trainers/sabrina.2bpp \
	gfx/trainers/sage.2bpp \
	gfx/trainers/schoolboy.2bpp \
	gfx/trainers/otaku.2bpp \
	gfx/trainers/swimmer_f.2bpp \
	gfx/trainers/swimmer_m.2bpp \
	gfx/trainers/couple.2bpp \
	gfx/trainers/whitney.2bpp \
	gfx/trainers/lorelei.2bpp \
	gfx/trainers/youngster.2bpp

edited_pals := \
	gfx/pokemon/abomasnow/front_gold.gbcpal \
	gfx/pokemon/froslass/front_gold.gbcpal \
	gfx/pokemon/gallade/front_gold.gbcpal \
	gfx/pokemon/gardevoir/front_gold.gbcpal \
	gfx/pokemon/glaceon/front_gold.gbcpal \
	gfx/pokemon/glalie/front_gold.gbcpal \
	gfx/pokemon/kirlia/front_gold.gbcpal \
	gfx/pokemon/leafeon/front_gold.gbcpal \
	gfx/pokemon/linoone/front_gold.gbcpal \
	gfx/pokemon/luvdisc/front_gold.gbcpal \
	gfx/pokemon/mamoswine/front_gold.gbcpal \
	gfx/pokemon/ralts/front_gold.gbcpal \
	gfx/pokemon/relicanth/front_gold.gbcpal \
	gfx/pokemon/rotom/front_gold.gbcpal \
	gfx/pokemon/snorunt/front_gold.gbcpal \
	gfx/pokemon/snover/front_gold.gbcpal \
	gfx/pokemon/weavile/front_gold.gbcpal \
	gfx/pokemon/zigzagoon/front_gold.gbcpal \
	gfx/trainers/beauty.gbcpal \
	gfx/trainers/blaine.gbcpal \
	gfx/trainers/giovanni.gbcpal \
	gfx/trainers/brock.gbcpal \
	gfx/trainers/bug_catcher.gbcpal \
	gfx/trainers/hiro.gbcpal \
	gfx/trainers/champion.gbcpal \
	gfx/trainers/cooltrainer_f.gbcpal \
	gfx/trainers/cooltrainer_m.gbcpal \
	gfx/trainers/cue_ball.gbcpal \
	gfx/trainers/fisher.gbcpal \
	gfx/trainers/grunt_f.gbcpal \
	gfx/trainers/koga.gbcpal \
	gfx/trainers/lass.gbcpal \
	gfx/trainers/channeler.gbcpal \
	gfx/trainers/misty.gbcpal \
	gfx/trainers/leaf.gbcpal \
	gfx/trainers/flannery.gbcpal \
	gfx/trainers/pryce.gbcpal \
	gfx/trainers/mateo.gbcpal \
	gfx/trainers/rival1.gbcpal \
	gfx/trainers/mei.gbcpal \
	gfx/trainers/sabrina.gbcpal \
	gfx/trainers/sage.gbcpal \
	gfx/trainers/schoolboy.gbcpal \
	gfx/trainers/otaku.gbcpal \
	gfx/trainers/swimmer_f.gbcpal \
	gfx/trainers/swimmer_m.gbcpal \
	gfx/trainers/couple.gbcpal \
	gfx/trainers/whitney.gbcpal \
	gfx/trainers/lorelei.gbcpal \
	gfx/trainers/youngster.gbcpal

$(edited_pics): %.2bpp: %.png
	$(RGBGFX) --colors embedded --columns -o $@ $<
$(edited_pals): %.gbcpal: %.png
	$(RGBGFX) --colors embedded -p $@ $<

gfx/player/%.2bpp: RGBGFXFLAGS += --columns
gfx/overworld/rod.2bpp: RGBGFXFLAGS += -x 1
gfx/sprites/paper.2bpp gfx/sprites/poke_ball.2bpp: RGBGFXFLAGS += -x 20

gfx/tilesets/%.2bpp: gfx/tilesets/%.png gfx/tilesets/%_bank1.png
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) -o $@.part1 $<
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) -o $@.part2 $(word 2,$^)
	cat $@.part1 $@.part2 > $@
	$(RM) $@.part1 $@.part2

gfx/trainer_card/%_card.2bpp: gfx/trainer_card/%_card.png gfx/trainer_card/%_card_frame.png
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) -o $@.part1 $<
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) -o $@.part2 $(word 2,$^)
	cat $@.part1 $@.part2 > $@
	$(RM) $@.part1 $@.part2

gfx/title/logo_bottom_gold.2bpp: gfx/title/logo_bottom_gold.png gfx/title/logo_bottom_extra.png
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) -o $@.part1 $<
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) -o $@.part2 $(word 2,$^)
	cat $@.part1 $@.part2 > $@
	$(RM) $@.part1 $@.part2


gfx/%.2bpp.lz: gfx/%.2bpp gfx/%.2bpp.original
	tools/lzcompress -u $(word 2,$^) $@.check
	@if cmp -s $< $@.check; then cp $(word 2,$^) $@; else tools/lzcompress $< $@; fi
	@$(RM) $@.check

gfx/title/unused_logo_bottom_gold.2bpp: RGBGFXFLAGS += -x 8
gfx/title/unused_logo_bottom_gold.2bpp.lz: LZFLAGS = -mr
