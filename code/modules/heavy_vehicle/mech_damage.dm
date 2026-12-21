/// Returns TRUE if an incoming attack should target the pilot after protection and evasive maneuvers.
/mob/living/heavy_vehicle/proc/should_target_pilot(atom/attack_source = null)
	if(!is_pilot_exposed(attack_source))
		return FALSE

	// Environmental effects cannot be avoided by twisting the torso.
	if(attack_source && !incapacitated() && !lockdown && !maintenance_protocols)
		var/cancelled = FALSE
		// First check any signal registers on the mech in case components wish to interrupt the pilot injury.
		// Such as a hypothetical "Hardened cockpit" module, or some cockpit energy shielding.
		SEND_SIGNAL(src, COMSIG_MECH_AVOID_PILOT_HIT, &cancelled)

		// Relay to the mech's pilots to check for piloting skill or other factors like cybernetic wired reflexes.
		// Yes this does intentionally mean the rare few dual-cockpit mechs have two piloting skill rolls. You have two people who can reactively torso twist after all.
		if (length(pilots))
			for(var/mob/living/pilot in pilots)
				SEND_SIGNAL(pilot, COMSIG_MECH_AVOID_PILOT_HIT_RELAYED, src, &cancelled)
		if(cancelled)
			return FALSE

	return TRUE

/// Returns TRUE if cockpit coverage, hatch position, and shields expose the pilot to this attack.
/mob/living/heavy_vehicle/proc/is_pilot_exposed(atom/attack_source = null)
	if(!body || !LAZYLEN(pilots)) //If there is no pilot, or the mech somehow doesn't have a body don't try hit the pilot.
		return FALSE

	var/incoming_attack_direction = attack_source ? get_dir(src, attack_source) : null

	if (istype(hardpoints[HARDPOINT_BACK], /obj/item/mecha_equipment/shield)) //If the mech has a shield.
		var/obj/item/mecha_equipment/shield/shield = hardpoints[HARDPOINT_BACK]
		if (shield.active && shield.aura && shield.aura.active) //If the shield is active.
			if (incoming_attack_direction && (dir & incoming_attack_direction)) //If the attack comes from the front and the shield is active, the pilot is protected.
				return FALSE

	if(!prob(body.pilot_coverage)) //If the cockpit doesn't cover the pilot completely, attacks have a chance to hit the pilot instead of the mech.
		return TRUE

	if(!hatch_closed) //Open hatches only expose the pilot to attacks from the front and a little bit from the sides.
		if(incoming_attack_direction)
			if (dir & incoming_attack_direction)
				if(prob(body.cockpit_hatch_size)) //80% chance to hit the pilot from the front if the hatch is open. If this is 100% turrets will shoot mechs with open hatches forever.
					return TRUE
			if ((turn(dir, 90) & incoming_attack_direction) || (turn(dir, -90) & incoming_attack_direction))
				if(prob(body.cockpit_hatch_size / 4)) //20% chance to hit the pilot from the sides if the hatch is open.
					return TRUE

	return FALSE

/mob/living/heavy_vehicle/apply_effect(var/effect = 0,var/effecttype = STUN, var/blocked = 0)
	if(!effect || (blocked >= 100))
		return 0

	if(should_target_pilot())
		if(effect > 0 && effecttype == DAMAGE_RADIATION)
			var/mob/living/pilot = pick(pilots)
			return pilot.apply_effect(effect, effecttype, blocked)
	if(!(effecttype in list(DAMAGE_PAIN, STUTTER, EYE_BLUR, DROWSY, STUN, WEAKEN)))
		. = ..()

/mob/living/heavy_vehicle/hitby(atom/movable/hitting_atom, skipcatch, hitpush, blocked, datum/thrownthing/throwingdatum)
	if(should_target_pilot(hitting_atom))
		var/mob/living/pilot = pick(pilots)
		return pilot.hitby(arglist(args))
	. = ..()

/mob/living/heavy_vehicle/bullet_act(obj/projectile/hitting_projectile, def_zone, piercing_hit)
	if(should_target_pilot(hitting_projectile?.starting))
		var/mob/living/pilot = pick(pilots)
		if(pilot)
			return pilot.bullet_act(hitting_projectile, def_zone, piercing_hit)
	var/atom/attack_origin = hitting_projectile?.starting || hitting_projectile
	current_armor_dir_mult = get_directional_armor_multiplier(attack_origin)
	current_hit_loc = roll_paper_doll_location(attack_origin)
	. = ..()
	current_hit_loc = null
	current_armor_dir_mult = 1

/mob/living/heavy_vehicle/get_armors_by_zone(def_zone, damage_type, damage_flags, check_armor)
	. = ..()
	var/obj/item/mech_component/target_comp = current_hit_loc ? location_to_component(current_hit_loc.location_id) : zoneToComponent(def_zone)
	if(target_comp?.mech_armor)
		var/loc_armor = target_comp.mech_armor.GetComponent(/datum/component/armor/mech) || target_comp.mech_armor.GetComponent(/datum/component/armor)
		if(loc_armor)
			. += loc_armor
			return
	if(body)
		if(body.mech_armor)
			var/body_armor = body.mech_armor.GetComponent(/datum/component/armor/mech) || body.mech_armor.GetComponent(/datum/component/armor)
			if(body_armor)
				. += body_armor
		else
			var/chassis_armor = body.GetComponent(/datum/component/armor/mech) || body.GetComponent(/datum/component/armor)
			if(chassis_armor)
				. += chassis_armor

/mob/living/heavy_vehicle/updatehealth()
	maxhealth = body.mech_health
	health = maxhealth-(getFireLoss()+getBruteLoss())

/mob/living/heavy_vehicle/adjustFireLoss(var/amount, var/obj/item/mech_component/C)
	if(C)
		C.take_burn_damage(amount)
		C.update_component_damage()
	else
		var/list/components = list(body, left_arm, right_arm, left_leg, right_leg, head)
		components = shuffle(components)
		for(var/obj/item/mech_component/MC in components)
			if(!MC)
				continue
			MC.take_burn_damage(amount)
			MC.update_component_damage()
			break

/mob/living/heavy_vehicle/adjustBruteLoss(var/amount, var/obj/item/mech_component/C)
	if(C)
		C.take_brute_damage(amount)
		C.update_component_damage()
	else
		var/list/components = list(body, left_arm, right_arm, left_leg, right_leg, head)
		components = shuffle(components)
		for(var/obj/item/mech_component/MC in components)
			if(!MC)
				continue
			MC.take_brute_damage(amount)
			MC.update_component_damage()
			break

/mob/living/heavy_vehicle/proc/zoneToComponent(var/zone)
	SHOULD_NOT_SLEEP(TRUE)
	SHOULD_BE_PURE(TRUE)
	RETURN_TYPE(/obj/item/mech_component)

	switch(zone)
		if(BP_EYES, BP_HEAD)
			return head
		if(BP_L_ARM, BP_R_ARM)
			return arms
		if(BP_L_LEG, BP_R_LEG)
			return legs
		else
			return body

/**
 * Maps a Paper Doll location ID to its underlying mech_component.
 */
/mob/living/heavy_vehicle/proc/location_to_component(loc_id)
	switch(loc_id)
		if(MECH_LOC_HEAD)
			return head
		if(MECH_LOC_LEFT_ARM)
			return left_arm || arms
		if(MECH_LOC_RIGHT_ARM)
			return right_arm || arms
		if(MECH_LOC_LEFT_LEG)
			return left_leg || legs
		if(MECH_LOC_RIGHT_LEG)
			return right_leg || legs
		else
			return body

/**
 * Rolls a Paper Doll location weighted by the incoming attack direction,
 * transferring hits from already-destroyed locations into their transfer target.
 */
/mob/living/heavy_vehicle/proc/roll_paper_doll_location(atom/attack_source)
	if(!length(paper_doll))
		return null

	var/list/weights
	var/attack_dir = attack_source ? get_dir(src, attack_source) : 0
	var/left_dir = turn(dir, 90)
	var/right_dir = turn(dir, -90)
	var/rear_dir = REVERSE_DIR(dir)

	if(attack_dir && (attack_dir & rear_dir) && !(attack_dir & dir))
		// Rear arc: overwhelmingly prefers torso.
		weights = list(
			MECH_LOC_TORSO = 70,
			MECH_LOC_LEFT_LEG = 10,
			MECH_LOC_RIGHT_LEG = 10,
			MECH_LOC_LEFT_ARM = 4,
			MECH_LOC_RIGHT_ARM = 4,
			MECH_LOC_HEAD = 2
		)
	else if(attack_dir && (attack_dir & left_dir) && !(attack_dir & right_dir))
		// Left arc: impossible to hit right arm, prefers left arm/leg.
		weights = list(
			MECH_LOC_LEFT_ARM = 35,
			MECH_LOC_LEFT_LEG = 30,
			MECH_LOC_TORSO = 20,
			MECH_LOC_RIGHT_LEG = 10,
			MECH_LOC_HEAD = 5
		)
	else if(attack_dir && (attack_dir & right_dir) && !(attack_dir & left_dir))
		// Right arc: impossible to hit left arm, prefers right arm/leg.
		weights = list(
			MECH_LOC_RIGHT_ARM = 35,
			MECH_LOC_RIGHT_LEG = 30,
			MECH_LOC_TORSO = 20,
			MECH_LOC_LEFT_LEG = 10,
			MECH_LOC_HEAD = 5
		)
	else
		// Front arc or unknown: balanced chance across all locations.
		weights = list(
			MECH_LOC_TORSO = 35,
			MECH_LOC_LEFT_ARM = 18,
			MECH_LOC_RIGHT_ARM = 18,
			MECH_LOC_LEFT_LEG = 12,
			MECH_LOC_RIGHT_LEG = 12,
			MECH_LOC_HEAD = 5
		)

	var/chosen_id = pickweight(weights)
	var/datum/mech_location/loc_datum = paper_doll[chosen_id]
	if(loc_datum?.destroyed && loc_datum.transfer_to)
		loc_datum = paper_doll[loc_datum.transfer_to]
	return loc_datum

/**
 * Resolves a critical hit against a Paper Doll location's 12-slot table.
 */
/mob/living/heavy_vehicle/proc/resolve_location_crit(datum/mech_location/loc_datum, damage, damagetype, def_zone, used_weapon, damage_flags, armor_pen, check_armor)
	if(!loc_datum || loc_datum.destroyed)
		return

	var/hit_entry = loc_datum.roll_crit_slot()
	if(!hit_entry)
		return

	if(hit_entry == MECH_CRIT_FREE)
		return

	if(hit_entry == MECH_CRIT_PILOT)
		if(length(pilots))
			var/mob/living/pilot = pick(pilots)
			visible_message(SPAN_DANGER("Shrapnel tears through \the [src]'s [loc_datum.name], striking [pilot] inside!"))
			queue_voice_alarm('sound/mecha/betty_cockpit_breach.ogg', 1.6 SECONDS, 15 SECONDS)
			pilot.apply_damage(max(5, round(damage * 0.5)), damagetype, def_zone, used_weapon, damage_flags, armor_pen, silent = FALSE, check_armor = check_armor)
		return

	if(istype(hit_entry, /obj/item/mecha_equipment))
		var/obj/item/mecha_equipment/eq = hit_entry
		play_betty_alert(eq.betty_destroyed_sound, eq.name, "Destroyed")
		visible_message(SPAN_DANGER("\The [eq] mounted on \the [src] is blown apart by a critical hit!"))
		for(var/hp in hardpoints)
			if(hardpoints[hp] == eq)
				remove_system(hp, force = TRUE)
				break
		qdel(eq)
		return

	if(istype(hit_entry, /obj/item/mech_ammo_bin))
		var/obj/item/mech_ammo_bin/bin = hit_entry
		bin.cook_off(src, loc_datum)
		shot_lockers -= bin
		qdel(bin)
		return

	if(istype(hit_entry, /obj/item/mech_heat_sink))
		var/obj/item/mech_heat_sink/hs = hit_entry
		play_betty_alert(hs.betty_destroyed_sound, hs.name, "Destroyed")
		visible_message(SPAN_DANGER("\The [src]'s [hs.name] is shattered by an internal critical hit!"))
		heat_sinks -= hs
		qdel(hs)
		return

	if(istype(hit_entry, /obj/item/cell/mecha))
		var/obj/item/cell/mecha/reactor = hit_entry
		reactor.on_reactor_destroyed(src)
		play_betty_alert(body ? body.betty_destroyed_sound : 'sound/mecha/critdestr.ogg', reactor.name, "Destroyed")
		visible_message(SPAN_DANGER("\The [src]'s [reactor.name] is destroyed by an internal critical hit!"))
		qdel(reactor)
		if(body)
			body.update_components()
		return

	if(istype(hit_entry, /obj/item/robot_parts/robot_component))
		var/obj/item/robot_parts/robot_component/rc = hit_entry
		var/obj/item/mech_component/parent_comp = location_to_component(loc_datum.location_id)
		play_betty_alert(parent_comp ? parent_comp.betty_destroyed_sound : 'sound/mecha/critdestr.ogg', rc.name, "Destroyed")
		visible_message(SPAN_DANGER("\The [src]'s [rc.name] is destroyed by an internal critical hit!"))
		qdel(rc)
		if(parent_comp)
			parent_comp.update_components()
		return

/**
 * Handles blowing off a Paper Doll location when its internal structure reaches 0.
 */
/mob/living/heavy_vehicle/proc/destroy_paper_doll_location(datum/mech_location/loc_datum)
	if(!loc_datum || loc_datum.destroyed)
		return
	loc_datum.destroyed = TRUE
	visible_message(SPAN_DANGER("\The [src]'s [loc_datum.name] is blown off!"))
	spark(src, 6)

	var/obj/item/mech_component/parent_comp = location_to_component(loc_datum.location_id)
	play_betty_alert(parent_comp ? parent_comp.betty_destroyed_sound : 'sound/mecha/critdestr.ogg', capitalize_first_letters(loc_datum.name), "Destroyed")

	// Destroy any hardpoint equipment attached to this location.
	var/list/lost_hardpoints = list()
	switch(loc_datum.location_id)
		if(MECH_LOC_LEFT_ARM)
			lost_hardpoints = list(HARDPOINT_LEFT_HAND, HARDPOINT_LEFT_SHOULDER)
		if(MECH_LOC_RIGHT_ARM)
			lost_hardpoints = list(HARDPOINT_RIGHT_HAND, HARDPOINT_RIGHT_SHOULDER)
		if(MECH_LOC_HEAD)
			lost_hardpoints = list(HARDPOINT_HEAD)
		if(MECH_LOC_TORSO)
			lost_hardpoints = list(HARDPOINT_BACK)

	for(var/hp in lost_hardpoints)
		if(hardpoints[hp])
			var/obj/item/mecha_equipment/lost_eq = remove_system(hp, force = TRUE)
			if(lost_eq)
				qdel(lost_eq)

	// Clear remaining crit slots on the destroyed location.
	for(var/i in 1 to MECH_CRIT_SLOTS)
		loc_datum.crit_slots[i] = null

	for(var/obj/item/mech_ammo_bin/bin in shot_lockers)
		if(bin.stored_location == loc_datum.location_id)
			shot_lockers -= bin
			qdel(bin)

	for(var/obj/item/mech_heat_sink/hs in heat_sinks)
		if(hs.stored_location == loc_datum.location_id)
			heat_sinks -= hs
			qdel(hs)

	if(loc_datum.location_id == MECH_LOC_TORSO)
		if(istype(body?.cell))
			body.cell.on_reactor_destroyed(src)
		death()

/mob/living/heavy_vehicle/apply_damage(damage = 0, damagetype = DAMAGE_BRUTE, def_zone, used_weapon, damage_flags = 0, armor_pen, silent = FALSE, check_armor)
	if(!damage)
		return 0

	var/atom/attack_origin = null
	if(isprojectile(used_weapon))
		var/obj/projectile/proj = used_weapon
		attack_origin = proj.starting || proj
	else if(isatom(used_weapon))
		attack_origin = used_weapon
	current_armor_dir_mult = get_directional_armor_multiplier(attack_origin)

	var/datum/mech_location/hit_loc = current_hit_loc || roll_paper_doll_location(attack_origin)
	current_hit_loc = hit_loc
	var/list/after_armor = modify_damage_by_armor(def_zone, damage, damagetype, damage_flags, src, armor_pen, TRUE, check_armor)
	current_armor_dir_mult = 1
	damage = after_armor[1]
	damagetype = after_armor[2]

	if(!damage)
		current_hit_loc = null
		return 0

	var/obj/item/mech_component/target = hit_loc ? location_to_component(hit_loc.location_id) : zoneToComponent(def_zone)
	current_hit_loc = null

	if(hit_loc)
		var/struct_damage = 0
		if(hit_loc.armor > 0)
			if(damage > hit_loc.armor)
				struct_damage = damage - hit_loc.armor
				hit_loc.armor = 0
				visible_message(SPAN_WARNING("\The [src]'s [hit_loc.name] armor is breached!"))
			else
				hit_loc.armor -= damage
		else
			struct_damage = damage

		if(struct_damage > 0)
			hit_loc.structure = max(0, hit_loc.structure - struct_damage)
			// Only apply component/internal damage once external armor is breached.
			switch(damagetype)
				if(DAMAGE_BRUTE)
					adjustBruteLoss(struct_damage, target)
				if(DAMAGE_BURN)
					adjustFireLoss(struct_damage, target)

			if(prob(25 + min(45, struct_damage)))
				resolve_location_crit(hit_loc, struct_damage, damagetype, def_zone, used_weapon, damage_flags, armor_pen, check_armor)

			if(length(shot_lockers) && prob(15))
				var/list/loc_bins = list()
				for(var/obj/item/mech_ammo_bin/candidate in shot_lockers)
					if(candidate.stored_location == hit_loc.location_id && !candidate.cooked_off && candidate.rounds > 0)
						loc_bins += candidate
				if(length(loc_bins))
					var/obj/item/mech_ammo_bin/bin = pick(loc_bins)
					bin.cook_off(src, hit_loc)
					shot_lockers -= bin
					qdel(bin)

			if(hit_loc.structure <= 0 && !hit_loc.destroyed)
				destroy_paper_doll_location(hit_loc)
	else
		switch(damagetype)
			if(DAMAGE_BRUTE)
				adjustBruteLoss(damage, target)
			if(DAMAGE_BURN)
				adjustFireLoss(damage, target)

	if((damagetype == DAMAGE_BRUTE || damagetype == DAMAGE_BURN) && prob(25 + (damage * 2)))
		if(prob(damage))
			queue_voice_alarm('sound/mecha/betty_internal_damage.ogg', 2.2 SECONDS, 10 SECONDS)
			queue_voice_alarm('sound/mecha/betty_critical_damage.ogg', 1.9 SECONDS, 15 SECONDS)
		spark(src, 3)
	updatehealth()
	play_damage_hit_visual(damage, damagetype)

	return 1

/mob/living/heavy_vehicle/getFireLoss()
	var/total = 0
	var/list/seen = list()
	for(var/obj/item/mech_component/MC in list(left_arm, right_arm, arms, left_leg, right_leg, legs, body, head))
		if(MC && !(MC in seen))
			seen += MC
			total += MC.burn_damage
	return total

/mob/living/heavy_vehicle/getBruteLoss()
	var/total = 0
	var/list/seen = list()
	for(var/obj/item/mech_component/MC in list(left_arm, right_arm, arms, left_leg, right_leg, legs, body, head))
		if(MC && !(MC in seen))
			seen += MC
			total += MC.brute_damage
	return total

/mob/living/heavy_vehicle/emp_act(severity)
	. = ..()
	if(. & EMP_PROTECT_SELF)
		var/obj/item/cell/C = get_cell()
		if(C.charge > 1000) //Don't completely run a mech out of power this way.
			var/power_used = use_cell_power(1000 / severity)
			var/percent_power_used = 0
			if(C && C.maxcharge)
				percent_power_used = round((power_used / C.maxcharge) * 100)
			visible_message(SPAN_NOTICE("\The [src]'s active EM defenses flash brightly, negating the EMP!"))
			for(var/pilot in pilots)
				if(ismob(pilot))
					to_chat(pilot, SPAN_NOTICE("Your mech reports that negating the EMP cost [(percent_power_used)]% charge."))
		else
			for(var/pilot in pilots)
				if(ismob(pilot))
					to_chat(pilot, SPAN_DANGER("Your mech's EMP countermeasures deactivate as power levels drop too low."))
	else
		var/ratio = get_blocked_ratio(null, DAMAGE_BURN, null, (4-severity) * 20)
		emp_damage += round((12 - (severity*3))*( 1 - ratio))
		queue_voice_alarm('sound/mecha/betty_emp.ogg', 2.9 SECONDS, 12 SECONDS)

	update_emp_protection()

/mob/living/heavy_vehicle/fall_impact(levels_fallen, stopped_early = FALSE, var/damage_mod = 1)
	// No gravity, stop falling into spess!
	var/area/area = get_area(src)
	if(isspace(loc) || (area && !area.has_gravity()))
		return FALSE

	visible_message(SPAN_DANGER("\The [src] falls and lands on \the [loc]!"), "", SPAN_DANGER("You hear a thud!"))

	var/z_velocity = 5 * (levels_fallen**2) // 1z - 5, 2z - 20, 3z - 45
	var/damage = max((z_velocity + rand(-10, 10)) * damage_mod, 0)

	apply_damage(damage, DAMAGE_BRUTE, BP_L_LEG) // can target any leg, it will be changed to the proper component

	playsound(loc, 'sound/effects/bang.ogg', 100, 1)
	playsound(loc, 'sound/effects/bamf.ogg', 100, 1)
	return TRUE

/mob/living/heavy_vehicle/get_bullet_impact_effect_type(var/def_zone)
	return BULLET_IMPACT_METAL

/// Updates ambient damage particles and heat-shimmer filters based on component damage.
/mob/living/heavy_vehicle/proc/update_damage_visuals()
	if(QDELETED(src))
		return

	var/worst_state = MECH_COMPONENT_DAMAGE_UNDAMAGED
	for(var/obj/item/mech_component/MC in list(body, head, left_arm, right_arm, left_leg, right_leg))
		if(MC && MC.damage_state > worst_state)
			worst_state = MC.damage_state

	if(worst_state != damage_visual_tier)
		damage_visual_tier = worst_state
		if(worst_state <= MECH_COMPONENT_DAMAGE_UNDAMAGED)
			if(damage_emitter)
				remove_vis_contents(damage_emitter)
				QDEL_NULL(damage_emitter)
		else
			if(!damage_emitter)
				damage_emitter = new(null)
				damage_emitter.pixel_x = -offset_x
				damage_emitter.pixel_y = -offset_y
				add_vis_contents(damage_emitter)
			var/particle_key
			switch(worst_state)
				if(MECH_COMPONENT_DAMAGE_DAMAGED)
					particle_key = "mech damage light"
					damage_emitter.alpha = 90
				if(MECH_COMPONENT_DAMAGE_DAMAGED_BAD)
					particle_key = "mech damage medium"
					damage_emitter.alpha = 120
				if(MECH_COMPONENT_DAMAGE_DAMAGED_TOTAL)
					particle_key = "mech damage critical"
					damage_emitter.alpha = 150
			if(particle_key && GLOB.all_particles[particle_key])
				damage_emitter.particles = GLOB.all_particles[particle_key]

	var/heavy_burn = ((maxhealth > 0 && getFireLoss() >= maxhealth * 0.4) || heat >= 60)
	if(heavy_burn)
		if(!get_filter("mech_heat_shimmer"))
			add_filter("mech_heat_shimmer", 5, wave_filter(x = 0, y = 1, size = 1, offset = 0))
			animate(get_filter("mech_heat_shimmer"), offset = 1, time = 1 SECOND, loop = -1)
			queue_voice_alarm('sound/mecha/betty_overheat.ogg', 2.0 SECONDS, 15 SECONDS)
	else
		remove_filter("mech_heat_shimmer")

/// Plays a brief impact shake and color flash when the mech takes significant damage.
/mob/living/heavy_vehicle/proc/play_damage_hit_visual(var/damage, var/damagetype)
	if(QDELETED(src) || damage < 5)
		return

	var/shake_x = rand(-2, 2)
	var/shake_y = rand(-1, 1)
	if(shake_x || shake_y)
		animate(src, pixel_x = offset_x + shake_x, pixel_y = offset_y + shake_y, time = 0.5, flags = ANIMATION_PARALLEL)
		animate(pixel_x = offset_x, pixel_y = offset_y, time = 1)

	var/list/flash_matrix
	if(damagetype == DAMAGE_BURN)
		flash_matrix = list(1.4,0,0,0, 0,1.15,0,0, 0,0,0.9,0, 0,0,0,1, 0.2,0.08,0,0)
	else
		flash_matrix = list(1.3,0,0,0, 0,1.3,0,0, 0,0,1.3,0, 0,0,0,1, 0.15,0.15,0.15,0)

	add_filter("mech_hit", 10, color_matrix_filter(flash_matrix))
	transition_filter("mech_hit", list("color" = COLOR_MATRIX_IDENTITY), 2)
	addtimer(CALLBACK(src, TYPE_PROC_REF(/atom, remove_filter), "mech_hit"), 2.5, TIMER_UNIQUE | TIMER_OVERRIDE)
