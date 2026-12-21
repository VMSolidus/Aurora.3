/**
 * Pointmed-style armor component tailored for mechs and heavy vehicles.
 * Applies flat damage reductions before percentage reductions, scaled by
 * directional armor multipliers when attached to a heavy vehicle.
 */
/datum/component/armor/mech
	full_block_message = "Your armor plating absorbs the blow!"
	partial_block_message = "Your armor plating deflects part of the blow!"

	/// Flat damage subtracted per damage key before percentage reduction.
	var/list/flat_armor_values
	/// Percentage damage reduction (0-100) per damage key applied after flat reduction.
	var/list/percent_armor_values

/datum/component/armor/mech/Initialize(list/armor, armor_type, hidden, list/flat_armor, list/percent_armor)
	. = ..()
	if(flat_armor)
		flat_armor_values = flat_armor.Copy()
	else
		flat_armor_values = list()

	if(percent_armor)
		percent_armor_values = percent_armor.Copy()
	else if(armor_values)
		percent_armor_values = armor_values.Copy()
	else
		percent_armor_values = list()

/datum/component/armor/mech/proc/get_flat_value(key)
	if(!key || isnull(flat_armor_values[key]))
		return 0
	return max(0, flat_armor_values[key])

/datum/component/armor/mech/proc/get_percent_value(key)
	if(!key || isnull(percent_armor_values[key]))
		return 0
	return clamp(percent_armor_values[key], 0, 100)

/datum/component/armor/mech/proc/get_directional_multiplier(mob/living/victim)
	if(istype(victim, /mob/living/heavy_vehicle))
		var/mob/living/heavy_vehicle/mech = victim
		return mech.current_armor_dir_mult
	return 1

/datum/component/armor/mech/apply_damage_modifications(damage, damage_type, damage_flags, mob/living/victim, armor_pen, silent = FALSE, check_armor)
	if(damage <= 0)
		return args.Copy()

	var/key = check_armor
	if(!key)
		key = get_armor_key(damage_type, damage_flags)
	if(!key)
		return args.Copy()

	var/dir_mult = get_directional_multiplier(victim)

	// Step 1: Flat reduction (stops chip damage).
	var/effective_flat = max(0, (get_flat_value(key) * dir_mult) - round(armor_pen * 0.2))
	var/after_flat = max(0, damage - effective_flat)
	if(after_flat <= 0)
		damage = 0
		damage_flags &= ~(DAMAGE_FLAG_SHARP | DAMAGE_FLAG_EDGE | DAMAGE_FLAG_LASER | DAMAGE_FLAG_BULLET)
		if(!silent && victim)
			to_chat(victim, SPAN_NOTICE(full_block_message))
		return args.Copy()

	// Step 2: Percentage reduction.
	var/base_percent = get_percent_value(key)
	var/max_cap = (base_percent >= 100) ? 100 : 95
	var/effective_percent = clamp((base_percent * dir_mult) - armor_pen, 0, max_cap)
	var/blocked_ratio = effective_percent / 100

	if(damage_type == DAMAGE_RADIATION)
		damage = max(0, after_flat - 100 * blocked_ratio)
		silent = TRUE
	else
		damage = after_flat * (1 - blocked_ratio)

	if(blocked_ratio >= 0.5)
		damage_flags &= ~(DAMAGE_FLAG_SHARP | DAMAGE_FLAG_EDGE)
		if(damage_flags & DAMAGE_FLAG_LASER)
			damage *= FLUIDLOSS_CONC_BURN / FLUIDLOSS_WIDE_BURN

	if(!silent && victim)
		if(blocked_ratio > 0.7)
			to_chat(victim, SPAN_NOTICE(full_block_message))
		else if(blocked_ratio > 0.2)
			to_chat(victim, SPAN_NOTICE(partial_block_message))

	return args.Copy()

/datum/component/armor/mech/get_blocked(damage_type, damage_flags, armor_pen = 0, damage = 5, check_armor)
	var/key = check_armor
	if(!key)
		key = get_armor_key(damage_type, damage_flags)
	if(!key || damage <= 0)
		return 0

	var/dir_mult = 1
	if(isatom(parent))
		var/atom/parent_atom = parent
		if(istype(parent_atom, /mob/living/heavy_vehicle))
			var/mob/living/heavy_vehicle/mech = parent_atom
			dir_mult = mech.current_armor_dir_mult
		else if(istype(parent_atom.loc, /mob/living/heavy_vehicle))
			var/mob/living/heavy_vehicle/mech = parent_atom.loc
			dir_mult = mech.current_armor_dir_mult
		else if(parent_atom.loc && istype(parent_atom.loc.loc, /mob/living/heavy_vehicle))
			var/mob/living/heavy_vehicle/mech = parent_atom.loc.loc
			dir_mult = mech.current_armor_dir_mult

	var/effective_flat = max(0, (get_flat_value(key) * dir_mult) - round(armor_pen * 0.2))
	var/after_flat = max(0, damage - effective_flat)
	if(after_flat <= 0)
		return 1

	var/base_percent = get_percent_value(key)
	var/max_cap = (base_percent >= 100) ? 100 : 95
	var/effective_percent = clamp((base_percent * dir_mult) - armor_pen, 0, max_cap)
	var/final_damage = after_flat * (1 - (effective_percent / 100))

	return clamp(1 - (final_damage / damage), 0, 1)
