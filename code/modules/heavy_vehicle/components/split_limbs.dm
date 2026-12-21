/**
 * Dedicated left and right mech limb variants for kitbashing and fabricator production.
 */

// --- Powerloader / Ripley ---
/obj/item/mech_component/manipulators/powerloader/left
	name = "left powerloader arm"
	limb_side = MECH_LOC_LEFT_ARM
	has_hardpoints = list(HARDPOINT_LEFT_HAND)

/obj/item/mech_component/manipulators/powerloader/right
	name = "right powerloader arm"
	limb_side = MECH_LOC_RIGHT_ARM
	has_hardpoints = list(HARDPOINT_RIGHT_HAND)

/obj/item/mech_component/propulsion/powerloader/left
	name = "left powerloader leg"
	limb_side = MECH_LOC_LEFT_LEG

/obj/item/mech_component/propulsion/powerloader/right
	name = "right powerloader leg"
	limb_side = MECH_LOC_RIGHT_LEG

// --- Light ---
/obj/item/mech_component/manipulators/light/left
	name = "left light exosuit arm"
	limb_side = MECH_LOC_LEFT_ARM
	has_hardpoints = list(HARDPOINT_LEFT_HAND)

/obj/item/mech_component/manipulators/light/right
	name = "right light exosuit arm"
	limb_side = MECH_LOC_RIGHT_ARM
	has_hardpoints = list(HARDPOINT_RIGHT_HAND)

/obj/item/mech_component/propulsion/light/left
	name = "left light exosuit leg"
	limb_side = MECH_LOC_LEFT_LEG

/obj/item/mech_component/propulsion/light/right
	name = "right light exosuit leg"
	limb_side = MECH_LOC_RIGHT_LEG

// --- Combat ---
/obj/item/mech_component/manipulators/combat/left
	name = "left combat arm"
	limb_side = MECH_LOC_LEFT_ARM
	has_hardpoints = list(HARDPOINT_LEFT_SHOULDER)

/obj/item/mech_component/manipulators/combat/right
	name = "right combat arm"
	limb_side = MECH_LOC_RIGHT_ARM
	has_hardpoints = list(HARDPOINT_RIGHT_SHOULDER)

/obj/item/mech_component/propulsion/combat/left
	name = "left combat leg"
	limb_side = MECH_LOC_LEFT_LEG

/obj/item/mech_component/propulsion/combat/right
	name = "right combat leg"
	limb_side = MECH_LOC_RIGHT_LEG

// --- Heavy ---
/obj/item/mech_component/manipulators/heavy/left
	name = "left heavy combat arm"
	limb_side = MECH_LOC_LEFT_ARM
	has_hardpoints = list(HARDPOINT_LEFT_HAND, HARDPOINT_LEFT_SHOULDER)

/obj/item/mech_component/manipulators/heavy/right
	name = "right heavy combat arm"
	limb_side = MECH_LOC_RIGHT_ARM
	has_hardpoints = list(HARDPOINT_RIGHT_HAND, HARDPOINT_RIGHT_SHOULDER)

/obj/item/mech_component/propulsion/heavy/left
	name = "left heavy combat leg"
	limb_side = MECH_LOC_LEFT_LEG

/obj/item/mech_component/propulsion/heavy/right
	name = "right heavy combat leg"
	limb_side = MECH_LOC_RIGHT_LEG

// --- PRA ---
/obj/item/mech_component/manipulators/pra_egg/left
	name = "\improper left P'kus-3 arm"
	limb_side = MECH_LOC_LEFT_ARM
	has_hardpoints = list(HARDPOINT_LEFT_HAND)

/obj/item/mech_component/manipulators/pra_egg/right
	name = "\improper right P'kus-3 arm"
	limb_side = MECH_LOC_RIGHT_ARM
	has_hardpoints = list(HARDPOINT_RIGHT_HAND)

/obj/item/mech_component/propulsion/pra_egg/left
	name = "\improper left P'kus-3 leg"
	limb_side = MECH_LOC_LEFT_LEG

/obj/item/mech_component/propulsion/pra_egg/right
	name = "\improper right P'kus-3 leg"
	limb_side = MECH_LOC_RIGHT_LEG
