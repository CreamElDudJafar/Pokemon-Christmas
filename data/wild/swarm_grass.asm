; Pokémon swarms in grass

SwarmGrassWildMons:

	def_grass_wildmons ROUTE_35
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 12, NIDORAN_M
	db 12, NIDORAN_F
	db 12, STANTLER
	db 14, STANTLER
	db 14, PIDGEY
	db 10, DITTO
	db 10, DITTO
	; day
	db 12, NIDORAN_M
	db 12, NIDORAN_F
	db 12, FROSLASS
	db 14, STANTLER
	db 14, PIDGEY
	db 10, DITTO
	db 10, DITTO
	; nite
	db 12, NIDORAN_M
	db 12, NIDORAN_F
	db 12, STANTLER
	db 14, STANTLER
	db 14, HOOTHOOT
	db 10, DITTO
	db 10, DITTO
	end_grass_wildmons

	def_grass_wildmons ROUTE_38
	db 10 percent, 10 percent, 10 percent ; encounter rates: morn/day/nite
	; morn
	db 16, SNUBBULL
	db 16, RATICATE
	db 16, MAGNEMITE
	db 16, FARFETCH_D
	db 13, MILTANK
	db 13, TAUROS
	db 13, TAUROS
	; day
	db 16, SNUBBULL
	db 16, RATICATE
	db 16, MAGNEMITE
	db 16, FARFETCH_D
	db 13, MILTANK
	db 13, TAUROS
	db 13, TAUROS
	; nite
	db 16, SNUBBULL
	db 16, RATICATE
	db 16, MAGNEMITE
	db 16, RATTATA
	db 13, MILTANK
	db 13, TAUROS
	db 13, TAUROS
	end_grass_wildmons

	def_grass_wildmons DARK_CAVE_VIOLET_ENTRANCE
	db 4 percent, 4 percent, 4 percent ; encounter rates: morn/day/nite
	; morn
	db 3, GEODUDE
	db 3, SNEASEL
	db 2, ZUBAT
	db 2, GEODUDE
	db 2, SNEASEL
	db 4, SNEASEL
	db 4, SNEASEL
	; day
	db 3, GEODUDE
	db 3, SNEASEL
	db 2, ZUBAT
	db 2, GEODUDE
	db 2, SNEASEL
	db 4, SNEASEL
	db 4, SNEASEL
	; nite
	db 3, GEODUDE
	db 3, SNEASEL
	db 2, ZUBAT
	db 2, GEODUDE
	db 2, SNEASEL
	db 4, SNEASEL
	db 4, SNEASEL
	end_grass_wildmons

	def_grass_wildmons MOUNT_MORTAR_1F_OUTSIDE
	db 6 percent, 6 percent, 6 percent ; encounter rates: morn/day/nite
	; morn
	db 13, MARILL
	db 15, ZUBAT
	db 14, MACHOP
	db 15, MARILL
	db 14, GEODUDE
	db 16, RATTATA
	db 16, RATTATA
	; day
	db 13, MARILL
	db 15, ZUBAT
	db 14, MACHOP
	db 15, MARILL
	db 14, GEODUDE
	db 16, RATTATA
	db 16, RATTATA
	; nite
	db 13, MARILL
	db 15, ZUBAT
	db 14, MACHOP
	db 15, MARILL
	db 14, GEODUDE
	db 16, RATTATA
	db 16, RATTATA
	end_grass_wildmons

	db -1 ; end
