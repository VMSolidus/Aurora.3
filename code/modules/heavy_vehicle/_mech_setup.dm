var/global/image/default_hardpoint_background
var/global/image/hardpoint_error_icon
var/global/image/hardpoint_bar_empty
GLOBAL_LIST_EMPTY(hardpoint_bar_cache)
GLOBAL_LIST_EMPTY(mecha_damage_overlay_cache)

#define HARDPOINT_BACK "back"
#define HARDPOINT_LEFT_HAND "left hand"
#define HARDPOINT_RIGHT_HAND "right hand"
#define HARDPOINT_LEFT_SHOULDER "left shoulder"
#define HARDPOINT_RIGHT_SHOULDER "right shoulder"
#define HARDPOINT_HEAD "head"

// No software required: taser. light, radio.
#define MECH_SOFTWARE_UTILITY "utility equipment"                // Plasma torch, clamp, drill.
#define MECH_SOFTWARE_MEDICAL "medical support systems"          // Sleeper.
#define MECH_SOFTWARE_WEAPONS "exosuit weapon systems"           // Combat equipment
#define MECH_SOFTWARE_CULT "daemon systems"                      // Souljavelin, Doomblade
#define MECH_SOFTWARE_ENGINEERING "advanced engineering systems" // RCD.

// EMP damage points before various effects occur.
#define EMP_GUI_DISRUPT 5     // 1 ion rifle shot == 8.
#define EMP_MOVE_DISRUPT 10   // 2 shots.
#define EMP_ATTACK_DISRUPT 20 // 3 shots.

//About components
#define MECH_COMPONENT_DAMAGE_UNDAMAGED 1
#define MECH_COMPONENT_DAMAGE_DAMAGED 2
#define MECH_COMPONENT_DAMAGE_DAMAGED_BAD 3
#define MECH_COMPONENT_DAMAGE_DAMAGED_TOTAL 4

//Construction
#define FRAME_REINFORCED 1
#define FRAME_REINFORCED_SECURE 2
#define FRAME_REINFORCED_WELDED 3

#define FRAME_WIRED 1
#define FRAME_WIRED_ADJUSTED 2

//POWER!
#define MECH_POWER_OFF 0
#define MECH_POWER_TRANSITION 1
#define MECH_POWER_ON 2

// Directional armor multipliers
#define MECH_ARMOR_DIR_FRONT 1.4
#define MECH_ARMOR_DIR_SIDE 1.0
#define MECH_ARMOR_DIR_REAR 0.25
#define MECH_MAX_DEFLECTION_CHANCE 15

// Paper Doll locations
#define MECH_LOC_TORSO "torso"
#define MECH_LOC_HEAD "head"
#define MECH_LOC_LEFT_ARM "left_arm"
#define MECH_LOC_RIGHT_ARM "right_arm"
#define MECH_LOC_LEFT_LEG "left_leg"
#define MECH_LOC_RIGHT_LEG "right_leg"

// 12-slot crit table markers
#define MECH_CRIT_SLOTS 12
#define MECH_CRIT_FREE "free_space"
#define MECH_CRIT_PILOT "pilot"

// Mech ammo bin types
#define MECH_AMMO_BALLISTIC "ballistic"
#define MECH_AMMO_RUBBER "rubber"
#define MECH_AMMO_MISSILE "missile"
#define MECH_AMMO_GRENADE_FRAG "grenade_frag"
#define MECH_AMMO_GRENADE_FLASH "grenade_flash"
#define MECH_AMMO_GRENADE_STINGER "grenade_stinger"
#define MECH_AMMO_GRENADE_TEAR "grenade_tear"
#define MECH_AMMO_GRENADE_SMOKE "grenade_smoke"

// Max queued voice alarms per mech to avoid long delayed backlogs.
#define MAX_MECH_VOICE_QUEUE 4
