/**
 * External-loaded ammunition bin for mech shot lockers.
 * Uses the 40mm rotary ammo box sprite as a placeholder.
 */
/obj/item/mech_ammo_bin
	name = "exosuit ammo bin"
	desc = "A heavy ammunition bin designed to be loaded into an exosuit's shot locker."
	icon = 'icons/obj/guns/ship/ship_ammo_rotary.dmi'
	icon_state = "box_fmj"
	w_class = WEIGHT_CLASS_BULKY
	mass = 20
	var/ammo_type = MECH_AMMO_BALLISTIC
	var/rounds = 200
	var/max_rounds = 200
	/// If TRUE, CASE containment vents cook-off blasts safely outward without harming mech or pilot.
	var/case_protected = FALSE
	/// Prevents double cook-off.
	var/cooked_off = FALSE
	/// Number of crit slots occupied on the location's 12-slot table.
	var/crit_slots_used = 1
	/// Paper Doll location ID where this bin is stored.
	var/stored_location = MECH_LOC_TORSO

/obj/item/mech_ammo_bin/get_examine_text(mob/user, distance, is_adjacent, infix, suffix)
	. = ..()
	. += SPAN_NOTICE("It has <b>[rounds]/[max_rounds]</b> rounds remaining.")
	if(case_protected)
		. += SPAN_NOTICE("It is fitted with <b>CASE</b> blast-containment paneling.")

/**
 * Attempts to consume `amount` rounds from this bin. Returns TRUE on success.
 */
/obj/item/mech_ammo_bin/proc/consume_round(amount = 1)
	if(cooked_off || rounds < amount)
		return FALSE
	rounds -= amount
	return TRUE

/**
 * Triggers an ammunition cook-off inside `mech` at `loc_datum`.
 * Damage scales with the number of rounds remaining unless CASE-protected.
 */
/obj/item/mech_ammo_bin/proc/cook_off(mob/living/heavy_vehicle/mech, datum/mech_location/loc_datum)
	if(cooked_off || rounds <= 0)
		return FALSE
	cooked_off = TRUE
	var/remaining_ratio = rounds / max(1, max_rounds)
	var/cookoff_damage = round(remaining_ratio * 120) + 15
	rounds = 0

	if(case_protected)
		if(mech)
			mech.visible_message(SPAN_WARNING("\The [src] inside \the [mech] cooks off, but its CASE housing vents the blast safely outward!"))
			mech.play_betty_alert('sound/mecha/internaldmgalarm.ogg', name, "Ammunition Cook-Off Contained")
		return TRUE

	if(mech)
		mech.visible_message(SPAN_DANGER("Ammunition cooks off violently inside \the [mech]!"))
		mech.play_betty_alert('sound/mecha/critdestr.ogg', name, "Ammunition Explosion")
		playsound(mech, 'sound/effects/Explosion1.ogg', 80, TRUE)
		spark(mech, 6)
		if(loc_datum)
			loc_datum.structure = max(0, loc_datum.structure - cookoff_damage)
		mech.adjustFireLoss(round(cookoff_damage * 0.5), mech.body)
		for(var/mob/living/pilot in mech.pilots)
			to_chat(pilot, SPAN_DANGER("Superheated shrapnel from cooking-off ammunition tears into the cockpit!"))
			pilot.apply_damage(round(cookoff_damage * 0.35), DAMAGE_BURN)
			pilot.apply_damage(round(cookoff_damage * 0.25), DAMAGE_BRUTE)
		if(loc_datum && loc_datum.structure <= 0 && !loc_datum.destroyed)
			mech.destroy_paper_doll_location(loc_datum)
	return TRUE

/obj/item/mech_ammo_bin/ballistic
	name = "exosuit 200-round ballistic ammo bin"
	desc = "A 200-round ammunition bin for exosuit-mounted ballistic machine guns."
	ammo_type = MECH_AMMO_BALLISTIC
	rounds = 200
	max_rounds = 200

/obj/item/mech_ammo_bin/ballistic/case
	name = "CASE-protected 200-round ballistic ammo bin"
	desc = "A 200-round ballistic ammo bin reinforced with Cellular Ammunition Storage Equipment to vent cook-offs safely."
	icon_state = "box_ap"
	case_protected = TRUE

/obj/item/mech_ammo_bin/rubber
	name = "exosuit 200-round rubber ammo bin"
	desc = "A 200-round rubber ammunition bin for exosuit riot control weapons."
	ammo_type = MECH_AMMO_RUBBER
	rounds = 200
	max_rounds = 200

/obj/item/mech_ammo_bin/rubber/case
	name = "CASE-protected 200-round rubber ammo bin"
	icon_state = "box_ap"
	case_protected = TRUE

/obj/item/mech_ammo_bin/missile
	name = "exosuit SRM-8 missile bin"
	desc = "An 8-missile ammunition bin for exosuit-mounted rocket launchers."
	icon_state = "box_inc"
	ammo_type = MECH_AMMO_MISSILE
	rounds = 8
	max_rounds = 8

/obj/item/mech_ammo_bin/missile/case
	name = "CASE-protected SRM-8 missile bin"
	case_protected = TRUE

/obj/item/mech_ammo_bin/grenade_frag
	name = "exosuit frag grenade bin"
	desc = "A 6-round bin of fragmentation grenades for exosuit grenade launchers."
	icon_state = "box_inc"
	ammo_type = MECH_AMMO_GRENADE_FRAG
	rounds = 6
	max_rounds = 6

/obj/item/mech_ammo_bin/grenade_frag/case
	name = "CASE-protected frag grenade bin"
	case_protected = TRUE

/obj/item/mech_ammo_bin/grenade_flash
	name = "exosuit flashbang grenade bin"
	ammo_type = MECH_AMMO_GRENADE_FLASH
	rounds = 6
	max_rounds = 6

/obj/item/mech_ammo_bin/grenade_stinger
	name = "exosuit stinger grenade bin"
	ammo_type = MECH_AMMO_GRENADE_STINGER
	rounds = 6
	max_rounds = 6

/obj/item/mech_ammo_bin/grenade_tear
	name = "exosuit teargas grenade bin"
	ammo_type = MECH_AMMO_GRENADE_TEAR
	rounds = 6
	max_rounds = 6

/obj/item/mech_ammo_bin/grenade_smoke
	name = "exosuit smoke grenade bin"
	ammo_type = MECH_AMMO_GRENADE_SMOKE
	rounds = 6
	max_rounds = 6
