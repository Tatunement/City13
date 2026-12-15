#define STATE_NEED_WRENCH 0
#define STATE_WRENCHED 1
#define STATE_METAL 2
#define STATE_WELDED 3
#define STATE_WIRED 4
#define STATE_FINISHED 5

/obj/structure/lathe_assembly
	name = "Lathe Assembly"
	icon = 'hl13/icons/obj/machines/lathe.dmi'
	icon_state = "improvised-lathe-assembly"
	anchored = FALSE
	density = TRUE
	max_integrity = 200
	var/state = STATE_NEED_WRENCH

/obj/structure/lathe_assembly/attackby(obj/item/W, mob/living/user, params)
	if((W.tool_behaviour == TOOL_WRENCH) && (state == STATE_NEED_WRENCH) && !user.combat_mode)
		if(W.use_tool(src, user, 0, volume=50))
			state = STATE_WRENCHED
			icon_state = "improvised-lathe-assembly-wrench"
			anchored = TRUE
	else if((istype(W,/obj/item/stack/sheet/iron/hl13/metal)) && (state == STATE_WRENCHED))
		if(W.use_tool(src, user, 40, amount=5))
			state = STATE_METAL
			icon_state = "improvised-lathe-assembly-metal"
	else if((W.tool_behaviour == TOOL_WELDER) && (state == STATE_METAL))
		if(W.use_tool(src, user, 20, volume=50))
			state = STATE_WELDED
			icon_state = "improvised-lathe-assembly-welded"
	else if(istype(W, /obj/item/stack/cable_coil) && state == STATE_WELDED)
		if(W.use_tool(src, user, 40, amount=10))
			state = STATE_WIRED
			icon_state = "improvised-lathe-assembly-wired"
	else if((W.tool_behaviour == TOOL_SCREWDRIVER) && state == STATE_WIRED)
		if(W.use_tool(src, user, 0, volume=50))
			state = STATE_FINISHED
			new /obj/machinery/hl13/lathe(loc)
			qdel(src)
	else
		return ..()

#undef STATE_NEED_WRENCH
#undef STATE_WRENCHED
#undef STATE_METAL
#undef STATE_WELDED
#undef STATE_WIRED
#undef STATE_FINISHED
