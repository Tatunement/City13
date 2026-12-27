#define ACTIVE_SETUPFIELDS 1
#define ACTIVE_HASFIELDS 2

/obj/machinery/power/shieldwallgen/hl13/combine
	name = "Combine Forcefield Generator"
	icon = 'hl13/icons/obj/combine.dmi'
	icon_state = "forcefield_off"
	req_access = list("civil_protection")
	light_color = COLOR_BLUE

/obj/machinery/power/shieldwallgen/hl13/combine/setup_field(direction)
	if(!direction)
		return

	var/turf/T = loc
	var/obj/machinery/power/shieldwallgen/G
	var/steps = 0
	var/opposite_direction = turn(direction, 180)

	for(var/i in 1 to shield_range) //checks out to 8 tiles away for another generator
		T = get_step(T, direction)
		G = locate(/obj/machinery/power/shieldwallgen) in T
		if(G)
			if(!G.active)
				return
			G.cleanup_field(opposite_direction)
			break
		else
			steps++

	if(!G || !steps) //no shield gen or no tiles between us and the gen
		return

	for(var/i in 1 to steps) //creates each field tile
		T = get_step(T, opposite_direction)
		dir = get_dir(T, G)
		new/obj/machinery/shieldwall/hl13/combine(T, src, G)
	return TRUE

/obj/machinery/power/shieldwallgen/hl13/combine/interact(mob/user)
	if(isliving(user))
		var/mob/living/carbon/card_carrier = user
		var/obj/item/card/id/id = card_carrier.get_idcard()
		if(!check_access_list(id.GetAccess()))
			visible_message(span_danger("You do not have access to the [src.name]."))
			return
	. = ..()

/obj/machinery/power/shieldwallgen/hl13/combine/process()
	if(active)
		icon_state = "forcefield"
		light_range = 2
		if(active == ACTIVE_SETUPFIELDS)
			var/fields = 0
			for(var/d in GLOB.cardinals)
				if(setup_field(d))
					fields++
			if(fields)
				active = ACTIVE_HASFIELDS
		if(!active_power_usage || surplus() >= active_power_usage)
			add_load(active_power_usage)
		else
			visible_message(span_danger("The [src.name] shuts down due to lack of power!"), \
				"If this message is ever seen, something is wrong.",
				span_hear("You hear heavy droning fade out."))
			icon_state = "forcefield_off"
			active = FALSE
			log_game("[src] deactivated due to lack of power at [AREACOORD(src)]")
			for(var/d in GLOB.cardinals)
				cleanup_field(d)
	else
		icon_state = "forcefield_off"
		light_range = 0
		for(var/d in GLOB.cardinals)
			cleanup_field(d)

/obj/machinery/shieldwall/hl13/combine
	name = "Combine Forcefield"
	icon = 'hl13/icons/obj/combine.dmi'
	icon_state = "field"
	light_range = 2
	light_color = COLOR_BLUE
	var/datum/looping_sound/hl13/field/forcefield_sound

/obj/machinery/shieldwall/hl13/combine/CanAllowThrough(atom/movable/mover, border_dir)
	. = ..()
	if(isliving(mover))
		var/mob/living/carbon/liver = mover
		var/obj/item/card/id/id = liver.get_idcard()
		if(check_access_list(id.GetAccess()) || liver.handcuffed)
			return TRUE
		else
			return FALSE
	else
		return TRUE

/obj/machinery/shieldwall/hl13/combine/Initialize(mapload, obj/machinery/power/shieldwallgen/first_gen, obj/machinery/power/shieldwallgen/second_gen)
	. = ..()
	forcefield_sound = new(src, FALSE)
	gen_primary = first_gen
	gen_secondary = second_gen
	if(gen_primary && gen_secondary)
		needs_power = TRUE
		setDir(get_dir(gen_primary, gen_secondary))
		req_access = gen_primary.req_access
	RegisterSignal(src, COMSIG_ATOM_SINGULARITY_TRY_MOVE, PROC_REF(block_singularity))
	forcefield_sound.start()

#undef ACTIVE_SETUPFIELDS
#undef ACTIVE_HASFIELDS
