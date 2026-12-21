GLOBAL_LIST_EMPTY(mecha_image_cache)
GLOBAL_LIST_EMPTY(mecha_icon_cache)

#define MECH_EYES_DISABLED "disabled"

/// Returns a color or 4x5 color matrix reflecting the component's current damage state.
/proc/get_mech_component_damage_color(var/obj/item/mech_component/comp)
	if(!comp || comp.damage_state <= MECH_COMPONENT_DAMAGE_UNDAMAGED)
		return comp ? comp.color : null

	var/burn_dominant = (comp.burn_damage > comp.brute_damage)
	var/sat = 1
	var/r_mult = 1
	var/g_mult = 1
	var/b_mult = 1

	switch(comp.damage_state)
		if(MECH_COMPONENT_DAMAGE_DAMAGED)
			sat = 0.85
			if(burn_dominant)
				r_mult = 0.88
				g_mult = 0.82
				b_mult = 0.78
			else
				r_mult = 0.90
				g_mult = 0.90
				b_mult = 0.90
		if(MECH_COMPONENT_DAMAGE_DAMAGED_BAD)
			sat = 0.65
			if(burn_dominant)
				r_mult = 0.68
				g_mult = 0.58
				b_mult = 0.52
			else
				r_mult = 0.76
				g_mult = 0.76
				b_mult = 0.78
		if(MECH_COMPONENT_DAMAGE_DAMAGED_TOTAL)
			sat = 0.40
			if(burn_dominant)
				r_mult = 0.48
				g_mult = 0.38
				b_mult = 0.34
			else
				r_mult = 0.58
				g_mult = 0.58
				b_mult = 0.62

	var/list/mat = color_matrix_saturation(sat)
	var/list/tint = list(
		r_mult, 0, 0, 0,
		0, g_mult, 0, 0,
		0, 0, b_mult, 0,
		0, 0, 0, 1,
		0, 0, 0, 0
	)
	mat = color_matrix_multiply(mat, tint)

	if(istext(comp.color))
		var/list/base_rgb = rgb2num(comp.color)
		if(length(base_rgb) >= 3)
			var/list/base_mat = list(
				base_rgb[1] / 255, 0, 0, 0,
				0, base_rgb[2] / 255, 0, 0,
				0, 0, base_rgb[3] / 255, 0,
				0, 0, 0, 1,
				0, 0, 0, 0
			)
			mat = color_matrix_multiply(base_mat, mat)
	else if(islist(comp.color) && length(comp.color) == 20)
		mat = color_matrix_multiply(comp.color, mat)

	return mat

/// Returns a stable string cache key for a component's color and damage tier.
/proc/get_mech_component_damage_key(var/obj/item/mech_component/comp)
	if(!comp)
		return "none"
	if(comp.damage_state <= MECH_COMPONENT_DAMAGE_UNDAMAGED)
		return comp.color ? "[comp.color]" : "none"
	return "[comp.color ? comp.color : "none"]-d[comp.damage_state]-[comp.burn_damage > comp.brute_damage ? "burn" : "brute"]"

/// Returns the eye-glow tint for a head sensor component, or MECH_EYES_DISABLED when optics are destroyed.
/proc/get_mech_eye_damage_color(var/obj/item/mech_component/head)
	if(!head)
		return MECH_EYES_DISABLED
	switch(head.damage_state)
		if(MECH_COMPONENT_DAMAGE_DAMAGED)
			return "#bbbbbb"
		if(MECH_COMPONENT_DAMAGE_DAMAGED_BAD)
			return "#aa3311"
		if(MECH_COMPONENT_DAMAGE_DAMAGED_TOTAL)
			return MECH_EYES_DISABLED
	return null

/proc/get_mech_image(var/cache_key, var/cache_icon, var/image_colour, var/overlay_layer = FLOAT_LAYER, var/colour_cache_key)
	var/colour_id = colour_cache_key ? colour_cache_key : (image_colour ? "[image_colour]" : "none")
	var/use_key = "[cache_key]-[cache_icon]-[colour_id]-[overlay_layer]"
	if(!GLOB.mecha_image_cache[use_key])
		var/image/I = image(icon = cache_icon, icon_state = cache_key)
		if(image_colour)
			I.color = image_colour
		I.layer = overlay_layer
		I.plane = FLOAT_PLANE
		GLOB.mecha_image_cache[use_key] = I
	return GLOB.mecha_image_cache[use_key]

/proc/get_mech_icon(var/list/components = list(), var/overlay_layer = FLOAT_LAYER)
	var/list/all_images = list()
	for(var/obj/item/mech_component/comp in components)
		all_images += get_mech_image(comp.icon_state, comp.on_mech_icon, get_mech_component_damage_color(comp), overlay_layer, get_mech_component_damage_key(comp))
	return all_images

/**
 * Returns a cached half-cropped limb overlay image for left/right kitbashing.
 */
/proc/get_mech_limb_image(cache_key, cache_icon, image_colour, overlay_layer = FLOAT_LAYER, limb_side, colour_cache_key)
	var/colour_id = colour_cache_key ? colour_cache_key : (image_colour ? "[image_colour]" : "none")
	var/use_key = "[cache_key]-[cache_icon]-[colour_id]-[overlay_layer]-[limb_side]"
	if(!GLOB.mecha_image_cache[use_key])
		var/icon/combined = icon()
		for(var/d in list(SOUTH, NORTH, EAST, WEST))
			var/icon/dir_icon = icon(cache_icon, cache_key, dir = d)
			var/w = dir_icon.Width()
			var/h = dir_icon.Height()
			var/mid_x = round(w / 2)
			var/is_left_side = (limb_side == MECH_LOC_LEFT_ARM || limb_side == MECH_LOC_LEFT_LEG)
			if(d == SOUTH)
				if(is_left_side)
					dir_icon.DrawBox(null, 1, 1, mid_x, h)
				else
					dir_icon.DrawBox(null, mid_x + 1, 1, w, h)
			else if(d == NORTH)
				if(is_left_side)
					dir_icon.DrawBox(null, mid_x + 1, 1, w, h)
				else
					dir_icon.DrawBox(null, 1, 1, mid_x, h)
			combined.Insert(dir_icon, dir = d)
		var/image/I = image(icon = combined)
		if(image_colour)
			I.color = image_colour
		I.layer = overlay_layer
		I.plane = FLOAT_PLANE
		GLOB.mecha_image_cache[use_key] = I
	return GLOB.mecha_image_cache[use_key]

/mob/living/heavy_vehicle/update_icon()
	//As mech icons uses a caching system, any changes here, particularly to layers, must be reflected in /obj/structure/heavy_vehicle_frame/update_icon().
	var/list/new_overlays = get_mech_icon(list(body), MECH_BASE_LAYER)
	if(body && !hatch_closed)
		new_overlays += get_mech_image("[body.icon_state]_cockpit", body.on_mech_icon, MECH_INTERMEDIATE_LAYER)
	if(LAZYLEN(pilot_overlays))
		new_overlays += pilot_overlays
	if(body)
		new_overlays += get_mech_image("[body.icon_state]_overlay[hatch_closed ? "" : "_open"]", body.on_mech_icon, get_mech_component_damage_color(body), MECH_COCKPIT_LAYER, get_mech_component_damage_key(body))
	if(head)
		new_overlays += get_mech_image("[head.icon_state]", head.on_mech_icon, get_mech_component_damage_color(head), MECH_HEAD_LAYER, get_mech_component_damage_key(head))
		var/eye_colour = get_mech_eye_damage_color(head)
		if(eye_colour != MECH_EYES_DISABLED)
			new_overlays += get_mech_image("[head.icon_state]_eyes", head.on_mech_icon, eye_colour, EYE_GLOW_LAYER)
	if(left_arm || right_arm)
		if(left_arm)
			new_overlays += get_mech_limb_image(left_arm.icon_state, left_arm.on_mech_icon, get_mech_component_damage_color(left_arm), MECH_ARM_LAYER, MECH_LOC_LEFT_ARM, get_mech_component_damage_key(left_arm))
		if(right_arm)
			new_overlays += get_mech_limb_image(right_arm.icon_state, right_arm.on_mech_icon, get_mech_component_damage_color(right_arm), MECH_ARM_LAYER, MECH_LOC_RIGHT_ARM, get_mech_component_damage_key(right_arm))
	else if(arms)
		new_overlays += get_mech_image(arms.icon_state, arms.on_mech_icon, get_mech_component_damage_color(arms), MECH_ARM_LAYER, get_mech_component_damage_key(arms))
	if(left_leg || right_leg)
		if(left_leg)
			new_overlays += get_mech_limb_image(left_leg.icon_state, left_leg.on_mech_icon, get_mech_component_damage_color(left_leg), MECH_LEG_LAYER, MECH_LOC_LEFT_LEG, get_mech_component_damage_key(left_leg))
		if(right_leg)
			new_overlays += get_mech_limb_image(right_leg.icon_state, right_leg.on_mech_icon, get_mech_component_damage_color(right_leg), MECH_LEG_LAYER, MECH_LOC_RIGHT_LEG, get_mech_component_damage_key(right_leg))
	else if(legs)
		new_overlays += get_mech_image(legs.icon_state, legs.on_mech_icon, get_mech_component_damage_color(legs), MECH_LEG_LAYER, get_mech_component_damage_key(legs))

	var/list/mecha_decal_overlays = list()
	mecha_decal_overlays = icon_states('icons/mecha/mecha_decals.dmi')
	if(decal)
		if(decal in mecha_decal_overlays)
			new_overlays += get_mech_image(decal, 'icons/mecha/mecha_decals.dmi', null, MECH_DECAL_LAYER)

	var/list/mecha_weapon_overlays = list()
	mecha_weapon_overlays = icon_states('icons/mecha/mecha_weapon_overlays.dmi')
	for(var/hardpoint in hardpoints)
		var/obj/item/mecha_equipment/hardpoint_object = hardpoints[hardpoint]
		if(hardpoint_object)
			var/object_icon_state = hardpoint_object.icon_state
			if(hardpoint_object.on_mech_icon_state)
				object_icon_state = hardpoint_object.on_mech_icon_state
			var/use_icon_state = "[object_icon_state]_[hardpoint]"
			if(use_icon_state in mecha_weapon_overlays)
				new_overlays += get_mech_image(use_icon_state, 'icons/mecha/mecha_weapon_overlays.dmi', null, hardpoint_object.mech_layer)
				var/far_icon_state = "[use_icon_state]_far"
				if(far_icon_state in mecha_weapon_overlays)
					new_overlays += get_mech_image(far_icon_state, 'icons/mecha/mecha_weapon_overlays.dmi', null, MOB_LAYER)

	SetOverlays(new_overlays)

/mob/living/heavy_vehicle/regenerate_icons()
	return
