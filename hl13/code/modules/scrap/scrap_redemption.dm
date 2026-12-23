/obj/machinery/hl13/scrap_redemption_machine
	name = "Combine Scrap Redemption Terminal"
	desc = "A place to turn in metal in return for ration credits"
	icon = 'hl13/icons/obj/combine.dmi'
	icon_state = "combineinterface3"
	density = TRUE
	var/accepting_material = /obj/item/stack/sheet/iron/hl13/metal
	var/ration_credits = 0.0
	var/ration_coefficient = 0.05

/obj/machinery/hl13/scrap_redemption_machine/attackby(var/obj/item/W, mob/user, params)
	if(istype(W, accepting_material))
		var/obj/item/stack/sheet/iron/hl13/metal/accepting_mat = W
		ration_credits += (accepting_mat.amount*ration_coefficient)
		qdel(W)
		playsound(src,'hl13/sound/computer/combine_terminal_idle1.ogg',50,TRUE)

/obj/machinery/hl13/scrap_redemption_machine/proc/give_ration_credit()
	var/mob/living/carbon/user = usr
	if(isliving(user))
		var/datum/record/crew/target_record = find_record(user.name)
		if(!target_record)
			to_chat(user,span_warning("No record detected, ensure your ID card is on and your face is visable"))
			playsound(src,'hl13/sound/computer/combine_button2.ogg',50,TRUE)
			return
		target_record.ration_unit += ration_credits
		ration_credits = 0

/obj/machinery/hl13/scrap_redemption_machine/ui_interact(mob/user, datum/tgui/ui)
	. = ..()
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ScrapRedemption")
		ui.open()

/obj/machinery/hl13/scrap_redemption_machine/ui_data(mob/user)
	var/list/data = list()
	data["credits"] = ration_credits
	return data

/obj/machinery/hl13/scrap_redemption_machine/ui_act(action, list/params)
	. = ..()
	if(.)
		return TRUE
	switch(action)
		if("giveration")
			give_ration_credit()
			return TRUE
