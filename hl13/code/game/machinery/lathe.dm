/obj/machinery/hl13/lathe
	name = "lathe"
	icon = 'hl13/icons/obj/machines/lathe.dmi'
	icon_state = "improvised-lathe"
	density = TRUE
	active_power_usage = 0
	var/selected_item = 1
	var/list/recipes = list(
		/datum/design/hl13/luty,
		/datum/design/hl13/zipgun,
		/datum/design/hl13/pipe_shotgun,
		/datum/design/hl13/iar2,
		/datum/design/hl13/pipe,
		/datum/design/hl13/pipe_hatchet,
		/datum/design/hl13/pipe_shiv)
	var/datum/looping_sound/hl13/lathe/latheloop
	var/busy = FALSE

/obj/machinery/hl13/lathe/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/material_container, list(/datum/material/hl13/metal), MINERAL_MATERIAL_AMOUNT * MAX_STACK_SIZE * 2,MATCONTAINER_EXAMINE,allowed_items=/obj/item/stack)
	latheloop = new(src, FALSE)

/obj/machinery/hl13/lathe/ui_interact(mob/user, datum/tgui/ui)
  ui = SStgui.try_update_ui(user, src, ui)
  if(!ui)
    ui = new(user, src, "Lathe")
    ui.open()

/obj/machinery/hl13/lathe/ui_act(action, params)
	. = ..()
	if(.)
		return FALSE
	if(action == "start_lathe")
		if(busy)
			to_chat(usr,span_alert("Lathe is busy."))
			return FALSE
		var/datum/component/material_container/materials_storage = GetComponent(/datum/component/material_container)
		var/datum/design/constructing_item = SSresearch.techweb_design_by_id(recipes[selected_item].id)
		var/can_build = TRUE
		for(var/M in materials_storage.materials)
			var/stored_amount = materials_storage.materials[M]
			if(stored_amount < constructing_item.materials[M])
				to_chat(usr,span_alert("Insufficient materials."))
				can_build = FALSE
		if(can_build)
			busy = TRUE
			addtimer(CALLBACK(src,PROC_REF(make_item), recipes[selected_item].id),constructing_item.construction_time)
			icon_state = "improvised-lathe_work"
			playsound(src, 'hl13/sound/button/button1.wav', 50, TRUE)
			latheloop.start()
		return TRUE
	if(action == "next")
		if(recipes.len != selected_item)
			selected_item += 1
			playsound(src, 'hl13/sound/button/button15.wav', 50, TRUE)
			return TRUE
		else
			selected_item = 1
			playsound(src, 'hl13/sound/button/button15.wav', 50, TRUE)
			return TRUE
	return FALSE

/obj/machinery/hl13/lathe/proc/make_item(id)
	var/datum/design/constructing_item = SSresearch.techweb_design_by_id(id)
	var/datum/component/material_container/materials_storage = GetComponent(/datum/component/material_container)
	materials_storage.use_materials(constructing_item.materials)
	new constructing_item.build_path(src.loc)
	icon_state = "improvised-lathe"
	latheloop.stop()
	busy = FALSE

/obj/machinery/hl13/lathe/ui_data(mob/user)
	var/datum/component/material_container/materials_storage = GetComponent(/datum/component/material_container)
	var/list/data = list()
	var/selected_name = recipes[selected_item].name
	data["selected_item_name"] = selected_name
	data["cost"] = recipes[selected_item].lathe_cost
	data["materials"] = materials_storage.ui_data()
	data["materialtotal"] = materials_storage.total_amount
	data["materialsmax"] = materials_storage.max_amount
	return data
