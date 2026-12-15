/obj/item/melee/hl13/scrap
	icon = 'hl13/icons/obj/weapons/melee/scrap.dmi'

/obj/item/melee/hl13/scrap/pipe
	name = "Metal Pipe"
	icon_state = "pipe"
	inhand_icon_state = "pipe"
	lefthand_file = 'hl13/icons/mob/inhands/weapons/scrap_lefthand.dmi'
	righthand_file = 'hl13/icons/mob/inhands/weapons/scrap_righthand.dmi'
	force = 16
	wound_bonus = 15
	w_class = WEIGHT_CLASS_BULKY

/obj/item/melee/hl13/scrap/axe
	name = "Pipe Hatchet"
	icon_state = "pipe_hatchet"
	inhand_icon_state = "pipe_hatchet"
	lefthand_file = 'hl13/icons/mob/inhands/weapons/scrap_lefthand.dmi'
	righthand_file = 'hl13/icons/mob/inhands/weapons/scrap_righthand.dmi'
	force = 15
	wound_bonus = 15
	sharpness = SHARP_EDGED
	attack_verb_continuous = list("attacks", "chops", "cleaves", "tears", "lacerates", "cuts")
	attack_verb_simple = list("attack", "chop", "cleave", "tear", "lacerate", "cut")
	w_class = WEIGHT_CLASS_BULKY
	hitsound = 'sound/weapons/bladeslice.ogg'

/obj/item/melee/hl13/scrap/shiv
	name = "Long shiv"
	icon_state = "pipe_sword"
	inhand_icon_state = "pipe_sword"
	lefthand_file = 'hl13/icons/mob/inhands/weapons/scrap_lefthand.dmi'
	righthand_file = 'hl13/icons/mob/inhands/weapons/scrap_righthand.dmi'
	force = 13
	wound_bonus = 10
	block_chance = 25
	sharpness = SHARP_EDGED
	w_class = WEIGHT_CLASS_NORMAL
	attack_verb_continuous = list("slashes", "cuts")
	attack_verb_simple = list("slash", "cut")
	hitsound = 'sound/weapons/rapierhit.ogg'
