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
