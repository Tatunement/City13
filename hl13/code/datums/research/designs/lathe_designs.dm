/datum/design/hl13
	var/lathe_cost //Used for improvised lathe metal cost
/datum/design/hl13/luty
	name = "Luty-9mm"
	id = "luty"
	materials = list(/datum/material/hl13/metal = 120000)
	lathe_cost = 120000
	construction_time = 100
	build_path = /obj/item/gun/ballistic/automatic/hl13/mp7/luty/no_mag

/datum/design/hl13/zipgun
	name = "Zip Gun"
	id = "zipgun"
	construction_time = 100
	lathe_cost = 20000
	materials = list(/datum/material/hl13/metal = 20000)
	build_path = /obj/item/gun/ballistic/automatic/hl13/usp/zip/no_mag

/datum/design/hl13/pipe_shotgun
	name = "Improvised pipe shotgun"
	id = "pipe-shotgun"
	construction_time = 100
	lathe_cost = 40000
	materials = list(/datum/material/hl13/metal = 40000)
	build_path = /obj/item/gun/ballistic/rifle/boltaction/hl13/slamfire/no_mag

/datum/design/hl13/iar2
	name = "Improvised Pulse Rifle"
	id = "iar2"
	construction_time = 100
	lathe_cost = 170000
	materials = list(/datum/material/hl13/metal = 170000)
	build_path = /obj/item/gun/ballistic/automatic/hl13/ar2/iar2/no_mag

/datum/design/hl13/pipe
	name = "Pipe"
	id = "pipe"
	construction_time = 75
	lathe_cost = 10000
	materials = list(/datum/material/hl13/metal = 10000)
	build_path = /obj/item/melee/hl13/scrap/pipe

/datum/design/hl13/pipe_hatchet
	name = "Pipe Hatchet"
	id = "pipe-hatchet"
	construction_time = 75
	lathe_cost = 15000
	materials = list(/datum/material/hl13/metal = 15000)
	build_path = /obj/item/melee/hl13/scrap/axe

/datum/design/hl13/pipe_shiv
	name = "Long shiv"
	id = "pipe-sword"
	construction_time = 75
	lathe_cost = 9000
	materials = list(/datum/material/hl13/metal = 9000)
	build_path = /obj/item/melee/hl13/scrap/shiv
