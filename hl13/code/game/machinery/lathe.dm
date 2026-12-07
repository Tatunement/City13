/obj/machinery/hl13/lathe
	name = "lathe"
	icon = 'hl13/icons/obj/machines/lathe.dmi'
	icon_state = "improvised-lathe"
	density = TRUE
	active_power_usage = 0
	var/list/constructable_items = list(
		/obj/item/gun/ballistic/automatic/hl13/mp7/luty/no_mag,
		/obj/item/gun/ballistic/automatic/hl13/usp/zip/no_mag,)
	var/selected_item = 1
	var/list/recipes = list(/datum/design/hl13/luty,/datum/design/hl13/zipgun)
	var/datum/looping_sound/hl13/lathe/latheloop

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
		var/datum/component/material_container/materials_storage = GetComponent(/datum/component/material_container)
		var/datum/design/constructing_item = SSresearch.techweb_design_by_id(recipes[selected_item].id)
		var/can_build = TRUE
		for(var/M in materials_storage.materials)
			var/stored_amount = materials_storage.materials[M]
			if(stored_amount < constructing_item.materials[M])
				can_build = FALSE
		if(can_build)
			addtimer(CALLBACK(src,PROC_REF(make_item), recipes[selected_item].id),constructing_item.construction_time)
			icon_state = "improvised-lathe_work"
			latheloop.start()
		return TRUE
	if(action == "next")
		if(recipes.len != selected_item)
			selected_item += 1
			return TRUE
		else
			selected_item = 1
			return TRUE
	return FALSE

/obj/machinery/hl13/lathe/proc/make_item(id)
	var/datum/design/constructing_item = SSresearch.techweb_design_by_id(id)
	var/datum/component/material_container/materials_storage = GetComponent(/datum/component/material_container)
	materials_storage.use_materials(constructing_item.materials)
	new constructing_item.build_path(src.loc)
	icon_state = "improvised-lathe"
	latheloop.stop()

/obj/machinery/hl13/lathe/ui_data(mob/user)
	var/datum/component/material_container/materials_storage = GetComponent(/datum/component/material_container)
	var/list/data = list()
	var/list/amount_label = list()
	for(var/M in constructable_items[selected_item].materials)
		amount_label.Add("[M]: [constructable_items[selected_item].materials[M]]")
	data["selected_item_name"] = constructable_items[selected_item].name
	data["cost"] = amount_label
	return data
