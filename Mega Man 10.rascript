// Mega Man 10
// #ID = 72


// Audio
function music_id() => word_be(0x45ECF0)
    BGM_NAVIGATIONAL_MENUS = 0x0000
    BGM_STAGE_SELECT = 0x0001
    BGM_BOSS_INTRO_JINGLE = 0x0002
    BGM_VICTORY_JINGLE = 0x0003
    BGM_NEW_WEAPON_GET = 0x0004
    BGM_GAME_OVER = 0x0005
    BGM_BLADE_MAN = 0x0006
    BGM_PUMP_MAN = 0x0007
    BGM_CHILL_MAN = 0x0008
    BGM_COMMANDO_MAN = 0x0009
    BGM_SHEEP_MAN = 0x000A
    BGM_STRIKE_MAN = 0x000B
    BGM_NITRO_MAN = 0x000C
    BGM_SOLAR_MAN = 0x000D
    BGM_BOSS_BATTLE_ROBOT_MASTER = 0x000E
    BGM_TITLE_SCREEN = 0x000F
    BGM_WILY_CASTLE_1_EXTERIOR = 0x0010
    BGM_WILY_CASTLE_1_AFTER_RETRO_BOSSES = 0x0011
    BGM_WILY_CASTLE_2 = 0x0012
    BGM_WILY_CASTLE_3 = 0x0013
    BGM_WILY_CASTLE_4 = 0x0014
    BGM_WILY_CASTLE_5 = 0x0015
    BGM_BOSS_BATTLE_WILY_CASTLE_1_2_3 = 0x0016
    BGM_SHOP_MEGA_MAN = 0x0017
    BGM_SHOP_PROTO_MAN = 0x0018
    BGM_SHOP_BASS = 0x0019
    BGM_ENDLESS_ATTACK = 0x001A
    BGM_SPECIAL_STAGE_1 = 0x001B
    BGM_SPECIAL_STAGE_2 = 0x001C
    BGM_SPECIAL_STAGE_3 = 0x001D
    BGM_BOSS_BATTLE_WILY_MACHINE = 0x001E
    BGM_BOSS_BATTLE_WILY_CAPSULE = 0x001F
    BGM_GAME_INTRO_PART_1 = 0x0020
    BGM_GAME_INTRO_PART_2 = 0x0021
    BGM_GAME_INTRO_PART_3 = 0x0022
    BGM_GAME_INTRO_PART_4 = 0x0023
    BGM_PRE_WILY_CASTLE_PART_1 = 0x0024
    BGM_PRE_WILY_CASTLE_PART_2 = 0x0025
    BGM_PRE_WILY_CASTLE_PART_3 = 0x0026
    BGM_WILY_CASTLE_MAP_NORMAL = 0x0027
    BGM_WILY_CASTLE_MAP_AFTER_WC4 = 0x0028
    BGM_ENDING_SCENE = 0x0029
    BGM_END_CREDITS = 0x002A
    BGM_CHALLENGES = 0x002B
    BGM_FINAL_VICTORY_JINGLE = 0x002C
    BGM_NONE = 0xFFFF


// Game States & Info
function game_state() => word_be(0x50D36E)
    GS_GAME_MENU = 0x0001
    GS_NAME_ENTRY_CUTSCENES_ENDING = 0x0002
    GS_INTRO_MAIN_MENU_OPTIONS = 0x0006
    GS_SAVE_LOAD = 0x4001
    GS_PAUSE_STAGESELECT_TA_RANKINGS_ENDLESS_CHALLENGES = 0x4002
    GS_PAUSE_SHOP_WEAPONGET = 0x4003
    GS_STAGESELECT_MAINGAME = 0x4005
    GS_TITLE_BOSSINTRO = 0x4006
    GS_BOOT_LOGOS = 0x4605
    GS_IN_GAME = 0x6242
    GS_WILY_MAP = 0x8002

function game_mode() => byte(0x535B44)
    MAIN_GAME = 0x00
    TIME_ATTACK = 0x03
    ENDLESS_ATTACK = 0x04
    CHALLENGE_MODE = 0x05

function difficulty() => byte(0x510668)
function main_game_timer() => dword_be(0x5A0968)


// Extra Modes & Challenges
function challenge_mode_current_challenge() => byte(0x50D671)
function endless_mode_screens() => dword_be(0x50FFA8)

function challenge_tricastle() => bit4(0x5A099C) + bit5(0x5A099C) + bit6(0x5A099C) + bit3(0x5A09A4) + bit4(0x5A09A4) + bit5(0x5A09A4)
function challenge_keeper() => bit7(0x5A099C) + bit0(0x5A099D) + bit1(0x5A099D) + bit6(0x5A09A4) + bit7(0x5A09A4) + bit0(0x5A09A5)
function challenge_octobulb() => bit2(0x5A099D) + bit3(0x5A099D) + bit4(0x5A099D) + bit1(0x5A09A5) + bit2(0x5A09A5) + bit3(0x5A09A5)
function challenge_suzak_and_fenix() => bit5(0x5A099D) + bit6(0x5A099D) + bit7(0x5A099D) + bit4(0x5A09A5) + bit5(0x5A09A5) + bit6(0x5A09A5)
function challenge_blade_man() => bit0(0x5A099E) + bit1(0x5A099E) + bit2(0x5A099E) + bit7(0x5A09A5) + bit0(0x5A09A6) + bit1(0x5A09A6)
function challenge_pump_man() => bit3(0x5A099E) + bit4(0x5A099E) + bit5(0x5A099E) + bit2(0x5A09A6) + bit3(0x5A09A6) + bit4(0x5A09A6)
function challenge_commando_man() => bit6(0x5A099E) + bit7(0x5A099E) + bit0(0x5A099F) + bit5(0x5A09A6) + bit6(0x5A09A6) + bit7(0x5A09A6)


// Stages & Progression
function stage_checkpoint() => byte(0x50FFE0)
function stage_id() => byte(0x5359E3)
    STAGE_BLADE_MAN = 0x01
    STAGE_PUMP_MAN = 0x02
    STAGE_CHILL_MAN = 0x03
    STAGE_COMMANDO_MAN = 0x04
    STAGE_SHEEP_MAN = 0x05
    STAGE_STRIKE_MAN = 0x06
    STAGE_NITRO_MAN = 0x07
    STAGE_SOLAR_MAN = 0x08
    STAGE_WILY_CASTLE_1 = 0x09
    STAGE_WILY_CASTLE_2 = 0x0A
    STAGE_WILY_CASTLE_3 = 0x0B
    STAGE_WILY_CASTLE_4 = 0x0C
    STAGE_WILY_CASTLE_5 = 0x0D
    STAGE_SPECIAL_1 = 0x0E
    STAGE_SPECIAL_2 = 0x0F
    STAGE_SPECIAL_3 = 0x10

function main_game_stages_completed_1() => byte(0x535AEA)
function main_game_stages_completed_2() => byte(0x535AEB)
function shop_items_purchased_0_no_1_yes() => byte(0x535B0F)
function screen_x_scroll() => byte(0x510269)
function screen_y_scroll() => byte(0x51026D)


// Resources
function bit_inventory_item_stock() => byte(0x510669)
function screw_amount() => word_be(0x51067A)
function weapons_acquired_1() => byte(0x5335DE)
function weapons_acquired_2() => byte(0x5335DF)
function shop_items_purchased() => byte(0x535B0F)


// Player
function player_character() => byte(0x535A5D)
    CHAR_MEGA_MAN = 0x00
    CHAR_PROTO_MAN = 0x02
    CHAR_BASS = 0x03

function player_x_coordinate() => dword_be(0x5334CC)
function player_y_coordinate() => dword_be(0x5334D0)
function player_current_hp() => byte(0x533525)
function player_max_hp() => byte(0x533527)
function equipped_weapon() => byte(0x53357C)
function charge_shot_counter() => byte(0x53357F)
function lives_remaining() => byte(0x5335BC)

function control_type() => high4(0x5A0A43)
function control_weapon_shot_1() => bit5(0x45439B)
function control_weapon_shot_2() => bit4(0x45439B)

function player_teleport_start() => bit2(0x533576)
function player_teleport_end() => bit1(0x533576)

// Bosses
function boss_current_hp() => byte(0x5300FD)
function boss_max_hp() => byte(0x5300FF)


// Other
function amount_of_shots_on_screen() => byte(0x5336B8)
function time_attack_best_times() => byte(0x5A0AAC)
function time_attack_timer() => dword_be(0x5C5728)
function time_attack_replay() => byte(0x5359e7)


// =========================================
//               Progression              
// =========================================

function achiev_basic_progression(title, boss_name, boss_id, points) {
    achievement(title, format("Defeat {0} in his stage.", boss_name), points, type="progression",
                trigger =   game_state() != GS_SAVE_LOAD &&
                            game_mode() == MAIN_GAME &&
                            stage_id() == boss_id &&
                            music_id() == BGM_VICTORY_JINGLE &&
                            prev(music_id()) == BGM_NONE
    )
}

achiev_basic_progression("Blade Runner", "Blade Man", STAGE_BLADE_MAN, 4)
achiev_basic_progression("Pumped Up", "Pump Man", STAGE_PUMP_MAN, 4)
achiev_basic_progression("Going Commando", "Commando Man", STAGE_COMMANDO_MAN, 4)
achiev_basic_progression("Chill Out", "Chill Man", STAGE_CHILL_MAN, 4)
achiev_basic_progression("Feeling Sheepish", "Sheep Man", STAGE_SHEEP_MAN, 4)
achiev_basic_progression("Strikeout", "Strike Man", STAGE_STRIKE_MAN, 4)
achiev_basic_progression("Nitro Burnout", "Nitro Man", STAGE_NITRO_MAN, 4)
achiev_basic_progression("Solar Flare", "Solar Man", STAGE_SOLAR_MAN, 4)


function achiev_wily_progression(title, boss_name, boss_number, boss_id, points) {
    achievement(title, format("Defeat the {0} in Wily Castle {1}.", boss_name, boss_number), points, type="progression",
                trigger =   game_state() != GS_SAVE_LOAD &&
                            game_mode() == MAIN_GAME &&
                            stage_id() == boss_id &&
                            music_id() == BGM_VICTORY_JINGLE &&
                            prev(music_id()) == BGM_NONE
    )
}

achiev_wily_progression("Memory Lane", "Weapons Archive", "1", STAGE_WILY_CASTLE_1, 5)
achiev_wily_progression("Crabby Patty-Cake", "Crab Puncher", "2", STAGE_WILY_CASTLE_2, 5)
achiev_wily_progression("Boxed In", "Block Devil", "3", STAGE_WILY_CASTLE_3, 5)
achiev_wily_progression("Pirates vs. Robots", "Wily Machine 10", "4", STAGE_WILY_CASTLE_4, 5)


achievement("Cure for Roboenza", "Defeat the Wily Capsule in Wily Castle 5.", 10, type="win_condition",
            trigger =       game_state() != GS_SAVE_LOAD &&
                            game_mode() == MAIN_GAME &&
                            stage_id() == STAGE_WILY_CASTLE_5 &&
                            music_id() == BGM_FINAL_VICTORY_JINGLE &&
                            prev(music_id()) == BGM_NONE
)


// =========================================
//               Challenges              
// =========================================

achievement("Fort Night", "Obtain gold crowns on Challenges 1-38, 1-39, and 1-40.", 10,
            trigger =       game_state() != GS_SAVE_LOAD &&
                            game_mode() == CHALLENGE_MODE &&
                            challenge_tricastle() == 6 && prev(challenge_tricastle()) < 6
)

achievement("Taking One for the Team", "Obtain gold crowns on Challenges 1-41, 1-42, and 1-43.", 10,
            trigger =       game_state() != GS_SAVE_LOAD &&
                            game_mode() == CHALLENGE_MODE &&
                            challenge_keeper() == 6 && prev(challenge_keeper()) < 6
)

achievement("Got Watt It Takes", "Obtain gold crowns on Challenges 1-44, 1-45, and 1-46.", 10,
            trigger =       game_state() != GS_SAVE_LOAD &&
                            game_mode() == CHALLENGE_MODE &&
                            challenge_octobulb() == 6 && prev(challenge_octobulb()) < 6
)

achievement("Birds of a Feather", "Obtain gold crowns on Challenges 1-47, 1-48, and 1-49.", 10,
            trigger =       game_state() != GS_SAVE_LOAD &&
                            game_mode() == CHALLENGE_MODE &&
                            challenge_suzak_and_fenix() == 6 && prev(challenge_suzak_and_fenix()) < 6
)

achievement("Cutting-Edge", "Obtain gold crowns on Challenges 1-50, 1-51, and 1-52.", 25,
            trigger =       game_state() != GS_SAVE_LOAD &&
                            game_mode() == CHALLENGE_MODE &&
                            challenge_blade_man() == 6 && prev(challenge_blade_man()) < 6
)

achievement("Too Much Pressure", "Obtain gold crowns on Challenges 1-53, 1-54, and 1-55.", 25,
            trigger =       game_state() != GS_SAVE_LOAD &&
                            game_mode() == CHALLENGE_MODE &&
                            challenge_pump_man() == 6 && prev(challenge_pump_man()) < 6
)

achievement("So Anyway, I Started Blasting", "Obtain gold crowns on Challenges 1-56, 1-57, and 1-58.", 25,
            trigger =       game_state() != GS_SAVE_LOAD &&
                            game_mode() == CHALLENGE_MODE &&
                            challenge_commando_man() == 6 && prev(challenge_commando_man()) < 6
)


// =========================================
//   Proto Man (Damageless + Buster Only)              
// =========================================

function damageless_core_logic() {
    return (
            game_state() != GS_SAVE_LOAD &&
            game_mode() == MAIN_GAME &&
            player_character() == CHAR_PROTO_MAN &&
            __ornext(difficulty() == 0x01 || difficulty() == 0x03) &&
            trigger_when(boss_current_hp() == 0x00) && prev(boss_current_hp()) > 0 &&
            never(music_id() == BGM_TITLE_SCREEN) &&
            never(player_current_hp() < prev(player_current_hp())) &&
            never(game_state() == GS_IN_GAME && equipped_weapon() != 0x00 && control_type() == 0x00 && control_weapon_shot_1() == 0x01) &&
            never(game_state() == GS_IN_GAME && equipped_weapon() != 0x00 && control_type() == 0x01 && control_weapon_shot_2() == 0x01)
    )
}

achievement("A Dull Blade", "Defeat Blade Man as Proto Man on Normal difficulty or higher using only the Proto Buster and without taking damage.", 10,
            trigger =       damageless_core_logic() &&
                            (
                                once(
                                    stage_id() == STAGE_BLADE_MAN &&
                                    stage_checkpoint() == 0x02 &&
                                    screen_x_scroll() == 0x14 &&
                                    screen_y_scroll() == 0x04 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            ||
                                once(
                                    stage_id() == STAGE_WILY_CASTLE_4 &&
                                    stage_checkpoint() == 0x01 &&
                                    screen_x_scroll() == 0x03 &&
                                    screen_y_scroll() == 0x0e &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            )
)

achievement("Flowing Freely", "Defeat Pump Man as Proto Man on Normal difficulty or higher using only the Proto Buster and without taking damage.", 10,
            trigger =       damageless_core_logic() &&
                            (
                                once(
                                    stage_id() == STAGE_PUMP_MAN &&
                                    stage_checkpoint() == 0x02 &&
                                    screen_x_scroll() == 0x0f &&
                                    screen_y_scroll() == 0x06 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            ||
                                once(
                                    stage_id() == STAGE_WILY_CASTLE_4 &&
                                    stage_checkpoint() == 0x01 &&
                                    screen_x_scroll() == 0x03 &&
                                    screen_y_scroll() == 0x0c &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            )
)

achievement("Greater Firepower", "Defeat Commando Man as Proto Man on Normal difficulty or higher using only the Proto Buster and without taking damage.", 10,
            trigger =       damageless_core_logic() &&
                            (
                                once(
                                    stage_id() == STAGE_COMMANDO_MAN &&
                                    stage_checkpoint() == 0x02 &&
                                    screen_x_scroll() == 0x1c &&
                                    screen_y_scroll() == 0x04 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            ||
                                once(
                                    stage_id() == STAGE_WILY_CASTLE_4 &&
                                    stage_checkpoint() == 0x01 &&
                                    screen_x_scroll() == 0x03 &&
                                    screen_y_scroll() == 0x0a &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            )
)

achievement("Staying Frosty", "Defeat Chill Man as Proto Man on Normal difficulty or higher using only the Proto Buster and without taking damage.", 10,
            trigger =       damageless_core_logic() &&
                            (
                                once(
                                    stage_id() == STAGE_CHILL_MAN &&
                                    stage_checkpoint() == 0x02 &&
                                    screen_x_scroll() == 0x11 &&
                                    screen_y_scroll() == 0x02 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            ||
                                once(
                                    stage_id() == STAGE_WILY_CASTLE_4 &&
                                    stage_checkpoint() == 0x01 &&
                                    screen_x_scroll() == 0x03 &&
                                    screen_y_scroll() == 0x05 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            )
)

achievement("Commander Shepherd", "Defeat Sheep Man as Proto Man on Normal difficulty or higher using only the Proto Buster and without taking damage.", 10,
            trigger =       damageless_core_logic() &&
                            (
                                once(
                                    stage_id() == STAGE_SHEEP_MAN &&
                                    stage_checkpoint() == 0x02 &&
                                    screen_x_scroll() == 0x10 &&
                                    screen_y_scroll() == 0x06 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            ||
                                once(
                                    stage_id() == STAGE_WILY_CASTLE_4 &&
                                    stage_checkpoint() == 0x01 &&
                                    screen_x_scroll() == 0x03 &&
                                    screen_y_scroll() == 0x09 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            )
)

achievement("Home Run", "Defeat Strike Man as Proto Man on Normal difficulty or higher using only the Proto Buster and without taking damage.", 10,
            trigger =       damageless_core_logic() &&
                            (
                                once(
                                    stage_id() == STAGE_STRIKE_MAN &&
                                    stage_checkpoint() == 0x02 &&
                                    screen_x_scroll() == 0x11 &&
                                    screen_y_scroll() == 0x02 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            ||
                                once(
                                    stage_id() == STAGE_WILY_CASTLE_4 &&
                                    stage_checkpoint() == 0x01 &&
                                    screen_x_scroll() == 0x03 &&
                                    screen_y_scroll() == 0x07 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            )
)

achievement("Forcing a Pit Stop", "Defeat Nitro Man as Proto Man on Normal difficulty or higher using only the Proto Buster and without taking damage.", 10,
            trigger =       damageless_core_logic() &&
                            (
                                once(
                                    stage_id() == STAGE_NITRO_MAN &&
                                    stage_checkpoint() == 0x02 &&
                                    screen_x_scroll() == 0x15 &&
                                    screen_y_scroll() == 0x07 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            ||
                                once(
                                    stage_id() == STAGE_WILY_CASTLE_4 &&
                                    stage_checkpoint() == 0x01 &&
                                    screen_x_scroll() == 0x03 &&
                                    screen_y_scroll() == 0x03 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            )
)

achievement("Hot Stuff", "Defeat Solar Man as Proto Man on Normal difficulty or higher using only the Proto Buster and without taking damage.", 10,
            trigger =       damageless_core_logic() &&
                            (
                                once(
                                    stage_id() == STAGE_SOLAR_MAN &&
                                    stage_checkpoint() == 0x02 &&
                                    screen_x_scroll() == 0x0e &&
                                    screen_y_scroll() == 0x02 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            ||
                                once(
                                    stage_id() == STAGE_WILY_CASTLE_4 &&
                                    stage_checkpoint() == 0x01 &&
                                    screen_x_scroll() == 0x01 &&
                                    screen_y_scroll() == 0x04 &&
                                    boss_current_hp() > 0x00 && prev(boss_current_hp()) == 0x00
                                )
                            )
)

// =========================================
//              Time Attacks              
// =========================================

function achiev_time_attack(title, boss_name, target_time_string, boss_id, target_time_frames, points) {
    achievement(title, format("Beat {0} in Time Attack in under {1}.", boss_name, target_time_string), points,
                trigger =   game_state() != GS_SAVE_LOAD &&
                            game_mode() == TIME_ATTACK &&
                            once(stage_id() == boss_id && player_teleport_start() == 0x01 && prev(player_teleport_start()) == 0x00) &&
                            stage_id() == boss_id &&
                            time_attack_timer() <= target_time_frames &&
                            trigger_when(player_teleport_end() == 0x01 && prev(player_teleport_end()) == 0x00) &&
                            never(time_attack_replay() == 0x05) &&
                            never(music_id() == BGM_NAVIGATIONAL_MENUS) &&
                            never(music_id() == BGM_TITLE_SCREEN)
    )
}

achiev_time_attack("Close Shave", "Blade Man", "02:05:00", STAGE_BLADE_MAN, 7500, 10)
achiev_time_attack("Sewer Surfing", "Pump Man", "02:10:00", STAGE_PUMP_MAN, 7800, 10)
achiev_time_attack("Desert Racing", "Commando Man", "01:55:00", STAGE_COMMANDO_MAN, 6900, 10)
achiev_time_attack("Slip 'N Slide", "Chill Man", "02:10:00", STAGE_CHILL_MAN, 7800, 10)
achiev_time_attack("Completing the Circuit", "Sheep Man", "02:50:00", STAGE_SHEEP_MAN, 10200, 10)
achiev_time_attack("Charging the Mound", "Strike Man", "02:20:00", STAGE_STRIKE_MAN, 8400, 10)
achiev_time_attack("Breaking Speed Limits", "Nitro Man", "02:25:00", STAGE_NITRO_MAN, 8700, 10)
achiev_time_attack("Bringing the Heat", "Solar Man", "02:10:00", STAGE_SOLAR_MAN, 7800, 10)
achiev_time_attack("Blast from the Past", "Wily Castle 1", "03:40:00", STAGE_WILY_CASTLE_1, 13200, 10)
achiev_time_attack("Heavy Machinery", "Wily Castle 2", "02:45:00", STAGE_WILY_CASTLE_2, 9900, 10)
achiev_time_attack("The Long Climb", "Wily Castle 3", "03:10:00", STAGE_WILY_CASTLE_3, 11400, 10)
// achiev_time_attack("Boss Rush", "Wily Castle 4", "04:30:00", STAGE_WILY_CASTLE_4, 16200, 10) ## Since you use teleports mid-level this one didn't work properly with this function ##
achiev_time_attack("Dr. Wily... in Space!", "Wily Castle 5", "01:45:00", STAGE_WILY_CASTLE_5, 6300, 10)
achiev_time_attack("Escape from Wily's Castle", "Special Stage 1", "02:35:00", STAGE_SPECIAL_1, 9300, 10)
achiev_time_attack("Mega Man Killer", "Special Stage 2", "02:40:00", STAGE_SPECIAL_2, 9600, 10)


achievement("Boss Rush", "Beat Wily Castle 4 in Time Attack in under 04:30:00.", 10,
            trigger =       game_state() != GS_SAVE_LOAD &&
                            game_mode() == TIME_ATTACK &&
                            once(stage_id() == STAGE_WILY_CASTLE_4 && player_teleport_start() == 0x01 && prev(player_teleport_start()) == 0x00) &&
                            stage_id() == STAGE_WILY_CASTLE_4 &&
                            time_attack_timer() <= 16200 &&
                            trigger_when(prior(music_id()) == BGM_BOSS_BATTLE_WILY_MACHINE && music_id() == 0xffff && player_teleport_end() == 0x01 && prev(player_teleport_end()) == 0x00) &&
                            never(time_attack_replay() == 0x05) &&
                            never(music_id() == BGM_NAVIGATIONAL_MENUS) &&
                            never(music_id() == BGM_TITLE_SCREEN)
)


// =========================================
//             Leaderboards              
// =========================================

function leaderboard_ta(title, description, boss_id) {
    leaderboard(title, description,
                start =     game_state() != GS_SAVE_LOAD &&
                            game_mode() == TIME_ATTACK &&
                            time_attack_replay() != 0x05 &&
                            stage_id() == boss_id &&
                            player_teleport_end() == 0x01 && prev(player_teleport_end()) == 0x00,
                cancel =    always_false(),
                submit =    always_true(),
                value =     time_attack_timer(),
                format =    "FRAMES", lower_is_better=true
    )    
}

leaderboard_ta("Time Attack - Blade Man", "Beat Blade Man in Time Attack as quickly as possible!", STAGE_BLADE_MAN)
leaderboard_ta("Time Attack - Pump Man", "Beat Pump Man in Time Attack as quickly as possible!", STAGE_PUMP_MAN)
leaderboard_ta("Time Attack - Commando Man", "Beat Commando Man in Time Attack as quickly as possible!", STAGE_COMMANDO_MAN)
leaderboard_ta("Time Attack - Chill Man", "Beat Chill Man in Time Attack as quickly as possible!", STAGE_CHILL_MAN)
leaderboard_ta("Time Attack - Sheep Man", "Beat Sheep Man in Time Attack as quickly as possible!", STAGE_SHEEP_MAN)
leaderboard_ta("Time Attack - Strike Man", "Beat Strike Man in Time Attack as quickly as possible!", STAGE_STRIKE_MAN)
leaderboard_ta("Time Attack - Nitro Man", "Beat Nitro Man in Time Attack as quickly as possible!", STAGE_NITRO_MAN)
leaderboard_ta("Time Attack - Solar Man", "Beat Solar Man in Time Attack as quickly as possible!", STAGE_SOLAR_MAN)
leaderboard_ta("Time Attack - Wily Castle 1", "Beat Wily Castle 1 in Time Attack as quickly as possible!", STAGE_WILY_CASTLE_1)
leaderboard_ta("Time Attack - Wily Castle 2", "Beat Wily Castle 2 in Time Attack as quickly as possible!", STAGE_WILY_CASTLE_2)
leaderboard_ta("Time Attack - Wily Castle 3", "Beat Wily Castle 3 in Time Attack as quickly as possible!", STAGE_WILY_CASTLE_3)
// leaderboard_ta("Time Attack - Wily Castle 4", "Beat Wily Castle 4 in Time Attack as quickly as possible!", STAGE_WILY_CASTLE_4) ## Since you use teleports mid-level this one didn't work properly with this function ##
leaderboard_ta("Time Attack - Wily Castle 5", "Beat Wily Castle 5 in Time Attack as quickly as possible!", STAGE_WILY_CASTLE_5)
leaderboard_ta("Time Attack - Special Stage 1", "Beat Special Stage 1 in Time Attack as quickly as possible!", STAGE_SPECIAL_1)
leaderboard_ta("Time Attack - Special Stage 2", "Beat Special Stage 2 in Time Attack as quickly as possible!", STAGE_SPECIAL_2)
leaderboard_ta("Time Attack - Special Stage 3", "Beat Special Stage 3 in Time Attack as quickly as possible!", STAGE_SPECIAL_3)

leaderboard("Time Attack - Wily Castle 4", "Beat Wily Castle 4 in Time Attack as quickly as possible!",
                start =     game_state() != GS_SAVE_LOAD &&
                            game_mode() == TIME_ATTACK &&
                            time_attack_replay() != 0x05 &&
                            stage_id() == STAGE_WILY_CASTLE_4 &&
                            (prior(music_id()) == BGM_BOSS_BATTLE_WILY_MACHINE && music_id() == 0xffff && player_teleport_end() == 0x01 && prev(player_teleport_end()) == 0x00),
                cancel = always_false(),
                submit = always_true(),
                value = time_attack_timer(),
                format = "FRAMES", lower_is_better=true)