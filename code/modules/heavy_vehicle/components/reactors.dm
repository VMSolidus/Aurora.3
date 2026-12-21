/**
 * Base reactor hooks for mech power cores.
 */
/obj/item/cell/mecha/proc/process_reactor(mob/living/heavy_vehicle/mech)
	return

/obj/item/cell/mecha/proc/on_reactor_destroyed(mob/living/heavy_vehicle/mech)
	return

/**
 * Standard electric battery engine (classic battery).
 */
/obj/item/cell/mecha/electric
	name = "STD-150 electric engine"
	desc = "A heavy-duty rechargeable battery pack for exosuits. Reliable, but requires external recharging."
	icon_state = "core"
	maxcharge = 25000
	engine_rating = 150
	engine_tonnage = 8
	crit_slots_used = 2
	matter = list(MATERIAL_STEEL = 20000, MATERIAL_GLASS = 10000)

/obj/item/cell/mecha/electric/std200
	name = "STD-200 electric engine"
	desc = "An uprated 200-rated electric drive core. Heavier and bulkier than the 150 model."
	maxcharge = 30000
	engine_rating = 200
	engine_tonnage = 11
	crit_slots_used = 2
	mass = 120
	matter = list(MATERIAL_STEEL = 28000, MATERIAL_GLASS = 14000, MATERIAL_SILVER = 2000)

/obj/item/cell/mecha/electric/std250
	name = "STD-250 electric engine"
	desc = "A massive 250-rated electric drive core. Demands significant chassis tonnage."
	maxcharge = 35000
	engine_rating = 250
	engine_tonnage = 14
	crit_slots_used = 3
	mass = 160
	matter = list(MATERIAL_STEEL = 36000, MATERIAL_GLASS = 18000, MATERIAL_SILVER = 4000)

/obj/item/cell/mecha/electric/std300
	name = "STD-300 electric engine"
	desc = "An absurdly heavy 300-rated industrial battery bank. Moves fast if your legs don't buckle under the weight."
	maxcharge = 42000
	engine_rating = 300
	engine_tonnage = 18
	crit_slots_used = 3
	mass = 220
	matter = list(MATERIAL_STEEL = 48000, MATERIAL_GLASS = 24000, MATERIAL_SILVER = 6000, MATERIAL_GOLD = 3000)

/**
 * Internal Combustion Engine: runs on welder fuel, stalls in space/vacuum.
 */
/obj/item/cell/mecha/ic
	name = "IC-180 combustion engine"
	desc = "A rugged combustion engine for exosuits that burns welder fuel. Requires an oxygenated atmosphere to operate."
	icon_state = "core"
	origin_tech = list(TECH_POWER = 2, TECH_ENGINEERING = 2)
	maxcharge = 15000
	engine_rating = 180
	engine_tonnage = 9
	crit_slots_used = 2
	matter = list(MATERIAL_STEEL = 22000, MATERIAL_PLASTIC = 5000)
	var/fuel_capacity = 200

/obj/item/cell/mecha/ic/ic240
	name = "IC-240 combustion engine"
	desc = "A high-displacement twin-turbo combustion engine for heavy atmospheric exosuits."
	origin_tech = list(TECH_POWER = 3, TECH_ENGINEERING = 3)
	maxcharge = 20000
	engine_rating = 240
	engine_tonnage = 13
	crit_slots_used = 3
	mass = 150
	matter = list(MATERIAL_STEEL = 32000, MATERIAL_PLASTIC = 8000, MATERIAL_SILVER = 2000)

/obj/item/cell/mecha/ic/Initialize()
	. = ..()
	create_reagents(fuel_capacity)
	reagents.add_reagent(/singleton/reagent/fuel, 100)

/obj/item/cell/mecha/ic/get_examine_text(mob/user, distance, is_adjacent, infix, suffix)
	. = ..()
	var/fuel_amt = reagents ? round(REAGENT_VOLUME(reagents, /singleton/reagent/fuel), 1) : 0
	. += SPAN_NOTICE("Fuel tank: <b>[fuel_amt]/[fuel_capacity]u</b>.")

/obj/item/cell/mecha/ic/attackby(obj/item/attacking_item, mob/user)
	if(istype(attacking_item, /obj/item/reagent_containers))
		var/obj/item/reagent_containers/container = attacking_item
		if(container.reagents)
			var/avail = REAGENT_VOLUME(container.reagents, /singleton/reagent/fuel)
			var/space = REAGENTS_FREE_SPACE(reagents)
			var/transferred = min(avail, space)
			if(transferred > 0)
				container.reagents.remove_reagent(/singleton/reagent/fuel, transferred)
				reagents.add_reagent(/singleton/reagent/fuel, transferred)
				to_chat(user, SPAN_NOTICE("You pour [transferred]u of welder fuel into \the [src]."))
				playsound(src, 'sound/effects/refill.ogg', 40, TRUE)
				return TRUE
	return ..()

/obj/item/cell/mecha/ic/process_reactor(mob/living/heavy_vehicle/mech)
	if(!mech || !reagents)
		return
	var/turf/T = get_turf(mech)
	var/datum/gas_mixture/env = T?.return_air()
	if(!T || istype(T, /turf/space) || !env || env.gas[GAS_OXYGEN] < 1)
		if(prob(10))
			for(var/mob/pilot in mech.pilots)
				to_chat(pilot, SPAN_WARNING("\The [src] sputters and stalls without oxygen!"))
		return
	if(charge < maxcharge && REAGENT_VOLUME(reagents, /singleton/reagent/fuel) >= 0.5)
		reagents.remove_reagent(/singleton/reagent/fuel, 0.5)
		give(400)

/**
 * Nuclear Fission Reactor: long-lasting on uranium, irradiates pilot if damaged, can explode.
 */
/obj/item/cell/mecha/nuclear_reactor
	name = "NF-200 nuclear fission reactor"
	desc = "A compact fission reactor for exosuits. Runs for extended periods on uranium, but leaks heavy radiation if the torso is damaged and can detonate on destruction."
	icon_state = "nuclear_core"
	origin_tech = list(TECH_POWER = 4, TECH_MATERIAL = 4, TECH_ENGINEERING = 3)
	maxcharge = 40000
	engine_rating = 200
	engine_tonnage = 10
	crit_slots_used = 2
	matter = list(MATERIAL_STEEL = 20000, MATERIAL_LEAD = 8000, MATERIAL_URANIUM = 5000)
	var/fuel_units = 100
	var/max_fuel_units = 100

/obj/item/cell/mecha/nuclear_reactor/nf280
	name = "NF-280 nuclear fission reactor"
	desc = "An uprated high-output fission reactor with heavy lead shielding."
	origin_tech = list(TECH_POWER = 5, TECH_MATERIAL = 4, TECH_ENGINEERING = 4)
	maxcharge = 50000
	engine_rating = 280
	engine_tonnage = 15
	crit_slots_used = 3
	mass = 170
	matter = list(MATERIAL_STEEL = 28000, MATERIAL_LEAD = 12000, MATERIAL_URANIUM = 8000)

/obj/item/cell/mecha/nuclear_reactor/get_examine_text(mob/user, distance, is_adjacent, infix, suffix)
	. = ..()
	. += SPAN_NOTICE("Uranium fuel rods: <b>[round(fuel_units, 0.1)]/[max_fuel_units]</b>.")

/obj/item/cell/mecha/nuclear_reactor/attackby(obj/item/attacking_item, mob/user)
	if(istype(attacking_item, /obj/item/stack/material/uranium))
		var/obj/item/stack/material/uranium/uranium = attacking_item
		if(fuel_units >= max_fuel_units)
			to_chat(user, SPAN_WARNING("\The [src] is already fully fueled."))
			return TRUE
		if(uranium.use(1))
			fuel_units = min(max_fuel_units, fuel_units + 25)
			to_chat(user, SPAN_NOTICE("You load a uranium rod into \the [src]."))
			return TRUE
	return ..()

/obj/item/cell/mecha/nuclear_reactor/process_reactor(mob/living/heavy_vehicle/mech)
	if(!mech)
		return
	if(charge < maxcharge && fuel_units > 0)
		fuel_units = max(0, fuel_units - 0.05)
		give(300)

	// Irradiates the pilot if the torso internal structure is damaged.
	var/datum/mech_location/torso = mech.paper_doll?[MECH_LOC_TORSO]
	if(torso && torso.structure < torso.max_structure)
		var/leak_severity = round(((torso.max_structure - torso.structure) / max(1, torso.max_structure)) * 25) + 5
		for(var/mob/living/pilot in mech.pilots)
			pilot.rad_act(leak_severity)
			if(prob(15))
				to_chat(pilot, SPAN_DANGER("WARNING: Fission reactor shielding breached! Radiation levels spiking!"))

/obj/item/cell/mecha/nuclear_reactor/on_reactor_destroyed(mob/living/heavy_vehicle/mech)
	if(!mech)
		return
	mech.visible_message(SPAN_DANGER("\The [mech]'s nuclear reactor goes critical and detonates!"))
	mech.play_betty_alert('sound/mecha/critdestr.ogg', name, "Core Detonation")
	for(var/mob/living/pilot in mech.pilots)
		pilot.rad_act(80)
	explosion(get_turf(mech), -1, 1, 2, 3)

/**
 * Fusion Reactor: runs on Indra fuel rod assemblies, 5% chance to Stackpole when destroyed.
 */
/obj/item/cell/mecha/fusion_reactor
	name = "STD-250 fusion reactor"
	desc = "A high-output magnetic-confinement fusion reactor for exosuits. Requires paired Deuterium and Tritium Indra fuel rod assemblies. Warning: catastrophic containment failure may result in a containment failure event."
	icon_state = "phoron_core"
	origin_tech = list(TECH_POWER = 6, TECH_MATERIAL = 5, TECH_ENGINEERING = 5)
	maxcharge = 60000
	engine_rating = 250
	engine_tonnage = 12
	crit_slots_used = 3
	matter = list(MATERIAL_STEEL = 25000, MATERIAL_PLASTEEL = 10000, MATERIAL_PLATINUM = 3000)
	var/obj/item/fuel_assembly/deuterium_rod
	var/obj/item/fuel_assembly/tritium_rod

/obj/item/cell/mecha/fusion_reactor/std300
	name = "STD-300 fusion reactor"
	desc = "A massive 300-rated standard fusion reactor. High output and rugged, at considerable weight."
	maxcharge = 75000
	engine_rating = 300
	engine_tonnage = 15
	crit_slots_used = 3
	mass = 180
	matter = list(MATERIAL_STEEL = 32000, MATERIAL_PLASTEEL = 14000, MATERIAL_PLATINUM = 4500)

/obj/item/cell/mecha/fusion_reactor/xl200
	name = "XL-200 fusion reactor"
	desc = "An Extra-Light 200-rated fusion reactor. Half the weight of a standard engine, but bulky shielding occupies 5 torso crit slots."
	origin_tech = list(TECH_POWER = 6, TECH_MATERIAL = 6, TECH_ENGINEERING = 5)
	maxcharge = 55000
	engine_rating = 200
	engine_tonnage = 5
	crit_slots_used = 5
	mass = 50
	matter = list(MATERIAL_PLASTEEL = 16000, MATERIAL_PLATINUM = 6000, MATERIAL_DIAMOND = 2000)

/obj/item/cell/mecha/fusion_reactor/xl250
	name = "XL-250 fusion reactor"
	desc = "An Extra-Light 250-rated fusion reactor. Half the weight of a standard engine, occupying 5 torso crit slots."
	origin_tech = list(TECH_POWER = 7, TECH_MATERIAL = 6, TECH_ENGINEERING = 6)
	maxcharge = 65000
	engine_rating = 250
	engine_tonnage = 6
	crit_slots_used = 5
	mass = 60
	matter = list(MATERIAL_PLASTEEL = 20000, MATERIAL_PLATINUM = 8000, MATERIAL_DIAMOND = 3000)

/obj/item/cell/mecha/fusion_reactor/xl300
	name = "XL-300 fusion reactor"
	desc = "A bleeding-edge Extra-Light 300-rated fusion reactor. Delivers top-end speed at minimal tonnage, at the cost of 5 torso crit slots."
	origin_tech = list(TECH_POWER = 7, TECH_MATERIAL = 7, TECH_ENGINEERING = 6)
	maxcharge = 80000
	engine_rating = 300
	engine_tonnage = 7.5
	crit_slots_used = 5
	mass = 75
	matter = list(MATERIAL_PLASTEEL = 24000, MATERIAL_PLATINUM = 10000, MATERIAL_DIAMOND = 5000)

/obj/item/cell/mecha/fusion_reactor/Initialize()
	. = ..()
	deuterium_rod = new /obj/item/fuel_assembly(src, MATERIAL_DEUTERIUM)
	tritium_rod = new /obj/item/fuel_assembly(src, MATERIAL_TRITIUM)

/obj/item/cell/mecha/fusion_reactor/Destroy()
	QDEL_NULL(deuterium_rod)
	QDEL_NULL(tritium_rod)
	. = ..()

/obj/item/cell/mecha/fusion_reactor/get_examine_text(mob/user, distance, is_adjacent, infix, suffix)
	. = ..()
	. += SPAN_NOTICE("Deuterium rod: <b>[deuterium_rod ? "[round(deuterium_rod.percent_depleted * 100, 1)]%" : "Missing"]</b> | Tritium rod: <b>[tritium_rod ? "[round(tritium_rod.percent_depleted * 100, 1)]%" : "Missing"]</b>.")

/obj/item/cell/mecha/fusion_reactor/attackby(obj/item/attacking_item, mob/user)
	if(istype(attacking_item, /obj/item/fuel_assembly))
		var/obj/item/fuel_assembly/rod = attacking_item
		var/is_deuterium = (rod.material_name == MATERIAL_DEUTERIUM || lowertext(rod.fuel_type) == "deuterium")
		var/is_tritium = (rod.material_name == MATERIAL_TRITIUM || lowertext(rod.fuel_type) == "tritium")
		if(!is_deuterium && !is_tritium)
			to_chat(user, SPAN_WARNING("\The [src] only accepts paired Deuterium and Tritium fuel rod assemblies."))
			return TRUE
		if(is_deuterium)
			if(deuterium_rod && deuterium_rod.percent_depleted > 0)
				to_chat(user, SPAN_WARNING("\The [src] already has a Deuterium fuel rod installed."))
				return TRUE
			if(user.unEquip(rod))
				if(deuterium_rod)
					deuterium_rod.forceMove(get_turf(src))
				rod.forceMove(src)
				deuterium_rod = rod
				to_chat(user, SPAN_NOTICE("You insert \the [rod] into \the [src]'s Deuterium slot."))
				return TRUE
		else if(is_tritium)
			if(tritium_rod && tritium_rod.percent_depleted > 0)
				to_chat(user, SPAN_WARNING("\The [src] already has a Tritium fuel rod installed."))
				return TRUE
			if(user.unEquip(rod))
				if(tritium_rod)
					tritium_rod.forceMove(get_turf(src))
				rod.forceMove(src)
				tritium_rod = rod
				to_chat(user, SPAN_NOTICE("You insert \the [rod] into \the [src]'s Tritium slot."))
				return TRUE
	return ..()

/obj/item/cell/mecha/fusion_reactor/process_reactor(mob/living/heavy_vehicle/mech)
	if(!mech || !deuterium_rod || !tritium_rod)
		return
	if(deuterium_rod.percent_depleted > 0 && tritium_rod.percent_depleted > 0 && charge < maxcharge)
		deuterium_rod.percent_depleted = max(0, deuterium_rod.percent_depleted - 0.00025)
		tritium_rod.percent_depleted = max(0, tritium_rod.percent_depleted - 0.00025)
		give(550)

/obj/item/cell/mecha/fusion_reactor/on_reactor_destroyed(mob/living/heavy_vehicle/mech)
	if(!mech)
		return
	if(prob(5))
		mech.visible_message(SPAN_DANGER("<b>CATASTROPHIC FUSION CONTAINMENT BREACH! \The [mech]'s reactor DETONATES!</b>"))
		mech.play_betty_alert('sound/mecha/critdestr.ogg', name, "CONTAINMENT FAILURE")
		explosion(get_turf(mech), 1, 2, 4, 6)
