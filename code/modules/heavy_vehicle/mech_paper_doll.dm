/**
 * Represents one locational zone in a mech's BattleTech-style Paper Doll.
 * Tracks external armor, internal structure, damage transfer, and a 12-slot crit table.
 */
/datum/mech_location
	/// Identifier key (e.g., MECH_LOC_TORSO).
	var/location_id
	/// Human-readable location name.
	var/name = "location"
	/// Location ID to transfer overflow/destroyed-limb damage to.
	var/transfer_to = MECH_LOC_TORSO
	/// Current external armor points. Components and pilot at this location are immune while > 0.
	var/armor = 60
	var/max_armor = 60
	/// Current internal structure points. When <= 0, the location is blown off.
	var/structure = 40
	var/max_structure = 40
	/// Whether this location has been blown off / destroyed.
	var/destroyed = FALSE
	/// 12-slot critical hit table. Entries are MECH_CRIT_FREE, MECH_CRIT_PILOT, an atom/item ref, or null (removed).
	var/list/crit_slots

/datum/mech_location/New(loc_id, loc_name, new_max_armor = 60, new_max_structure = 40, new_transfer_to = MECH_LOC_TORSO)
	..()
	location_id = loc_id
	name = loc_name
	max_armor = new_max_armor
	armor = new_max_armor
	max_structure = new_max_structure
	structure = new_max_structure
	transfer_to = new_transfer_to
	reset_crit_slots()

/**
 * Resets all 12 crit slots to free space.
 */
/datum/mech_location/proc/reset_crit_slots()
	crit_slots = list()
	for(var/i in 1 to MECH_CRIT_SLOTS)
		crit_slots += MECH_CRIT_FREE

/**
 * Places an entry into `slots_needed` free slots in the crit table.
 * Returns TRUE if placed, FALSE if not enough free slots remain.
 */
/datum/mech_location/proc/assign_crit_entry(entry, slots_needed = 1)
	if(!entry || slots_needed <= 0)
		return FALSE
	var/list/free_indices = list()
	for(var/i in 1 to MECH_CRIT_SLOTS)
		if(crit_slots[i] == MECH_CRIT_FREE)
			free_indices += i
	if(length(free_indices) < slots_needed)
		return FALSE
	for(var/slot_num in 1 to slots_needed)
		var/idx = free_indices[slot_num]
		crit_slots[idx] = entry
	return TRUE

/**
 * Removes all occurrences of an entry from the crit table (marking them null).
 */
/datum/mech_location/proc/remove_crit_entry(entry)
	for(var/i in 1 to MECH_CRIT_SLOTS)
		if(crit_slots[i] == entry)
			crit_slots[i] = null

/**
 * Rolls a critical hit against the 12-slot table.
 * Returns the hit entry (MECH_CRIT_FREE, MECH_CRIT_PILOT, or an object) or null if all slots are empty.
 */
/datum/mech_location/proc/roll_crit_slot()
	var/list/valid_indices = list()
	for(var/i in 1 to MECH_CRIT_SLOTS)
		if(!isnull(crit_slots[i]))
			valid_indices += i
	if(!length(valid_indices))
		return null
	var/chosen_idx = pick(valid_indices)
	var/hit = crit_slots[chosen_idx]
	if(hit == MECH_CRIT_FREE)
		crit_slots[chosen_idx] = null
	else if(hit != MECH_CRIT_PILOT)
		remove_crit_entry(hit)
	return hit

/mob/living/heavy_vehicle/ui_state(mob/user)
	if(user in pilots)
		return GLOB.conscious_state
	return GLOB.physical_state

/mob/living/heavy_vehicle/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "MechPaperDoll", "[name] — Diagnostics")
		ui.open()

/mob/living/heavy_vehicle/ui_data(mob/user)
	var/list/data = list()
	data["mech_name"] = name
	data["power_on"] = (power == MECH_POWER_ON)
	var/datum/component/deflection/deflection_comp = GetComponent(/datum/component/deflection)
	data["deflection_chance"] = deflection_comp ? deflection_comp.deflection_chance : 0
	data["tonnage"] = get_tonnage()
	data["engine_rating"] = get_engine_rating()
	data["heat"] = round(heat, 0.1)
	data["max_heat"] = max_heat
	data["heat_dissipation"] = get_heat_dissipation()
	data["heat_sink_count"] = length(heat_sinks)

	var/list/locs_data = list()
	for(var/loc_id in paper_doll)
		var/datum/mech_location/loc_datum = paper_doll[loc_id]
		var/list/slots_data = list()
		for(var/i in 1 to MECH_CRIT_SLOTS)
			var/entry = loc_datum.crit_slots[i]
			var/slot_label = "Empty"
			var/slot_kind = "destroyed"
			if(entry == MECH_CRIT_FREE)
				slot_label = "Free Space"
				slot_kind = "free"
			else if(entry == MECH_CRIT_PILOT)
				slot_label = "Pilot"
				slot_kind = "pilot"
			else if(istype(entry, /obj/item/mecha_equipment))
				var/obj/item/mecha_equipment/eq = entry
				slot_label = eq.name
				slot_kind = "weapon"
			else if(istype(entry, /obj/item/mech_ammo_bin))
				var/obj/item/mech_ammo_bin/bin = entry
				slot_label = bin.name
				slot_kind = "ammo"
			else if(istype(entry, /obj/item/mech_heat_sink))
				var/obj/item/mech_heat_sink/hs = entry
				slot_label = hs.name
				slot_kind = "component"
			else if(istype(entry, /obj/item/cell/mecha))
				var/obj/item/cell/mecha/reactor = entry
				slot_label = reactor.name
				slot_kind = "reactor"
			else if(isatom(entry))
				var/atom/part_atom = entry
				slot_label = part_atom.name
				slot_kind = "component"

			slots_data += list(list(
				"slot" = i,
				"label" = slot_label,
				"kind" = slot_kind
			))

		locs_data[loc_id] = list(
			"id" = loc_datum.location_id,
			"name" = loc_datum.name,
			"armor" = round(loc_datum.armor, 0.1),
			"max_armor" = loc_datum.max_armor,
			"structure" = round(loc_datum.structure, 0.1),
			"max_structure" = loc_datum.max_structure,
			"destroyed" = loc_datum.destroyed,
			"crit_slots" = slots_data
		)
	data["locations"] = locs_data

	var/list/weapons_data = list()
	for(var/hp in hardpoints)
		var/obj/item/mecha_equipment/eq = hardpoints[hp]
		weapons_data += list(list(
			"hardpoint" = hp,
			"name" = eq ? eq.name : "Empty",
			"active" = eq ? eq.active : FALSE
		))
	data["weapons"] = weapons_data

	var/list/ammo_data = list()
	for(var/obj/item/mech_ammo_bin/bin in shot_lockers)
		var/datum/mech_location/bin_loc = paper_doll?[bin.stored_location]
		ammo_data += list(list(
			"name" = bin.name,
			"ammo_type" = bin.ammo_type,
			"location" = bin_loc ? bin_loc.name : "torso",
			"rounds" = bin.rounds,
			"max_rounds" = bin.max_rounds,
			"case_protected" = bin.case_protected,
			"cooked_off" = bin.cooked_off
		))
	data["ammo_bins"] = ammo_data

	if(body?.cell)
		var/obj/item/cell/core = body.cell
		var/fuel_label = ""
		var/fuel_value = ""
		var/warning = ""
		if(istype(core, /obj/item/cell/mecha/ic))
			var/obj/item/cell/mecha/ic/ic_eng = core
			fuel_label = "Welder Fuel"
			fuel_value = "[ic_eng.reagents ? round(REAGENT_VOLUME(ic_eng.reagents, /singleton/reagent/fuel), 1) : 0] / [ic_eng.fuel_capacity]u"
			warning = "Stalls in Vacuum"
		else if(istype(core, /obj/item/cell/mecha/nuclear_reactor))
			var/obj/item/cell/mecha/nuclear_reactor/nuc = core
			fuel_label = "Uranium Rods"
			fuel_value = "[round(nuc.fuel_units, 0.1)] / [nuc.max_fuel_units]"
			var/datum/mech_location/torso = paper_doll?[MECH_LOC_TORSO]
			if(torso && torso.structure < torso.max_structure)
				warning = "RADIATION LEAK DETECTED"
		else if(istype(core, /obj/item/cell/mecha/fusion_reactor))
			var/obj/item/cell/mecha/fusion_reactor/fus = core
			fuel_label = "D-T Fuel Rods"
			var/d_str = fus.deuterium_rod ? "[round(fus.deuterium_rod.percent_depleted * 100, 1)]%" : "Missing"
			var/t_str = fus.tritium_rod ? "[round(fus.tritium_rod.percent_depleted * 100, 1)]%" : "Missing"
			fuel_value = "D: [d_str] | T: [t_str]"
			warning = "5% Containment Breach Risk on Destruction"

		data["reactor"] = list(
			"name" = core.name,
			"charge" = core.charge,
			"max_charge" = core.maxcharge,
			"fuel_label" = fuel_label,
			"fuel_value" = fuel_value,
			"warning" = warning
		)
	else
		data["reactor"] = null

	return data

/mob/living/heavy_vehicle/verb/view_paper_doll()
	set name = "Mech Diagnostics (Paper Doll)"
	set category = "Exosuit"
	set src in view(1)
	ui_interact(usr)
