/datum/design/item/powercell
	build_type = PROTOLATHE
	category = "Exosuit (Internal)" // For the mechfab
	p_category = "Power Cell Designs"

/datum/design/item/powercell/AssembleDesignDesc()
	..()
	var/obj/item/cell/C = build_path
	desc += " This level of power cell stores [initial(C.maxcharge)] units of energy."

/datum/design/item/powercell/Fabricate()
	var/obj/item/cell/C = ..()
	C.charge = 0 //shouldn't produce power out of thin air.
	return C

// This is actually a battery.
/datum/design/item/powercell/basic
	name = "Basic"
	req_tech = list(TECH_POWER = 1)
	materials = list(MATERIAL_STEEL = 700, MATERIAL_GLASS = 50)
	build_path = /obj/item/cell

// This is actually the standard power cell found in APCs. And is called for by logistics bounties.
/datum/design/item/powercell/apc
	name = "Heavy-Duty"
	req_tech = list(TECH_POWER = 1)
	materials = list(MATERIAL_STEEL = 700, MATERIAL_GLASS = 50)
	build_path = /obj/item/cell/apc

/datum/design/item/powercell/high
	name = "High-Capacity"
	req_tech = list(TECH_POWER = 2)
	materials = list(MATERIAL_STEEL = 700, MATERIAL_GLASS = 60)
	build_path = /obj/item/cell/high

/datum/design/item/powercell/super
	name = "Super-Capacity"
	req_tech = list(TECH_POWER = 3, TECH_MATERIAL = 2)
	materials = list(MATERIAL_STEEL = 700, MATERIAL_GLASS = 70)
	build_path = /obj/item/cell/super

/datum/design/item/powercell/hyper
	name = "Hyper-Capacity"
	req_tech = list(TECH_POWER = 5, TECH_MATERIAL = 4)
	materials = list(MATERIAL_STEEL = 400, MATERIAL_GOLD = 150, MATERIAL_SILVER = 150, MATERIAL_GLASS = 70)
	build_path = /obj/item/cell/hyper

/datum/design/item/powercell/device
	name = "Device"
	req_tech = list(TECH_POWER = 1)
	materials = list(MATERIAL_STEEL = 70, MATERIAL_GLASS = 5)
	build_path = /obj/item/cell/device

/datum/design/item/powercell/device/high
	name = "Advanced Device"
	req_tech = list(TECH_POWER = 2)
	materials = list(MATERIAL_STEEL = 150, MATERIAL_GLASS = 10)
	build_path = /obj/item/cell/device/high

/datum/design/item/powercell/mecha
	name = "STD-150 Electric Engine"
	build_type = MECHFAB
	req_tech = list(TECH_POWER = 2)
	materials = list(MATERIAL_STEEL = 20000, MATERIAL_GLASS = 10000)
	build_path = /obj/item/cell/mecha/electric

/datum/design/item/powercell/mecha/std200
	name = "STD-200 Electric Engine"
	req_tech = list(TECH_POWER = 2, TECH_ENGINEERING = 2)
	materials = list(MATERIAL_STEEL = 28000, MATERIAL_GLASS = 14000, MATERIAL_SILVER = 2000)
	build_path = /obj/item/cell/mecha/electric/std200

/datum/design/item/powercell/mecha/std250
	name = "STD-250 Electric Engine"
	req_tech = list(TECH_POWER = 3, TECH_ENGINEERING = 3)
	materials = list(MATERIAL_STEEL = 36000, MATERIAL_GLASS = 18000, MATERIAL_SILVER = 4000)
	build_path = /obj/item/cell/mecha/electric/std250

/datum/design/item/powercell/mecha/std300
	name = "STD-300 Electric Engine"
	req_tech = list(TECH_POWER = 4, TECH_ENGINEERING = 4)
	materials = list(MATERIAL_STEEL = 48000, MATERIAL_GLASS = 24000, MATERIAL_SILVER = 6000, MATERIAL_GOLD = 3000)
	build_path = /obj/item/cell/mecha/electric/std300

/datum/design/item/powercell/mecha/ic
	name = "IC-180 Combustion Engine"
	req_tech = list(TECH_POWER = 2, TECH_ENGINEERING = 2)
	materials = list(MATERIAL_STEEL = 22000, MATERIAL_PLASTIC = 5000)
	build_path = /obj/item/cell/mecha/ic

/datum/design/item/powercell/mecha/ic240
	name = "IC-240 Combustion Engine"
	req_tech = list(TECH_POWER = 3, TECH_ENGINEERING = 3)
	materials = list(MATERIAL_STEEL = 32000, MATERIAL_PLASTIC = 8000, MATERIAL_SILVER = 2000)
	build_path = /obj/item/cell/mecha/ic/ic240

/datum/design/item/powercell/mecha/nuclear
	name = "NF-200 Nuclear Fission Reactor"
	req_tech = list(TECH_POWER = 4, TECH_MATERIAL = 4, TECH_ENGINEERING = 3)
	materials = list(MATERIAL_STEEL = 20000, MATERIAL_LEAD = 8000, MATERIAL_URANIUM = 5000)
	build_path = /obj/item/cell/mecha/nuclear_reactor

/datum/design/item/powercell/mecha/nuclear280
	name = "NF-280 Nuclear Fission Reactor"
	req_tech = list(TECH_POWER = 5, TECH_MATERIAL = 4, TECH_ENGINEERING = 4)
	materials = list(MATERIAL_STEEL = 28000, MATERIAL_LEAD = 12000, MATERIAL_URANIUM = 8000)
	build_path = /obj/item/cell/mecha/nuclear_reactor/nf280

/datum/design/item/powercell/mecha/fusion
	name = "STD-250 Fusion Reactor"
	req_tech = list(TECH_POWER = 6, TECH_MATERIAL = 5, TECH_ENGINEERING = 5)
	materials = list(MATERIAL_STEEL = 25000, MATERIAL_PLASTEEL = 10000, MATERIAL_PLATINUM = 3000)
	build_path = /obj/item/cell/mecha/fusion_reactor

/datum/design/item/powercell/mecha/fusion_std300
	name = "STD-300 Fusion Reactor"
	req_tech = list(TECH_POWER = 6, TECH_MATERIAL = 5, TECH_ENGINEERING = 5)
	materials = list(MATERIAL_STEEL = 32000, MATERIAL_PLASTEEL = 14000, MATERIAL_PLATINUM = 4500)
	build_path = /obj/item/cell/mecha/fusion_reactor/std300

/datum/design/item/powercell/mecha/fusion_xl200
	name = "XL-200 Fusion Reactor"
	req_tech = list(TECH_POWER = 6, TECH_MATERIAL = 6, TECH_ENGINEERING = 5)
	materials = list(MATERIAL_PLASTEEL = 16000, MATERIAL_PLATINUM = 6000, MATERIAL_DIAMOND = 2000)
	build_path = /obj/item/cell/mecha/fusion_reactor/xl200

/datum/design/item/powercell/mecha/fusion_xl250
	name = "XL-250 Fusion Reactor"
	req_tech = list(TECH_POWER = 7, TECH_MATERIAL = 6, TECH_ENGINEERING = 6)
	materials = list(MATERIAL_PLASTEEL = 20000, MATERIAL_PLATINUM = 8000, MATERIAL_DIAMOND = 3000)
	build_path = /obj/item/cell/mecha/fusion_reactor/xl250

/datum/design/item/powercell/mecha/fusion_xl300
	name = "XL-300 Fusion Reactor"
	req_tech = list(TECH_POWER = 7, TECH_MATERIAL = 7, TECH_ENGINEERING = 6)
	materials = list(MATERIAL_PLASTEEL = 24000, MATERIAL_PLATINUM = 10000, MATERIAL_DIAMOND = 5000)
	build_path = /obj/item/cell/mecha/fusion_reactor/xl300
