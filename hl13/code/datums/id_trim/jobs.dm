/datum/id_trim/job/citizen
	assignment = "Citizen"
	trim_state = "assigned"
	department_color = COLOR_NAVY
	sechud_icon_state = SECHUD_HL13_CITIZEN
	minimal_access = list(
		ACCESS_RATION_STANDARD,
		ACCESS_CITIZEN,
		)
	extra_access = list(
		ACCESS_RATION_STANDARD,
		ACCESS_CITIZEN,
		)
	template_access = list(
		ACCESS_RATION_STANDARD,
		ACCESS_CITIZEN,
		)
	job = /datum/job/citizen

/datum/id_trim/job/civil_protection
	assignment = "Civil Protection officer"
	trim_state = "assigned"
	department_color = COLOR_CP_BLUE
	sechud_icon_state = SECHUD_HL13_CIVIL_PROTECTION
	minimal_access = list(
		ACCESS_RATION_PRIORITY,
		ACCESS_CITIZEN,
		ACCESS_CIVIL_PROTECTION,
		)
	extra_access = list(
		ACCESS_RATION_PRIORITY,
		ACCESS_CITIZEN,
		ACCESS_CIVIL_PROTECTION,
		)
	template_access = list(
		ACCESS_RATION_PRIORITY,
		ACCESS_CITIZEN,
		ACCESS_CIVIL_PROTECTION,
		)
	job = /datum/job/civil_protection

/datum/id_trim/job/civil_rank_leader
	assignment = "Civil Rank Leader"
	trim_state = "assigned"
	department_color = COLOR_ADMINISTRATION_RED
	sechud_icon_state = SECHUD_HL13_CIVIL_PROTECTION_COMMANDER
	minimal_access = list(
		ACCESS_RATION_SERVICE,
		ACCESS_CITIZEN,
		ACCESS_CIVIL_PROTECTION,
		ACCESS_CIVIL_LEADER,
		)
	extra_access = list(
		ACCESS_RATION_SERVICE,
		ACCESS_CITIZEN,
		ACCESS_CIVIL_PROTECTION,
		ACCESS_CIVIL_LEADER,
		)
	template_access = list(
		ACCESS_RATION_SERVICE,
		ACCESS_CITIZEN,
		ACCESS_CIVIL_PROTECTION,
		ACCESS_CIVIL_LEADER,
		)
	job = /datum/job/civil_rank_leader

/obj/item/card/old_hl13
	name = "card"
	desc = "Seems to be some kind of prototype ID card. It seems to have some pencil\
	markings on the back of the card that seems to just be the ramblings of someone named Revel."
	icon_state = "old_citizen_id"

/datum/id_trim/job/city_administrator
	assignment = "City Administrator"
	trim_state = "assigned"
	department_color = COLOR_ADMINISTRATION_RED
	sechud_icon_state = SECHUD_HL13_CITY_ADMINISTRATOR
	minimal_access = list(ACCESS_COMMAND,ACCESS_CIV_ENGINEER,ACCESS_CITIZEN,ACCESS_CIVIL_LEADER,ACCESS_CIVIL_PROTECTION)
	extra_access = list(
		ACCESS_COMMAND,
		)
	template_access = list(
		ACCESS_RATION_SERVICE,
		ACCESS_COMMAND,
		ACCESS_CIV_ENGINEER,
		ACCESS_CITIZEN,
		ACCESS_CIVIL_PROTECTION,
		ACCESS_CIVIL_LEADER,
		)
	job = /datum/job/city_administrator

/datum/id_trim/job/cmb_worker
	assignment = "Combine Worker"
	trim_state = "assigned"
	department_color = COLOR_BEIGE
	sechud_icon_state = SECHUD_HL13_CITIZEN
	minimal_access = list(ACCESS_RATION_PRIORITY,ACCESS_CIV_ENGINEER,ACCESS_CITIZEN)
	extra_access = list(
		ACCESS_RATION_PRIORITY,
		)
	template_access = list(
		ACCESS_RATION_PRIORITY,
		ACCESS_CITIZEN,
		ACCESS_CIV_ENGINEER,
		)
	job = /datum/job/cmb_worker

/datum/id_trim/job/cmb_cheif_engineer
	assignment = "Combine Cheif Enginner"
	trim_state = "assigned"
	department_color = COLOR_BEIGE
	sechud_icon_state = SECHUD_HL13_CITIZEN
	minimal_access = list(ACCESS_RATION_PRIORITY,ACCESS_CIV_ENGINEER,ACCESS_CITIZEN)
	extra_access = list(
		ACCESS_RATION_SERVICE,
		ACCESS_CITIZEN,
		ACCESS_CIV_ENGINEER,
		)
	template_access = list(
		ACCESS_RATION_SERVICE,
		ACCESS_CITIZEN,
		ACCESS_CIV_ENGINEER,
		)
	job = /datum/job/cmb_cheif_engineer
