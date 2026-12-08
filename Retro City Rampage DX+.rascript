// Retro City Rampage DX+
// #ID = 34735

// Generic Stuff

function in_game() => dword_be(0x3D75B8)
function demo_check() => dword_be(0x3D75C0)
function settings_game_version() => dword_be(0x3D75D4)
function settings_graphics_mode() => dword_be(0x3D75D8)
function cheat_check() => dword_be(0x3D75E8)
function achievements_pointer() => dword_be(0x3D76D0)
function nolan_arcade_game() => dword_be(0x3E6FA0)
function nolan_arcade_game_state() => dword_be(0x3E6FA4)
function nolan_arcade_complementary_game_state() => dword_be(0x3E6FAC)
function game_mode() => dword_be(0x3E71F8)
function free_roam_character() => dword_be(0x3E71FC)
function main_menu_check() => byte(0x3E7547)
function current_arcade_challenge() => word_be(0x3E758A)
function data_pointer() => dword_be(0x3E775C)
function cabbie_passangers_delivered() => dword_be(0x3FFA54)
function player_hp() => byte(0x405ED7)
function menu_indicator() => dword_be(0x430408)
function arcade_challenge_state() => byte(0x3E755B)
function timer_in_game() => dword_be(0x3E3AA0)

// Pointer Data

function game_achievements_ptr() => dword_be((dword_be(0x3D76D0) & 0x1FFFFFFF) + 0x50)

function game_achievements_you_broke_the_law() => dword_be(game_achievements_ptr() + 0x00)
function game_achievements_broken_chain() => dword_be(game_achievements_ptr() + 0x04)
function game_achievements_feeling_groggy() => dword_be(game_achievements_ptr() + 0x08)
function game_achievements_pixel_me_rollin() => dword_be(game_achievements_ptr() + 0x0c)
function game_achievements_killabunga() => dword_be(game_achievements_ptr() + 0x10)
function game_achievements_the_cosplayer() => dword_be(game_achievements_ptr() + 0x14)
function game_achievements_8_blow() => dword_be(game_achievements_ptr() + 0x18)
function game_achievements_rocky_road_tire_crunch() => dword_be(game_achievements_ptr() + 0x1c)
function game_achievements_8_bit_overflow() => dword_be(game_achievements_ptr() + 0x20)
function game_achievements_big_money() => dword_be(game_achievements_ptr() + 0x24)
function game_achievements_eco_friendly_fire() => dword_be(game_achievements_ptr() + 0x28)
function game_achievements_bike_bounce() => dword_be(game_achievements_ptr() + 0x2c)
function game_achievements_three_flings() => dword_be(game_achievements_ptr() + 0x30)
function game_achievements_dance_player_dance() => dword_be(game_achievements_ptr() + 0x34)
function game_achievements_master_of_your_domain() => dword_be(game_achievements_ptr() + 0x38)
function game_achievements_daily_grind() => dword_be(game_achievements_ptr() + 0x3c)
function game_achievements_death_cam_no_death() => dword_be(game_achievements_ptr() + 0x40)
function game_achievements_tool_time() => dword_be(game_achievements_ptr() + 0x44)
function game_achievements_super_turbo_beat_down() => dword_be(game_achievements_ptr() + 0x48)
function game_achievements_a_winner_is_you() => dword_be(game_achievements_ptr() + 0x4c)

function game_story_flags_ptr() => (dword_be(0x3E775C) & 0x1FFFFFFF)

function game_story_dark_bank_heist() => byte(game_story_flags_ptr() + 0x07)
function game_story_contraband_commando() => byte(game_story_flags_ptr() + 0x08)
function game_story_major_lee_in_need_of_help() => byte(game_story_flags_ptr() + 0x09)
function game_story_real_go_go_busters() => byte(game_story_flags_ptr() + 0x0b)
function game_story_groggbrush_the_pyro_te() => byte(game_story_flags_ptr() + 0x0c)
function game_story_saved_by_the_bubble_gum() => byte(game_story_flags_ptr() + 0x0f)
function game_story_biff_pow_holy_cow() => byte(game_story_flags_ptr() + 0x10)
function game_story_doc_chocs_magic_clocks() => byte(game_story_flags_ptr() + 0x11)
function game_story_rampage_retaliation() => byte(game_story_flags_ptr() + 0x12)
function game_story_pinch_my_ride() => byte(game_story_flags_ptr() + 0x13)
function game_story_dont_blow() => byte(game_story_flags_ptr() + 0x14)
function game_story_bugeye_the_bike_bandit() => byte(game_story_flags_ptr() + 0x15)
function game_story_five_finger_rival() => byte(game_story_flags_ptr() + 0x16)
function game_story_the_guest_star() => byte(game_story_flags_ptr() + 0x17)
function game_story_the_great_gamedini() => byte(game_story_flags_ptr() + 0x18)
function game_story_stomp_lessons() => byte(game_story_flags_ptr() + 0x1a)
function game_story_tow_job() => byte(game_story_flags_ptr() + 0x1b)
function game_story_land_of_opportunity() => byte(game_story_flags_ptr() + 0x1c)
function game_story_sweat_bomber() => byte(game_story_flags_ptr() + 0x1d)
function game_story_death_castle_of_doom() => byte(game_story_flags_ptr() + 0x1f)
function game_story_the_future() => byte(game_story_flags_ptr() + 0x20)


function game_stats_ptr() => (dword_be(0x3E775C) & 0x1FFFFFFF)

function game_stats_total_time() => dword_be(game_stats_ptr() + 0x1c8)

function game_arcade_story_tap_dat_as5_time() => dword_be(game_stats_ptr() + 0x380)
function game_arcade_story_throw_out_yer_dead_time() => dword_be(game_stats_ptr() + 0x384)
function game_arcade_story_smut_peddler_time() => dword_be(game_stats_ptr() + 0x388)
function game_arcade_story_destruction_big_rally_time() => dword_be(game_stats_ptr() + 0x38c)
function game_arcade_story_contraband_basement_l2_time() => dword_be(game_stats_ptr() + 0x390)
function game_arcade_story_hit_88_pedestrians_time() => dword_be(game_stats_ptr() + 0x394)
function game_arcade_story_nitro_club_street_racer_time() => dword_be(game_stats_ptr() + 0x398)
function game_arcade_story_dam_kablam_time() => dword_be(game_stats_ptr() + 0x39c)
function game_arcade_story_trash_crunch_time() => dword_be(game_stats_ptr() + 0x3a0)
function game_arcade_story_sweat_time_time() => dword_be(game_stats_ptr() + 0x3a4)
function game_arcade_story_blast_a_maze_time() => dword_be(game_stats_ptr() + 0x3a8)
function game_arcade_story_death_cam_vhs_time() => dword_be(game_stats_ptr() + 0x3ac)

function game_spree_armed_invincible_score() => dword_be(game_stats_ptr() + 0x3b0)
function game_spree_toast_of_the_town_score() => dword_be(game_stats_ptr() + 0x3b4)
function game_spree_speed_kills_shoe_up_score() => dword_be(game_stats_ptr() + 0x3b8)
function game_spree_rocket_launch_time_time() => dword_be(game_stats_ptr() + 0x3bc)
function game_spree_reapin_it_real_score() => dword_be(game_stats_ptr() + 0x3c0)
function game_spree_nice_n_clawed_score() => dword_be(game_stats_ptr() + 0x3c4)
function game_spree_drop_em_like_flies_score() => dword_be(game_stats_ptr() + 0x3c8)
function game_spree_tipsy_toadstool_trippin_score() => dword_be(game_stats_ptr() + 0x3cc)
function game_spree_hawaii_dui_score() => dword_be(game_stats_ptr() + 0x3d0)
function game_spree_masked_massacre_score() => dword_be(game_stats_ptr() + 0x3d4)
function game_spree_tank_it_2_the_max_score() => dword_be(game_stats_ptr() + 0x3d8)
function game_spree_flatten_50_in_50_time() => dword_be(game_stats_ptr() + 0x3dc)
function game_spree_sweat_their_rides_score() => dword_be(game_stats_ptr() + 0x3e0)
function game_spree_rocketproof_rampage_score() => dword_be(game_stats_ptr() + 0x3e4)

function game_second_rate_baseball_bash_score() => dword_be(game_stats_ptr() + 0x3e8)
function game_second_rate_batons_of_fun_score() => dword_be(game_stats_ptr() + 0x3ec)
function game_second_rate_shrub_slasher_101_score() => dword_be(game_stats_ptr() + 0x3f0)
function game_second_rate_fore_heads_off_score() => dword_be(game_stats_ptr() + 0x3f4)
function game_second_rate_redazz_score() => dword_be(game_stats_ptr() + 0x3f8)
function game_second_rate_diggin_graves_score() => dword_be(game_stats_ptr() + 0x3fc)
function game_second_rate_wet_willy_score() => dword_be(game_stats_ptr() + 0x400)
function game_second_rate_ill_mariachi_score() => dword_be(game_stats_ptr() + 0x404)
function game_second_rate_slice_of_scythe_score() => dword_be(game_stats_ptr() + 0x408)
function game_second_rate_biffarang_gang_slaying_score() => dword_be(game_stats_ptr() + 0x40c)
function game_second_rate_pistol_packing_pixel_peril_score() => dword_be(game_stats_ptr() + 0x410)
function game_second_rate_submachine_gun_fun_score() => dword_be(game_stats_ptr() + 0x414)
function game_second_rate_spread_shot_knock_a_block_score() => dword_be(game_stats_ptr() + 0x418)
function game_second_rate_lightgun_death_zap_score() => dword_be(game_stats_ptr() + 0x41c)
function game_second_rate_ion_tapper_as5_score() => dword_be(game_stats_ptr() + 0x420)
function game_second_rate_fire_breathing_agony_score() => dword_be(game_stats_ptr() + 0x424)
function game_second_rate_grenade_parade_score() => dword_be(game_stats_ptr() + 0x428)
function game_second_rate_pick_a_fight_with_dynamite_score() => dword_be(game_stats_ptr() + 0x42c)
function game_second_scramm_ive_got_grogotovs_score() => dword_be(game_stats_ptr() + 0x430)
function game_second_rate_drop_the_bomb_score() => dword_be(game_stats_ptr() + 0x434)
function game_second_rate_bionic_appendage_score() => dword_be(game_stats_ptr() + 0x438)
function game_second_rate_unprotected_rocketeering_score() => dword_be(game_stats_ptr() + 0x43c)
function game_second_sweat_to_the_max_score() => dword_be(game_stats_ptr() + 0x440)

// =========================================
//                Progression              
// =========================================

function achiev_complete_mission(title, mission_name, mission_id, final_step, last_step, points) {
    achievement(title, format("Clear every stage from the chapter \"{0}\".", mission_name), points, type = "progression",
                trigger =   demo_check() == 0x00 &&
                            game_mode() == 0x00 &&
                            cheat_check() == 0x01 &&
                            game_stats_total_time() != 0x00 &&
                            mission_id == final_step && prev(mission_id) == last_step
    )
}

achiev_complete_mission("Jester's Privilege", "The Dark Bank Heist", game_story_dark_bank_heist(), 0x03, 0x02, 5)
achiev_complete_mission("A Not So Virtuous Mission", "The Contraband Commando", game_story_contraband_commando(), 0x05, 0x04, 5)
achiev_complete_mission("The Future Is Now, Old Man!", "Doc Choc's Magic Clocks", game_story_doc_chocs_magic_clocks(), 0x01, 0x00, 3)
achiev_complete_mission("Rad Way", "Bugeye The Bike Bandit", game_story_bugeye_the_bike_bandit(), 0x02, 0x01, 3)
achiev_complete_mission("A.P.E. Escape", "Five Finger Rival", game_story_five_finger_rival(), 0x01, 0x00, 3)
achiev_complete_mission("The Wizard", "The Great Gamedini", game_story_the_great_gamedini(), 0x02, 0x01, 3)
achiev_complete_mission("Thursday the 12th", "Pinch My Ride", game_story_pinch_my_ride(), 0x02, 0x01, 5)
achiev_complete_mission("Gangs-Tanooki", "The Guest Star", game_story_the_guest_star(), 0x01, 0x00, 3)
achiev_complete_mission("Biffman: Return of the Jester", "BIFF! POW! HOLY COW!", game_story_biff_pow_holy_cow(), 0x06, 0x05, 10)
achiev_complete_mission("Mr. Destructoid's Wild Ride", "Don't Blow", game_story_dont_blow(), 0x02, 0x01, 5)
achiev_complete_mission("A Hop, Skip and a Stomp!", "Stomp Lessons", game_story_stomp_lessons(), 0x01, 0x00, 4)
achiev_complete_mission("Shopping Spree", "Land of Opportunity", game_story_land_of_opportunity(), 0x03, 0x02, 10)
achiev_complete_mission("The Adventure of Player", "Groggbrush The Pyro T.E.", game_story_groggbrush_the_pyro_te(), 0x02, 0x01, 4)
achiev_complete_mission("Cold Tea", "Saved By The Bubble Gum", game_story_saved_by_the_bubble_gum(), 0x04, 0x03, 5)
achiev_complete_mission("Who You Gonna Call?", "The Real Go-Go Busters", game_story_real_go_go_busters(), 0x04, 0x03, 5)
achiev_complete_mission("Learning to Fart", "Sweat Bomber", game_story_sweat_bomber(), 0x03, 0x02, 5)
achiev_complete_mission("Over the Road Racing", "Tow Job", game_story_tow_job(), 0x01, 0x00, 3)
achiev_complete_mission("The Future of Law Enforcement", "Major Lee in Need of Help", game_story_major_lee_in_need_of_help(), 0x01, 0x00, 3)
achiev_complete_mission("Total Carnage! I Love It!", "Rampage Retaliation", game_story_rampage_retaliation(), 0x03, 0x02, 10)
achiev_complete_mission("Master of the Universe", "Death Castle of Doom", game_story_death_castle_of_doom(), 0x05, 0x04, 10)

achievement("Back from the Future", "Clear every stage from the chapter \"The Future\".", 25, type = "win_condition",
            trigger =       demo_check() == 0x00 &&
                            game_mode() == 0x00 &&
                            cheat_check() == 0x01 &&
                            game_stats_total_time() != 0x00 &&
                            game_story_the_future() == 0x03 && prev(game_story_the_future()) == 0x02
)


// =========================================
//              Arcade Challenges              
// =========================================

function achiev_complete_arcade_challenge(title, arcade_game_name, arcade_game_id, arcade_game_score, target_score, points) {
    achievement(title, format("Achieve a Gold Medal in the Arcade Challenge \"{0}\".", arcade_game_name), points,
                trigger =   demo_check() == 0x00 &&
                            cheat_check() == 0x01 &&
                            game_stats_total_time() != 0x00 &&
                            current_arcade_challenge() == arcade_game_id &&
                            arcade_game_score != prev(arcade_game_score) &&
                            arcade_game_score >= target_score
    )
}

achiev_complete_arcade_challenge("Hole in One", "Fore! Heads Off!", 0x1b03, game_second_rate_fore_heads_off_score(), 700, 5)
achiev_complete_arcade_challenge("Spank 'Em All", "Reddazz", 0x1b04, game_second_rate_redazz_score(), 500, 5)
achiev_complete_arcade_challenge("Shovel Knight", "Diggin' Graves", 0x1b05, game_second_rate_diggin_graves_score(), 600, 5)
achiev_complete_arcade_challenge("City Cleanup", "Wet Willy", 0x1b06, game_second_rate_wet_willy_score(), 400, 5)
achiev_complete_arcade_challenge("Mad Musician", "Ill Mariachi", 0x1b07, game_second_rate_ill_mariachi_score(), 500, 5)
achiev_complete_arcade_challenge("Scythe to Meet You", "A Slice of Scythe", 0x1b08, game_second_rate_slice_of_scythe_score(), 750, 5)
achiev_complete_arcade_challenge("What Goes Around, Comes Around", "Biffarang Gang Slaying", 0x1b09, game_second_rate_biffarang_gang_slaying_score(), 750, 5)
achiev_complete_arcade_challenge("Peashooter Expert", "Pistol Packing Pixel Peril", 0x1b0a, game_second_rate_pistol_packing_pixel_peril_score(), 1500, 5)
achiev_complete_arcade_challenge("Spray n' Pray", "Submachine Gun Fun", 0x1b0b, game_second_rate_submachine_gun_fun_score(), 2000, 5)
achiev_complete_arcade_challenge("Ol' Reliable", "Spread Shot Knock-A-Block", 0x1b0c, game_second_rate_spread_shot_knock_a_block_score(), 1000, 5)
achiev_complete_arcade_challenge("Duck Hunting", "Lightgun Death Zap", 0x1b0d, game_second_rate_lightgun_death_zap_score(), 15000, 5)
achiev_complete_arcade_challenge("Ectoplasm Containment", "Ion Tapper AS5", 0x1b0e, game_second_rate_ion_tapper_as5_score(), 6000, 5)
achiev_complete_arcade_challenge("Burn It All Down", "Fire Breathing Agony", 0x1b0f, game_second_rate_fire_breathing_agony_score(), 300, 5)
achiev_complete_arcade_challenge("Professional Juggler", "Grenade Parade", 0x1b10, game_second_rate_grenade_parade_score(), 4750, 5)
achiev_complete_arcade_challenge("Gold Rush", "Pick a Fight With Dynamite", 0x1b11, game_second_rate_pick_a_fight_with_dynamite_score(), 600, 5)
achiev_complete_arcade_challenge("Yo Ho Ho and a Bottle Of Boom", "Scramm! I've Got Grogotovs!", 0x1b12, game_second_scramm_ive_got_grogotovs_score(), 400, 5)
achiev_complete_arcade_challenge("Bomberman", "Drop The Bomb", 0x1b13, game_second_rate_drop_the_bomb_score(), 600, 5)
achiev_complete_arcade_challenge("Going Commando", "Bionic Appendage Arsenal", 0x1b14, game_second_rate_bionic_appendage_score(), 250, 5)
achiev_complete_arcade_challenge("M-M-M-MONSTER KILL", "Unprotected Rocketeering", 0x1b15, game_second_rate_unprotected_rocketeering_score(), 5000, 5)
achiev_complete_arcade_challenge("Gassy Destruction", "Sweat To The Max", 0x1b16, game_second_sweat_to_the_max_score(), 350, 5)


function achiev_complete_arcade_time_attacks(title, target_time, arcade_game_name, arcade_game_id, arcade_game_score, target_score, points) {
    achievement(title, format("Beat the target time of {0} for the Arcade Challenge \"{1}\".", target_time, arcade_game_name), points,
                trigger =   demo_check() == 0x00 &&
                            cheat_check() == 0x01 &&
                            game_stats_total_time() != 0x00 &&
                            current_arcade_challenge() == arcade_game_id &&
                            arcade_game_score != prev(arcade_game_score) &&
                            arcade_game_score != 0x00 &&
                            arcade_game_score <= target_score
    )
}

achiev_complete_arcade_time_attacks("Barrels o' Fun", "0:17.00", "Tap 'dat AS5", 0x0502, game_arcade_story_tap_dat_as5_time(), 1020, 10)
achiev_complete_arcade_time_attacks("The Body Snatcher", "1:00.00", "Throw Out Yer Dead", 0x0501, game_arcade_story_throw_out_yer_dead_time(), 3600, 10)
achiev_complete_arcade_time_attacks("Amazing Paperboy Delivers!", "0:28.00", "Smut Peddler", 0x0f01, game_arcade_story_smut_peddler_time(), 1680, 10)
achiev_complete_arcade_time_attacks("Driving Backwards Won't Make You Faster", "1:45.00", "Destruction Big Rally", 0x1500, game_arcade_story_destruction_big_rally_time(), 6300, 10)
achiev_complete_arcade_time_attacks("GO CONTRA!", "0:11.00", "Contraband Basement L2", 0x0204, game_arcade_story_contraband_basement_l2_time(), 660, 5)
achiev_complete_arcade_time_attacks("1.21 Gigawatts", "1:00.00", "Hit 88 Pedestrians for POWER!", 0x0b00, game_arcade_story_hit_88_pedestrians_time(), 3600, 10)
// achiev_complete_arcade_time_attacks("Winning Is Winning", "1:20.00", "Nitro Club Street Racer", 0x1800, game_arcade_story_nitro_club_street_racer_time(), 4800, 5) // This needed a rewrite due to an actual game bug (not a logic problem) reported through the ticket 108586
achiev_complete_arcade_time_attacks("Turtle Power", "1:35.00", "Dam Kablam!", 0x0401, game_arcade_story_dam_kablam_time(), 5700, 10)
achiev_complete_arcade_time_attacks("Cleaning the Hood", "1:55.00", "Trash Crunch", 0x0402, game_arcade_story_trash_crunch_time(), 6900, 10)
achiev_complete_arcade_time_attacks("Combustion Engine", "1:40.00", "Sweat Time!", 0x1701, game_arcade_story_sweat_time_time(), 6000, 10)
achiev_complete_arcade_time_attacks("Remember, Don't Shoot Food!", "1:50.00", "Blast! A Maze!", 0x1901, game_arcade_story_blast_a_maze_time(), 6600, 10)
achiev_complete_arcade_time_attacks("Video Killed the Radio Star", "5:00.00", "Death Cam VHS", 0x0c01, game_arcade_story_death_cam_vhs_time(), 18000, 10)

achievement("Winning Is Winning", "Beat the target time of 1:20.00 for the Arcade Challenge \"Nitro Club Street Racer\".", 5,
            trigger =       demo_check() == 0x00 &&
                            cheat_check() == 0x01 &&
                            game_stats_total_time() != 0x00 &&
                            current_arcade_challenge() == 0x1800 &&
                            prior(timer_in_game()) <= 4800 &&
                            arcade_challenge_state() == 0x03 && prev(arcade_challenge_state()) != 0x03
)

// =========================================
//                Leaderboards              
// =========================================

function leaderboard_score(arcade_game_name, arcade_game_id, arcade_game_score) {
    leaderboard(format("{0} - Score Attack", arcade_game_name), format("Highest score achieved while playing \"{0}\".", arcade_game_name), 
            start = demo_check() == 0x00 &&
                    cheat_check() == 0x01 &&
                    game_stats_total_time() != 0x00 &&
                    current_arcade_challenge() == arcade_game_id &&
                    arcade_game_score != prev(arcade_game_score),
           cancel = always_false(),
           submit = always_true(),
           value = arcade_game_score,
           format = "VALUE", lower_is_better=false
    )
}

leaderboard_score("Armed & Invincible", 0x0001, game_spree_armed_invincible_score())
leaderboard_score("Toast of the Town!", 0x0002, game_spree_toast_of_the_town_score())
leaderboard_score("Speed Kills! Shoe Up!", 0x0004, game_spree_speed_kills_shoe_up_score())
leaderboard_score("Reapin' it Real!", 0x0005, game_spree_reapin_it_real_score())
leaderboard_score("Nice 'N Clawed!", 0x0006, game_spree_nice_n_clawed_score())
leaderboard_score("Drop 'em Like Flies!", 0x0007, game_spree_drop_em_like_flies_score())
leaderboard_score("Tipsy Toadstoll Trippin'", 0x0008, game_spree_tipsy_toadstool_trippin_score())
leaderboard_score("Hawaii D.U.I.", 0x0009, game_spree_hawaii_dui_score())
leaderboard_score("Masked Massacre", 0x000a, game_spree_masked_massacre_score())
leaderboard_score("Tank it 2 the MAX!", 0x000b, game_spree_tank_it_2_the_max_score())
leaderboard_score("Sweat Their Rides", 0x000d, game_spree_sweat_their_rides_score())
leaderboard_score("Rocketproof Rampage", 0x000e, game_spree_rocketproof_rampage_score())
leaderboard_score("Baseball Bash", 0x1b00, game_second_rate_baseball_bash_score())
leaderboard_score("Batons of Fun", 0x1b01, game_second_rate_batons_of_fun_score())
leaderboard_score("Shrub Slasher 101", 0x1b02, game_second_rate_shrub_slasher_101_score())
leaderboard_score("Fore! Heads Off!", 0x1b03, game_second_rate_fore_heads_off_score())
leaderboard_score("Reddazz", 0x1b04, game_second_rate_redazz_score())
leaderboard_score("Diggin' Graves", 0x1b05, game_second_rate_diggin_graves_score())
leaderboard_score("Wet Willy", 0x1b06, game_second_rate_wet_willy_score())
leaderboard_score("Ill Mariachi", 0x1b07, game_second_rate_ill_mariachi_score())
leaderboard_score("A Slice of Scythe", 0x1b08, game_second_rate_slice_of_scythe_score())
leaderboard_score("Biffarang Gang Slaying", 0x1b09, game_second_rate_biffarang_gang_slaying_score())
leaderboard_score("Pistol Packing Pixel Peril", 0x1b0a, game_second_rate_pistol_packing_pixel_peril_score())
leaderboard_score("Submachine Gun Fun", 0x1b0b, game_second_rate_submachine_gun_fun_score())
leaderboard_score("Spread Shot Knock-A-Block", 0x1b0c, game_second_rate_spread_shot_knock_a_block_score())
leaderboard_score("Lightgun Death Zap", 0x1b0d, game_second_rate_lightgun_death_zap_score())
leaderboard_score("Ion Tapper AS5", 0x1b0e, game_second_rate_ion_tapper_as5_score())
leaderboard_score("Fire Breathing Agony", 0x1b0f, game_second_rate_fire_breathing_agony_score())
leaderboard_score("Grenade Parade", 0x1b10, game_second_rate_grenade_parade_score())
leaderboard_score("Pick a Fight With Dynamite", 0x1b11, game_second_rate_pick_a_fight_with_dynamite_score())
leaderboard_score("Scramm! I've Got Grogotovs!", 0x1b12, game_second_scramm_ive_got_grogotovs_score())
leaderboard_score("Drop The Bomb", 0x1b13, game_second_rate_drop_the_bomb_score())
leaderboard_score("Bionic Appendage Arsenal", 0x1b14, game_second_rate_bionic_appendage_score())
leaderboard_score("Unprotected Rocketeering", 0x1b15, game_second_rate_unprotected_rocketeering_score())
leaderboard_score("Sweat To The Max", 0x1b16, game_second_sweat_to_the_max_score())


function leaderboard_time_higher_better(arcade_game_name, arcade_game_id, arcade_game_score) {
    leaderboard(format("{0} - Time Attack", arcade_game_name), format("Best accumulated time achieved while playing \"{0}\".", arcade_game_name), 
            start = demo_check() == 0x00 &&
                    cheat_check() == 0x01 &&
                    game_stats_total_time() != 0x00 &&
                    current_arcade_challenge() == arcade_game_id &&
                    arcade_game_score != prev(arcade_game_score),
           cancel = always_false(),
           submit = always_true(),
           value = arcade_game_score,
           format = "FRAMES", lower_is_better=false
    )
}

leaderboard_time_higher_better("Rocket Launch Time!", 0x0003, game_spree_rocket_launch_time_time())


function leaderboard_time_lower_better(arcade_game_name, arcade_game_id, arcade_game_score) {
    leaderboard(format("{0} - Time Attack", arcade_game_name), format("Best time achieved while playing \"{0}\".", arcade_game_name), 
            start = demo_check() == 0x00 &&
                    cheat_check() == 0x01 &&
                    game_stats_total_time() != 0x00 &&
                    current_arcade_challenge() == arcade_game_id &&
                    arcade_game_score != prev(arcade_game_score),
           cancel = always_false(),
           submit = always_true(),
           value = arcade_game_score,
           format = "FRAMES", lower_is_better=true
    )
}

leaderboard_time_lower_better("Flatten 50 in 50", 0x000c, game_spree_flatten_50_in_50_time())
leaderboard_time_lower_better("Tap 'dat AS5", 0x0502, game_arcade_story_tap_dat_as5_time())
leaderboard_time_lower_better("Throw Out Yer Dead", 0x0501, game_arcade_story_throw_out_yer_dead_time())
leaderboard_time_lower_better("Smut Peddler", 0x0f01, game_arcade_story_smut_peddler_time())
leaderboard_time_lower_better("Destruction Big Rally", 0x1500, game_arcade_story_destruction_big_rally_time())
leaderboard_time_lower_better("Contraband Basement L2", 0x0204, game_arcade_story_contraband_basement_l2_time())
leaderboard_time_lower_better("Hit 88 Pedestrians for POWER!", 0x0b00, game_arcade_story_hit_88_pedestrians_time())
// leaderboard_time_lower_better("Nitro Club Street Racer", 0x1800, game_arcade_story_nitro_club_street_racer_time()) // This needed a rewrite due to an actual game bug (not a logic problem) reported through the ticket 108586
leaderboard_time_lower_better("Dam Kablam!", 0x0401, game_arcade_story_dam_kablam_time())
leaderboard_time_lower_better("Trash Crunch", 0x0402, game_arcade_story_trash_crunch_time())
leaderboard_time_lower_better("Sweat Time!", 0x1701, game_arcade_story_sweat_time_time())
leaderboard_time_lower_better("Blast! A Maze!", 0x1901, game_arcade_story_blast_a_maze_time())
leaderboard_time_lower_better("Death Cam VHS", 0x0c01, game_arcade_story_death_cam_vhs_time())

leaderboard("Nitro Club Street Racer - Time Attack", "Best time achieved while playing \"Nitro Club Street Racer\".",
           start =          demo_check() == 0x00 &&
                            cheat_check() == 0x01 &&
                            game_stats_total_time() != 0x00 &&
                            current_arcade_challenge() == 0x1800 &&
                            arcade_challenge_state() == 0x03 && prev(arcade_challenge_state()) != 0x03,
           cancel =         always_false(),
           submit =         always_true(),
           value =          prior(timer_in_game()),
           format = "FRAMES", lower_is_better=true
)