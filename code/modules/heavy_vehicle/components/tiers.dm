/**
 * Researchable Tier 2-4 upgrades for mech actuators, armor plating, and control boards.
 */

// --- Actuators (Tier 1 is base /obj/item/robot_parts/robot_component/actuator) ---
/obj/item/robot_parts/robot_component/actuator/tier2
	name = "tier 2 hydraulic actuator"
	desc = "An upgraded hydraulic actuator with reinforced seals and faster response."
	tier = 2
	max_dam = 80
	move_delay_reduction = 0.5
	melee_damage_bonus = 5
	action_delay_reduction = 2
	origin_tech = list(TECH_ENGINEERING = 2, TECH_MATERIAL = 2)

/obj/item/robot_parts/robot_component/actuator/tier3
	name = "tier 3 servo-actuator"
	desc = "A high-torque precision servo-actuator for combat exosuits."
	tier = 3
	max_dam = 105
	move_delay_reduction = 1.0
	melee_damage_bonus = 10
	action_delay_reduction = 4
	origin_tech = list(TECH_ENGINEERING = 4, TECH_MATERIAL = 3, TECH_COMBAT = 2)

/obj/item/robot_parts/robot_component/actuator/tier4
	name = "tier 4 myomer actuator"
	desc = "A prototype artificial-muscle myomer bundle offering unmatched speed, strength, and durability."
	tier = 4
	max_dam = 135
	move_delay_reduction = 1.5
	melee_damage_bonus = 18
	action_delay_reduction = 6
	origin_tech = list(TECH_ENGINEERING = 5, TECH_MATERIAL = 5, TECH_COMBAT = 4)

// --- Armor Plating (Tier 1 is base /obj/item/robot_parts/robot_component/armor/mech) ---
/obj/item/robot_parts/robot_component/armor/mech/tier2
	name = "tier 2 reinforced exosuit plating"
	desc = "Hardened alloy plating offering improved chip-damage absorption and deflection."
	tier = 2
	max_dam = 90
	deflection_chance = 6
	flat_armor = list(
		MELEE = 6,
		BULLET = 6,
		LASER = 5,
		ENERGY = 3,
		BOMB = 7,
		BIO = 0,
		RAD = 1
	)
	percent_armor = list(
		MELEE = 40,
		BULLET = 35,
		LASER = 35,
		ENERGY = 20,
		BOMB = 30,
		BIO = 100,
		RAD = 20
	)
	origin_tech = list(TECH_MATERIAL = 2, TECH_ENGINEERING = 2)

/obj/item/robot_parts/robot_component/armor/mech/tier3
	name = "tier 3 composite exosuit plating"
	desc = "Layered ceramic-metal composite plating engineered for sustained frontline engagements."
	icon_state = "armor_c"
	icon_state_broken = "armor_c_broken"
	tier = 3
	max_dam = 120
	deflection_chance = 10
	flat_armor = list(
		MELEE = 8,
		BULLET = 8,
		LASER = 7,
		ENERGY = 5,
		BOMB = 9,
		BIO = 0,
		RAD = 2
	)
	percent_armor = list(
		MELEE = 50,
		BULLET = 45,
		LASER = 45,
		ENERGY = 25,
		BOMB = 40,
		BIO = 100,
		RAD = 25
	)
	origin_tech = list(TECH_MATERIAL = 4, TECH_COMBAT = 3)

/obj/item/robot_parts/robot_component/armor/mech/tier4
	name = "tier 4 prototype lamellar plating"
	desc = "Top-tier angled lamellar combat armor. Maximum ballistic deflection and kinetic absorption."
	icon_state = "armor_c"
	icon_state_broken = "armor_c_broken"
	tier = 4
	max_dam = 160
	deflection_chance = 15
	flat_armor = list(
		MELEE = 11,
		BULLET = 11,
		LASER = 10,
		ENERGY = 7,
		BOMB = 12,
		BIO = 0,
		RAD = 4
	)
	percent_armor = list(
		MELEE = 60,
		BULLET = 55,
		LASER = 55,
		ENERGY = 35,
		BOMB = 55,
		BIO = 100,
		RAD = 35
	)
	origin_tech = list(TECH_MATERIAL = 6, TECH_COMBAT = 5, TECH_ENGINEERING = 4)

// --- Control Boards (Tier 1 is base /obj/item/mech_component/control_module) ---
/obj/item/mech_component/control_module/tier2
	name = "tier 2 exosuit control module"
	desc = "An upgraded fire-control and telemetry board with faster weapon cycling and an extra software bay."
	tier = 2
	max_damage = 150
	max_installed_software = 3
	equipment_delay_mult = 0.9
	origin_tech = list(TECH_DATA = 2, TECH_ENGINEERING = 2)

/obj/item/mech_component/control_module/tier3
	name = "tier 3 tactical control module"
	desc = "A military-grade ballistic computer and targeting suite."
	tier = 3
	max_damage = 180
	max_installed_software = 4
	equipment_delay_mult = 0.8
	origin_tech = list(TECH_DATA = 4, TECH_COMBAT = 3)

/obj/item/mech_component/control_module/tier4
	name = "tier 4 neural-link control module"
	desc = "A bleeding-edge neural-assisted exosuit core maximizing fire rate and software capacity."
	tier = 4
	max_damage = 220
	max_installed_software = 5
	equipment_delay_mult = 0.7
	origin_tech = list(TECH_DATA = 6, TECH_COMBAT = 5, TECH_ENGINEERING = 4)
