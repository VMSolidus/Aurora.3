/**
 * Installable heat sinks for exosuit thermal dissipation.
 */
/obj/item/mech_heat_sink
	name = "exosuit heat sink"
	desc = "A passive radiator assembly that dissipates excess thermal buildup from exosuit reactors and energy weapons."
	icon = 'icons/obj/module.dmi'
	icon_state = "std_mod"
	w_class = WEIGHT_CLASS_NORMAL
	mass = 15
	/// Heat units dissipated per mech life tick.
	var/cooling_power = 2
	/// Number of crit slots occupied on the Paper Doll location's 12-slot table.
	var/crit_slots_used = 1
	/// Paper Doll location ID where this heat sink is installed.
	var/stored_location = MECH_LOC_TORSO
	var/betty_destroyed_sound = 'sound/mecha/critdestr.ogg'

/obj/item/mech_heat_sink/double
	name = "double heat sink"
	desc = "An advanced cryo-coolant heat sink offering double the thermal dissipation at the cost of extra internal bulk."
	icon_state = "mcontroller"
	cooling_power = 4
	crit_slots_used = 2
	origin_tech = list(TECH_ENGINEERING = 4, TECH_MATERIAL = 4, TECH_POWER = 3)
