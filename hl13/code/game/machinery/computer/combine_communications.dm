/obj/machinery/computer/hl13/combine_terminal/communications
	name = "Rescue train terminal"
	desc = "Calls the rescue train from Nova Prospekt"
	icon = 'hl13/icons/obj/combine.dmi'
	icon_state = "combineinterface1"

/obj/machinery/computer/hl13/combine_terminal/communications/ui_interact(mob/user, datum/tgui/ui)
	. = ..()
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "CombineCommunications")
		ui.open()

/obj/machinery/computer/hl13/combine_terminal/communications/ui_act(action, list/params)
	. = ..()
	if(.)
		return
	switch(action)
		if("callShuttle")
			SSshuttle.requestEvac(usr, "City has been determined ungovernable")
			return
