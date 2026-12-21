/**
 * Deflection component for mechs, superheavy armor, and structures.
 * Gives incoming projectiles a chance to bounce off into a 270-degree arc
 * away from the shot direction, leaving a 90-degree safe cone behind the target.
 */
/datum/component/deflection
	/// Percentage chance (0-100) to deflect an incoming projectile.
	var/deflection_chance = 0
	/// Damage types that can be deflected by this component.
	var/list/deflectable_damage_types = list(DAMAGE_BRUTE, DAMAGE_BURN)
	/// Sound played when a projectile deflects.
	var/deflection_sound = 'sound/effects/metalping.ogg'
	/// Whether to emit a visible message when a projectile is deflected.
	var/show_message = TRUE

/datum/component/deflection/Initialize(new_chance = 0, list/new_damage_types, new_sound, new_show_message = TRUE)
	. = ..()
	if(!isatom(parent))
		return COMPONENT_INCOMPATIBLE
	set_deflection_chance(new_chance)
	if(new_damage_types)
		deflectable_damage_types = new_damage_types.Copy()
	if(new_sound)
		deflection_sound = new_sound
	show_message = new_show_message
	RegisterSignal(parent, COMSIG_ATOM_PRE_BULLET_ACT, PROC_REF(on_pre_bullet_act))

/**
 * Updates the deflection chance, clamped between 0 and 100.
 */
/datum/component/deflection/proc/set_deflection_chance(new_chance)
	deflection_chance = clamp(new_chance, 0, 100)

/**
 * Intercepts incoming projectiles before hit resolution and deflects them
 * into a 270-degree arc from the incoming trajectory.
 */
/datum/component/deflection/proc/on_pre_bullet_act(datum/source, obj/projectile/hitting_projectile, def_zone)
	SIGNAL_HANDLER

	if(QDELETED(hitting_projectile) || hitting_projectile.reflected)
		return NONE
	if(deflection_chance <= 0)
		return NONE
	if(deflectable_damage_types && !(hitting_projectile.damage_type in deflectable_damage_types))
		return NONE
	if(!prob(deflection_chance))
		return NONE

	var/atom/target_atom = parent
	var/incoming_angle = hitting_projectile.Angle
	if(isnull(incoming_angle))
		var/atom/origin = hitting_projectile.starting || hitting_projectile
		incoming_angle = get_angle(origin, target_atom)

	// 270-degree arc [A + 45, A + 315] leaves [A - 45, A + 45] (90-degree cone behind target) safe.
	var/deflect_angle = SIMPLIFY_DEGREES(incoming_angle + rand(45, 315))
	hitting_projectile.set_angle(deflect_angle)
	hitting_projectile.ignore_source_check = TRUE
	hitting_projectile.reflected = TRUE
	hitting_projectile.impacted[WEAKREF(target_atom)] = TRUE

	if(deflection_sound)
		playsound(target_atom, deflection_sound, 60, TRUE)
	spark(target_atom, 2)
	if(show_message)
		target_atom.visible_message(SPAN_WARNING("\The [hitting_projectile] deflects off \the [target_atom]!"))

	return COMPONENT_BULLET_PIERCED
