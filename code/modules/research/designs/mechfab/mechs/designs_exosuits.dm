/datum/design/item/mechfab/exosuit
	name = "Exosuit Frame"
	build_path = /obj/structure/heavy_vehicle_frame
	time = 50 SECONDS
	materials = list(MATERIAL_STEEL = 15000)
	category = "Exosuit (Body)"

/datum/design/item/mechfab/exosuit/basic_armor
	name = "Basic Exosuit Armor"
	build_path = /obj/item/robot_parts/robot_component/armor/mech
	time = 30 SECONDS
	materials = list(MATERIAL_STEEL = 6000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/radproof_armor
	name = "Radiation-proof Exosuit Armor"
	build_path = /obj/item/robot_parts/robot_component/armor/mech/radproof
	time = 50 SECONDS
	req_tech = list(TECH_MATERIAL = 2, TECH_ENGINEERING = 2)
	// Steel for equivalent armor, but lead for its radiation shielding
	materials = list(MATERIAL_STEEL = 6000, MATERIAL_LEAD = 7500)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/em_armor
	name = "EM-shielded Exosuit Armor"
	build_path = /obj/item/robot_parts/robot_component/armor/mech/em
	time = 50 SECONDS
	req_tech = list(TECH_MATERIAL = 2, TECH_POWER = 2)
	materials = list(MATERIAL_STEEL = 12500, MATERIAL_LEAD = 2500, MATERIAL_SILVER = 1000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/combat_armor
	name = "Combat Exosuit Armor"
	build_path = /obj/item/robot_parts/robot_component/armor/mech/combat
	time = 50 SECONDS
	req_tech = list(TECH_MATERIAL = 4, TECH_COMBAT = 3)
	materials = list(MATERIAL_STEEL = 10000, MATERIAL_PLASTEEL = 10000, MATERIAL_DIAMOND = 5000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/actuator
	name = "Actuator"
	build_path = /obj/item/robot_parts/robot_component/actuator
	time = 10 SECONDS
	materials = list(MATERIAL_STEEL = 5000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/diagnosis_unit
	name = "Diagnostics Unit"
	build_path = /obj/item/robot_parts/robot_component/diagnosis_unit
	time = 10 SECONDS
	materials = list(MATERIAL_STEEL = 5000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/camera
	name = "Camera"
	build_path = /obj/item/robot_parts/robot_component/camera
	time = 10 SECONDS
	materials = list(MATERIAL_STEEL = 5000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/radio
	name = "Radio"
	build_path = /obj/item/robot_parts/robot_component/radio
	time = 10 SECONDS
	materials = list(MATERIAL_STEEL = 5000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/control_module
	name = "Exosuit Control Module"
	build_path = /obj/item/mech_component/control_module
	time = 15 SECONDS
	materials = list(MATERIAL_STEEL = 5000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/combat_head
	name = "Combat Exosuit Sensors"
	time = 90 SECONDS
	materials = list(MATERIAL_STEEL = 10000, MATERIAL_GOLD = 10500, MATERIAL_SILVER = 10000)
	build_path = /obj/item/mech_component/sensors/combat
	req_tech = list(TECH_COMBAT = 2, TECH_MATERIAL = 3)

/datum/design/item/mechfab/exosuit/combat_torso
	name = "Combat Exosuit Chassis"
	time = 180 SECONDS
	materials = list(MATERIAL_STEEL = 45000, MATERIAL_GOLD = 10500, MATERIAL_SILVER = 10000)
	build_path = /obj/item/mech_component/chassis/combat
	req_tech = list(TECH_COMBAT = 2, TECH_MATERIAL = 3)

/datum/design/item/mechfab/exosuit/combat_arms
	name = "Combat Exosuit Manipulators"
	time = 90 SECONDS
	materials = list(MATERIAL_STEEL = 15000, MATERIAL_GOLD = 10500, MATERIAL_SILVER = 10000)
	build_path = /obj/item/mech_component/manipulators/combat
	req_tech = list(TECH_COMBAT = 2, TECH_MATERIAL = 3)

/datum/design/item/mechfab/exosuit/combat_legs
	name = "Combat Exosuit Motivators"
	time = 90 SECONDS
	materials = list(MATERIAL_STEEL = 15000, MATERIAL_GOLD = 10500, MATERIAL_SILVER = 10000)
	build_path = /obj/item/mech_component/propulsion/combat
	req_tech = list(TECH_COMBAT = 2, TECH_MATERIAL = 3)

/datum/design/item/mechfab/exosuit/ripley_head
	name = "Powerloader Sensors"
	build_path = /obj/item/mech_component/sensors/ripley
	time = 45 SECONDS
	materials = list(MATERIAL_STEEL = 3500)

/datum/design/item/mechfab/exosuit/ripley_torso
	name = "Powerloader Chassis"
	build_path = /obj/item/mech_component/chassis/ripley
	time = 105 SECONDS
	materials = list(MATERIAL_STEEL = 15000)

/datum/design/item/mechfab/exosuit/ripley_arms
	name = "Powerloader Manipulators"
	build_path = /obj/item/mech_component/manipulators/ripley
	time = 75 SECONDS
	materials = list(MATERIAL_STEEL = 4500)

/datum/design/item/mechfab/exosuit/ripley_legs
	name = "Powerloader Motivators"
	build_path = /obj/item/mech_component/propulsion/ripley
	time = 75 SECONDS
	materials = list(MATERIAL_STEEL = 4500)

/datum/design/item/mechfab/exosuit/light_head
	name = "Light Exosuit Sensors"
	time = 60 SECONDS
	materials = list(MATERIAL_ALUMINIUM = 3500, MATERIAL_STEEL = 3000)
	build_path = /obj/item/mech_component/sensors/light
	req_tech = list(TECH_MATERIAL = 1)

/datum/design/item/mechfab/exosuit/light_torso
	name = "Light Exosuit Chassis"
	time = 90 SECONDS
	materials = list(MATERIAL_ALUMINIUM = 15000, MATERIAL_STEEL = 10000)
	build_path = /obj/item/mech_component/chassis/light
	req_tech = list(TECH_MATERIAL = 1)

/datum/design/item/mechfab/exosuit/light_arms
	name = "Light Exosuit Manipulators"
	time = 60 SECONDS
	materials = list(MATERIAL_ALUMINIUM = 6500, MATERIAL_STEEL = 3500)
	build_path = /obj/item/mech_component/manipulators/light
	req_tech = list(TECH_MATERIAL = 1)

/datum/design/item/mechfab/exosuit/light_legs
	name = "Light Exosuit Motivators"
	time = 75 SECONDS
	materials = list(MATERIAL_ALUMINIUM = 6500, MATERIAL_STEEL = 3500)
	build_path = /obj/item/mech_component/propulsion/light
	req_tech = list(TECH_MATERIAL = 1)

/datum/design/item/mechfab/exosuit/heavy_head
	name = "Heavy Exosuit Sensors"
	time = 105 SECONDS
	materials = list(MATERIAL_STEEL = 12000, MATERIAL_URANIUM = 7000, MATERIAL_SILVER = 7000, MATERIAL_GOLD = 7000)
	build_path = /obj/item/mech_component/sensors/heavy
	req_tech = list(TECH_COMBAT = 5, TECH_MATERIAL = 4)

/datum/design/item/mechfab/exosuit/heavy_torso
	name = "Heavy Exosuit Chassis"
	time = 225 SECONDS
	materials = list(MATERIAL_STEEL = 70000, MATERIAL_URANIUM = 10000, MATERIAL_SILVER = 10000, MATERIAL_GOLD = 10000)
	build_path = /obj/item/mech_component/chassis/heavy
	req_tech = list(TECH_COMBAT = 5, TECH_MATERIAL = 4)

/datum/design/item/mechfab/exosuit/heavy_arms
	name = "Heavy Exosuit Manipulators"
	time = 105 SECONDS
	materials = list(MATERIAL_STEEL = 20000, MATERIAL_URANIUM = 5000, MATERIAL_SILVER = 5000, MATERIAL_GOLD = 5000)
	build_path = /obj/item/mech_component/manipulators/heavy
	req_tech = list(TECH_COMBAT = 5, TECH_MATERIAL = 4)

/datum/design/item/mechfab/exosuit/heavy_legs
	name = "Heavy Exosuit Motivators"
	time = 105 SECONDS
	materials = list(MATERIAL_STEEL = 20000, MATERIAL_URANIUM = 5000, MATERIAL_SILVER = 5000, MATERIAL_GOLD = 5000)
	build_path = /obj/item/mech_component/propulsion/heavy
	req_tech = list(TECH_COMBAT = 5, TECH_MATERIAL = 4)

/datum/design/item/mechfab/exosuit/spider
	name = "Quadruped Motivators"
	time = 60 SECONDS
	materials = list(MATERIAL_STEEL = 12000)
	build_path = /obj/item/mech_component/propulsion/spider

/datum/design/item/mechfab/exosuit/spider/heavy
	name = "Industrial Quadruped Motivators"
	time = 105 SECONDS
	materials = list(MATERIAL_STEEL = 25000)
	build_path = /obj/item/mech_component/propulsion/spider/heavy

/datum/design/item/mechfab/exosuit/hover_legs
	name = "Heavy Hoverthrusters"
	time = 105 SECONDS
	// Significantly heavier armor than light hoverthrusters, gold, silver, and phoron are for the ion engines.
	materials = list(MATERIAL_STEEL = 15000, MATERIAL_ALUMINIUM = 7500, MATERIAL_GOLD = 2500, MATERIAL_SILVER = 2500, MATERIAL_PHORON = 2500)
	build_path = /obj/item/mech_component/propulsion/hover

/datum/design/item/mechfab/exosuit/hover_legs/light
	name = "Light Hoverthrusters"
	time = 75 SECONDS
	// Harder to obtain materials than other leg types, though not unobtainable by any means. You can get them roundstart by partnering up with engineering.
	// The cost is kind of intentionally set to discourage "Light hoverthruster meta", there is otherwise no actual reason to ever make anything else.
	materials = list(MATERIAL_ALUMINIUM = 15000, MATERIAL_GOLD = 4500, MATERIAL_SILVER = 4500, MATERIAL_PHORON = 4500)
	build_path = /obj/item/mech_component/propulsion/hover/light

/datum/design/item/mechfab/exosuit/track
	name = "Armored Treads"
	time = 105 SECONDS
	materials = list(MATERIAL_STEEL = 25000)
	build_path = /obj/item/mech_component/propulsion/tracks

/datum/design/item/mechfab/exosuit/ammo_ballistic
	name = "Exosuit 200-Round Ballistic Ammo Bin"
	time = 20 SECONDS
	materials = list(MATERIAL_STEEL = 6000)
	build_path = /obj/item/mech_ammo_bin/ballistic
	req_tech = list(TECH_COMBAT = 2, TECH_MATERIAL = 2)
	category = "Exosuit (Ammunition)"

/datum/design/item/mechfab/exosuit/ammo_rubber
	name = "Exosuit 200-Round Rubber Ammo Bin"
	time = 20 SECONDS
	materials = list(MATERIAL_STEEL = 4000, MATERIAL_PLASTIC = 2000)
	build_path = /obj/item/mech_ammo_bin/rubber
	req_tech = list(TECH_COMBAT = 1, TECH_MATERIAL = 1)
	category = "Exosuit (Ammunition)"

/datum/design/item/mechfab/exosuit/ammo_missile
	name = "Exosuit SRM-8 Missile Bin"
	time = 30 SECONDS
	materials = list(MATERIAL_STEEL = 8000, MATERIAL_PHORON = 2000)
	build_path = /obj/item/mech_ammo_bin/missile
	req_tech = list(TECH_COMBAT = 4, TECH_MATERIAL = 3)
	category = "Exosuit (Ammunition)"

/datum/design/item/mechfab/exosuit/ammo_grenade_frag
	name = "Exosuit Frag Grenade Bin"
	time = 25 SECONDS
	materials = list(MATERIAL_STEEL = 6000, MATERIAL_PHORON = 1000)
	build_path = /obj/item/mech_ammo_bin/grenade_frag
	req_tech = list(TECH_COMBAT = 3, TECH_MATERIAL = 2)
	category = "Exosuit (Ammunition)"

/datum/design/item/mechfab/exosuit/case_ballistic
	name = "CASE-Protected Ballistic Ammo Bin"
	time = 35 SECONDS
	materials = list(MATERIAL_STEEL = 6000, MATERIAL_PHORON = 2500, MATERIAL_PLATINUM = 1500)
	build_path = /obj/item/mech_ammo_bin/ballistic/case
	req_tech = list(TECH_COMBAT = 4, TECH_MATERIAL = 4, TECH_ENGINEERING = 3)
	category = "Exosuit (Ammunition)"

/datum/design/item/mechfab/exosuit/case_missile
	name = "CASE-Protected SRM-8 Missile Bin"
	time = 40 SECONDS
	materials = list(MATERIAL_STEEL = 8000, MATERIAL_PHORON = 4000, MATERIAL_PLATINUM = 2000)
	build_path = /obj/item/mech_ammo_bin/missile/case
	req_tech = list(TECH_COMBAT = 5, TECH_MATERIAL = 4, TECH_ENGINEERING = 4)
	category = "Exosuit (Ammunition)"

/datum/design/item/mechfab/exosuit/actuator_t2
	name = "Tier 2 Hydraulic Actuator"
	build_path = /obj/item/robot_parts/robot_component/actuator/tier2
	time = 20 SECONDS
	req_tech = list(TECH_ENGINEERING = 2, TECH_MATERIAL = 2)
	materials = list(MATERIAL_STEEL = 8000, MATERIAL_SILVER = 1000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/actuator_t3
	name = "Tier 3 Servo-Actuator"
	build_path = /obj/item/robot_parts/robot_component/actuator/tier3
	time = 35 SECONDS
	req_tech = list(TECH_ENGINEERING = 4, TECH_MATERIAL = 3, TECH_COMBAT = 2)
	materials = list(MATERIAL_STEEL = 10000, MATERIAL_PLASTEEL = 4000, MATERIAL_GOLD = 2000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/actuator_t4
	name = "Tier 4 Myomer Actuator"
	build_path = /obj/item/robot_parts/robot_component/actuator/tier4
	time = 50 SECONDS
	req_tech = list(TECH_ENGINEERING = 5, TECH_MATERIAL = 5, TECH_COMBAT = 4)
	materials = list(MATERIAL_PLASTEEL = 12000, MATERIAL_PLATINUM = 3000, MATERIAL_DIAMOND = 2000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/armor_t2
	name = "Tier 2 Reinforced Exosuit Armor"
	build_path = /obj/item/robot_parts/robot_component/armor/mech/tier2
	time = 35 SECONDS
	req_tech = list(TECH_MATERIAL = 2, TECH_ENGINEERING = 2)
	materials = list(MATERIAL_STEEL = 10000, MATERIAL_PLASTEEL = 3000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/armor_t3
	name = "Tier 3 Composite Exosuit Armor"
	build_path = /obj/item/robot_parts/robot_component/armor/mech/tier3
	time = 45 SECONDS
	req_tech = list(TECH_MATERIAL = 4, TECH_COMBAT = 3)
	materials = list(MATERIAL_STEEL = 10000, MATERIAL_PLASTEEL = 8000, MATERIAL_PLATINUM = 2000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/armor_t4
	name = "Tier 4 Prototype Lamellar Armor"
	build_path = /obj/item/robot_parts/robot_component/armor/mech/tier4
	time = 60 SECONDS
	req_tech = list(TECH_MATERIAL = 6, TECH_COMBAT = 5, TECH_ENGINEERING = 4)
	materials = list(MATERIAL_PLASTEEL = 15000, MATERIAL_PLATINUM = 5000, MATERIAL_DIAMOND = 4000)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/control_t2
	name = "Tier 2 Exosuit Control Module"
	build_path = /obj/item/mech_component/control_module/tier2
	time = 25 SECONDS
	req_tech = list(TECH_DATA = 2, TECH_ENGINEERING = 2)
	materials = list(MATERIAL_STEEL = 4000, MATERIAL_GLASS = 3000, MATERIAL_SILVER = 1500)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/control_t3
	name = "Tier 3 Tactical Control Module"
	build_path = /obj/item/mech_component/control_module/tier3
	time = 40 SECONDS
	req_tech = list(TECH_DATA = 4, TECH_COMBAT = 3)
	materials = list(MATERIAL_STEEL = 5000, MATERIAL_GLASS = 4000, MATERIAL_GOLD = 2500)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/control_t4
	name = "Tier 4 Neural-Link Control Module"
	build_path = /obj/item/mech_component/control_module/tier4
	time = 55 SECONDS
	req_tech = list(TECH_DATA = 6, TECH_COMBAT = 5, TECH_ENGINEERING = 4)
	materials = list(MATERIAL_PLASTEEL = 6000, MATERIAL_GOLD = 4000, MATERIAL_DIAMOND = 2500)
	category = "Exosuit (Internal)"

// --- Split Left/Right Limbs ---
/datum/design/item/mechfab/exosuit/ripley_arm_left
	name = "Left Powerloader Arm"
	time = 25 SECONDS
	materials = list(MATERIAL_STEEL = 6000)
	build_path = /obj/item/mech_component/manipulators/powerloader/left
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/ripley_arm_right
	name = "Right Powerloader Arm"
	time = 25 SECONDS
	materials = list(MATERIAL_STEEL = 6000)
	build_path = /obj/item/mech_component/manipulators/powerloader/right
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/ripley_leg_left
	name = "Left Powerloader Leg"
	time = 30 SECONDS
	materials = list(MATERIAL_STEEL = 6000)
	build_path = /obj/item/mech_component/propulsion/powerloader/left
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/ripley_leg_right
	name = "Right Powerloader Leg"
	time = 30 SECONDS
	materials = list(MATERIAL_STEEL = 6000)
	build_path = /obj/item/mech_component/propulsion/powerloader/right
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/light_arm_left
	name = "Left Light Exosuit Arm"
	time = 25 SECONDS
	materials = list(MATERIAL_STEEL = 5000, MATERIAL_PLASTIC = 2500)
	build_path = /obj/item/mech_component/manipulators/light/left
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/light_arm_right
	name = "Right Light Exosuit Arm"
	time = 25 SECONDS
	materials = list(MATERIAL_STEEL = 5000, MATERIAL_PLASTIC = 2500)
	build_path = /obj/item/mech_component/manipulators/light/right
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/light_leg_left
	name = "Left Light Exosuit Leg"
	time = 30 SECONDS
	materials = list(MATERIAL_STEEL = 5000, MATERIAL_PLASTIC = 2500)
	build_path = /obj/item/mech_component/propulsion/light/left
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/light_leg_right
	name = "Right Light Exosuit Leg"
	time = 30 SECONDS
	materials = list(MATERIAL_STEEL = 5000, MATERIAL_PLASTIC = 2500)
	build_path = /obj/item/mech_component/propulsion/light/right
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/combat_arm_left
	name = "Left Combat Exosuit Arm"
	time = 45 SECONDS
	materials = list(MATERIAL_STEEL = 7500, MATERIAL_URANIUM = 2500, MATERIAL_SILVER = 2500)
	build_path = /obj/item/mech_component/manipulators/combat/left
	req_tech = list(TECH_COMBAT = 4, TECH_MATERIAL = 3)
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/combat_arm_right
	name = "Right Combat Exosuit Arm"
	time = 45 SECONDS
	materials = list(MATERIAL_STEEL = 7500, MATERIAL_URANIUM = 2500, MATERIAL_SILVER = 2500)
	build_path = /obj/item/mech_component/manipulators/combat/right
	req_tech = list(TECH_COMBAT = 4, TECH_MATERIAL = 3)
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/combat_leg_left
	name = "Left Combat Exosuit Leg"
	time = 50 SECONDS
	materials = list(MATERIAL_STEEL = 7500, MATERIAL_URANIUM = 2500, MATERIAL_GOLD = 2500)
	build_path = /obj/item/mech_component/propulsion/combat/left
	req_tech = list(TECH_COMBAT = 4, TECH_MATERIAL = 3)
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/combat_leg_right
	name = "Right Combat Exosuit Leg"
	time = 50 SECONDS
	materials = list(MATERIAL_STEEL = 7500, MATERIAL_URANIUM = 2500, MATERIAL_GOLD = 2500)
	build_path = /obj/item/mech_component/propulsion/combat/right
	req_tech = list(TECH_COMBAT = 4, TECH_MATERIAL = 3)
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/heavy_arm_left
	name = "Left Heavy Combat Arm"
	time = 55 SECONDS
	materials = list(MATERIAL_STEEL = 10000, MATERIAL_URANIUM = 2500, MATERIAL_SILVER = 2500, MATERIAL_GOLD = 2500)
	build_path = /obj/item/mech_component/manipulators/heavy/left
	req_tech = list(TECH_COMBAT = 5, TECH_MATERIAL = 4)
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/heavy_arm_right
	name = "Right Heavy Combat Arm"
	time = 55 SECONDS
	materials = list(MATERIAL_STEEL = 10000, MATERIAL_URANIUM = 2500, MATERIAL_SILVER = 2500, MATERIAL_GOLD = 2500)
	build_path = /obj/item/mech_component/manipulators/heavy/right
	req_tech = list(TECH_COMBAT = 5, TECH_MATERIAL = 4)
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/heavy_leg_left
	name = "Left Heavy Combat Leg"
	time = 60 SECONDS
	materials = list(MATERIAL_STEEL = 10000, MATERIAL_URANIUM = 2500, MATERIAL_SILVER = 2500, MATERIAL_GOLD = 2500)
	build_path = /obj/item/mech_component/propulsion/heavy/left
	req_tech = list(TECH_COMBAT = 5, TECH_MATERIAL = 4)
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/heavy_leg_right
	name = "Right Heavy Combat Leg"
	time = 60 SECONDS
	materials = list(MATERIAL_STEEL = 10000, MATERIAL_URANIUM = 2500, MATERIAL_SILVER = 2500, MATERIAL_GOLD = 2500)
	build_path = /obj/item/mech_component/propulsion/heavy/right
	req_tech = list(TECH_COMBAT = 5, TECH_MATERIAL = 4)
	category = "Exosuit (Limbs)"

/datum/design/item/mechfab/exosuit/heat_sink
	name = "Exosuit Heat Sink"
	time = 15 SECONDS
	materials = list(MATERIAL_STEEL = 3000, MATERIAL_SILVER = 1000)
	build_path = /obj/item/mech_heat_sink
	req_tech = list(TECH_ENGINEERING = 2, TECH_POWER = 2)
	category = "Exosuit (Internal)"

/datum/design/item/mechfab/exosuit/heat_sink_double
	name = "Double Heat Sink"
	time = 30 SECONDS
	materials = list(MATERIAL_PLASTEEL = 4000, MATERIAL_SILVER = 2500, MATERIAL_PHORON = 1500)
	build_path = /obj/item/mech_heat_sink/double
	req_tech = list(TECH_ENGINEERING = 4, TECH_MATERIAL = 4, TECH_POWER = 3)
	category = "Exosuit (Internal)"
