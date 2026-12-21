/obj/item/robot_parts/robot_component/armor/mech
	name = "exosuit armor plating"
	desc = "A pair of flexible armor plates, used to protect the internals of exosuits and its pilot."
	armor = list(
		MELEE = ARMOR_MELEE_MAJOR,
		BULLET = ARMOR_BALLISTIC_MEDIUM,
		LASER = ARMOR_LASER_MEDIUM,
		ENERGY = ARMOR_ENERGY_MINOR,
		BOMB = ARMOR_BOMB_PADDED,
		BIO = ARMOR_BIO_SHIELDED,
		RAD = ARMOR_RAD_MINOR
	)
	var/list/flat_armor = list(
		MELEE = 4,
		BULLET = 4,
		LASER = 3,
		ENERGY = 2,
		BOMB = 5,
		BIO = 0,
		RAD = 0
	)
	var/list/percent_armor = list(
		MELEE = 35,
		BULLET = 30,
		LASER = 30,
		ENERGY = 15,
		BOMB = 25,
		BIO = 100,
		RAD = 15
	)
	/// Percentage chance (0-15) to deflect incoming projectiles.
	var/deflection_chance = 4
	var/tier = 1
	origin_tech = list(TECH_MATERIAL = 1)
	var/emp_protection = 0

/obj/item/robot_parts/robot_component/armor/mech/Initialize()
	. = ..()
	AddComponent(/datum/component/armor/mech, armor, ARMOR_TYPE_STANDARD|ARMOR_TYPE_EXOSUIT, FALSE, flat_armor, percent_armor)

/obj/item/robot_parts/robot_component/armor/mech/radproof
	name = "radiation-proof armor plating"
	desc = "A fully enclosed radiation hardened shell designed to protect the pilot from radiation."
	icon_state = "armor_r"
	icon_state_broken = "armor_r_broken"
	armor = list(
		MELEE = ARMOR_MELEE_RESISTANT,
		BULLET = ARMOR_BALLISTIC_MEDIUM,
		LASER = ARMOR_LASER_MEDIUM,
		ENERGY = ARMOR_ENERGY_MINOR,
		BOMB = ARMOR_BOMB_PADDED,
		BIO = ARMOR_BIO_SHIELDED,
		RAD = ARMOR_RAD_SHIELDED
	)
	flat_armor = list(
		MELEE = 3,
		BULLET = 4,
		LASER = 3,
		ENERGY = 2,
		BOMB = 5,
		BIO = 0,
		RAD = 10
	)
	percent_armor = list(
		MELEE = 25,
		BULLET = 30,
		LASER = 30,
		ENERGY = 15,
		BOMB = 25,
		BIO = 100,
		RAD = 95
	)
	deflection_chance = 5
	origin_tech = list(TECH_MATERIAL = 3)

/obj/item/robot_parts/robot_component/armor/mech/em
	name = "anti EM reactive armor plating"
	desc = "An advanced active-defense system that insulates the eletronics and destructively interferes with electromagnetic radiation."
	icon_state = "armor_e"
	icon_state_broken = "armor_e_broken"
	armor = list(
		MELEE = ARMOR_MELEE_RESISTANT ,
		BULLET = ARMOR_BALLISTIC_PISTOL,
		LASER = ARMOR_LASER_PISTOL,
		ENERGY = ARMOR_ENERGY_SHIELDED,
		BOMB = ARMOR_BOMB_MINOR,
		BIO = ARMOR_BIO_SHIELDED,
		RAD = ARMOR_RAD_SMALL
	)
	flat_armor = list(
		MELEE = 3,
		BULLET = 2,
		LASER = 3,
		ENERGY = 8,
		BOMB = 3,
		BIO = 0,
		RAD = 2
	)
	percent_armor = list(
		MELEE = 25,
		BULLET = 20,
		LASER = 25,
		ENERGY = 75,
		BOMB = 15,
		BIO = 100,
		RAD = 25
	)
	deflection_chance = 5
	origin_tech = list(TECH_MATERIAL = 3)
	emp_protection = 1

/obj/item/robot_parts/robot_component/armor/mech/combat
	name = "heavy combat plating"
	desc = "Plating designed to deflect incoming attacks and explosions."
	icon_state = "armor_c"
	icon_state_broken = "armor_c_broken"
	armor = list(
		MELEE = ARMOR_MELEE_VERY_HIGH,
		BULLET = ARMOR_BALLISTIC_MAJOR,
		LASER = ARMOR_LASER_RIFLE,
		ENERGY = ARMOR_ENERGY_MINOR,
		BOMB = ARMOR_BOMB_RESISTANT,
		BIO = ARMOR_BIO_SHIELDED
	)
	flat_armor = list(
		MELEE = 8,
		BULLET = 8,
		LASER = 7,
		ENERGY = 4,
		BOMB = 10,
		BIO = 0,
		RAD = 2
	)
	percent_armor = list(
		MELEE = 55,
		BULLET = 50,
		LASER = 45,
		ENERGY = 25,
		BOMB = 50,
		BIO = 100,
		RAD = 20
	)
	deflection_chance = 12
	origin_tech = list(TECH_MATERIAL = 5)
