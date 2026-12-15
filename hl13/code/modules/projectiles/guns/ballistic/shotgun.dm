/obj/item/gun/ballistic/shotgun/hl13/spas12
	name = "SPAS-12"
	desc = ""
	icon = 'hl13/icons/obj/weapons/guns/ballistic.dmi'
	icon_state = "spas12"
	worn_icon = 'hl13/icons/obj/clothing/back.dmi'
	worn_icon_state = "spas12"
	lefthand_file = 'hl13/icons/mob/inhands/weapons/64x_guns_left.dmi'
	righthand_file = 'hl13/icons/mob/inhands/weapons/64x_guns_right.dmi'
	inhand_icon_state = "spas12"
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	fire_sound = 'hl13/sound/weapons/gun/SPAS12/shotgun_fire7.ogg'
	fire_sound_volume = 90
	rack_sound = 'hl13/sound/weapons/gun/SPAS12/shotgun_cock.ogg'
	load_sound = 'hl13/sound/weapons/gun/SPAS12/shotgun_reload1.ogg'
	w_class = WEIGHT_CLASS_BULKY
	force = 10
	flags_1 = CONDUCT_1
	slot_flags = ITEM_SLOT_BACK
	mag_type = /obj/item/ammo_box/magazine/internal/shot/hl13
	semi_auto = FALSE
	internal_magazine = TRUE
	casing_ejector = FALSE
	bolt_wording = "pump"
	cartridge_wording = "shell"
	tac_reloads = FALSE
	weapon_weight = WEAPON_HEAVY

	pb_knockback = 2

/obj/item/gun/ballistic/rifle/boltaction/hl13/slamfire
	name = "Improvised pipe shotgun"
	desc = "A crude improvised slamfire shotgun made from a pipe and some scrap metal"
	icon_state = "pipe_shotgun"
	inhand_icon_state = "slam"
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	icon = 'hl13/icons/obj/weapons/guns/ballistic.dmi'
	lefthand_file = 'hl13/icons/mob/inhands/weapons/64x_guns_left.dmi'
	righthand_file = 'hl13/icons/mob/inhands/weapons/64x_guns_right.dmi'
	mag_type = /obj/item/ammo_box/magazine/internal/shot/hl13/slamfire
	bolt_wording = "pump"
	cartridge_wording = "shell"
	initial_caliber = CALIBER_SHOTGUN
	can_modify_ammo = TRUE
	rack_sound = 'hl13/sound/weapons/gun/SPAS12/shotgun_cock.ogg'
	load_sound = 'hl13/sound/weapons/gun/SPAS12/shotgun_reload1.ogg'
	fire_sound = 'hl13/sound/weapons/gun/SPAS12/shotgun_fire7.ogg'

/obj/item/gun/ballistic/rifle/boltaction/hl13/slamfire/no_mag
	spawnwithmagazine = FALSE
