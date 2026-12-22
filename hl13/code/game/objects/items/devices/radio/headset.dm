/obj/item/radio/headset/heads/rank_lead
	name = "Rank leader integrated headset"
	keyslot = /obj/item/encryptionkey/heads/rankleader

/obj/item/radio/headset/heads/rank_lead/talk_into(atom/movable/talking_movable, message, channel, list/spans, datum/language/language, list/message_mods)
	.=..()
	playsound(loc, 'hl13/sound/npc/metropolice/off2.ogg', 40, TRUE)
/obj/item/radio/headset/civil_protection
	name = "Civil Protection integrated headset"
	keyslot = /obj/item/encryptionkey/civil_protection

/obj/item/radio/headset/civil_protection/talk_into(atom/movable/talking_movable, message, channel, list/spans, datum/language/language, list/message_mods)
	.=..()
	playsound(loc, 'hl13/sound/npc/metropolice/off2.ogg', 40, TRUE)

/obj/item/radio/headset/head/cmb_cheif_engineer
	name = "Cheif Engineer headset"
	keyslot = /obj/item/encryptionkey/civil_protection

/obj/item/radio/headset/head/cmb_cheif_engineer/talk_into(atom/movable/talking_movable, message, channel, list/spans, datum/language/language, list/message_mods)
	.=..()
	playsound(loc, 'hl13/sound/npc/metropolice/off2.ogg', 40, TRUE)

/obj/item/radio/headset/cmb_engineer
	name = "Worker headset"
	keyslot = /obj/item/encryptionkey/engineer_core

/obj/item/radio/headset/cmb_engineer/talk_into(atom/movable/talking_movable, message, channel, list/spans, datum/language/language, list/message_mods)
	.=..()
	playsound(loc, 'hl13/sound/npc/metropolice/off2.ogg', 40, TRUE)
