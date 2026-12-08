// Smuggler's Run
// #ID = 21113

// Game Engine
function game_speed() => float(0x2C7AF0)
function game_gravity() => float(0x28DA80)

// Player Data
function ptr_main() => dword(0x285CC0)
function checkpoint_timer() => float(dword(dword(0x285CC0) + 0x20) + 0xD4)
function checkpoint_time_left() => float(dword(dword(0x285CC0) + 0x20) + 0xFC)
function race_finished_flag() => dword(dword(dword(0x285CC0) + 0x20) + 0x11C)
function checkpoints_left() => byte(dword(dword(0x285CC0) + 0x20) + 0x124)
function checkpoints_crossed() => byte(dword(dword(0x285CC0) + 0x20) + 0x125)
function race_position() => byte(dword(dword(0x285CC0) + 0x20) + 0x126)
function delivery_mission_finish_flag() => byte(dword(dword(0x285CC0) + 0x20) + 0x360)
function delivery_timer() => byte(dword(dword(0x285CC0) + 0x20) + 0x364)
function delivery_current_score() => byte(dword(dword(0x285CC0) + 0x20) + 0x368)
function deliveries_done() => byte(dword(dword(0x285CC0) + 0x20) + 0x370)
function goods_collected() => byte(0x285D70)

// Game Modes & Settings
function current_game_mode() => word(0x285F68)
    SMUGGLERS_MISSION = 0x006d
    CHECKPOINT_RACE = 0x7263
    CROOKS_N_SMUGGLERS = 0x7363
    LOOT_GRAB = 0x676c
    JOYRIDE = 0x6f6a

function current_map() => dword(0x286058)
    FOREST_MAP = 0x6e756f6d
    DESERT_MAP = 0x65736564 
    SNOW_MAP = 0x776f6e73

function current_car_selected() => byte(0x286148) 
function number_of_players() => byte(0x285FB8)
function number_of_ai_cars() => byte(0x286008)
function in_game_flag() => low4(0x2860F8)

function current_mission_tw() => low4(0x286288)
function current_mission_sm() => byte(0x28AF6C)

// Mission Scores
function mission_summary_time_left() => float(0x28AF48)
function mission_summary_score() => dword(0x28AF4C)
function mission_summary_final_score() => dword(0x28AF50)
function mission_summary_grade() => dword(0x28AF54)
function total_amount_of_missions() => dword(0x28AF68)

function mission_1_time_left() => dword(0x28AD28)
function mission_1_score() => dword(0x28AD2C)
function mission_1_grade() => dword(0x28AD34)
function mission_1_final_score() => dword(0x28AD30)

// Utility Function

function cheats_protection() {
    return(
            game_gravity() == -19.6 &&
            never(game_speed() != 1.0) 
    )
}

function run_start() {
    return(
            in_game_flag() == 0x01 && prev(in_game_flag()) == 0x00
    )
}

// =========================================
//               Turf Wars              
// =========================================

function achiev_crooks(title, mission_name, map_name, mission_id, points) {
    achievement(format("{0}", title), format("Win a round of Crooks N' Smugglers on \"{0}\".", mission_name), points,
                trigger =   once(run_start()) &&
                            current_game_mode() == CROOKS_N_SMUGGLERS && // Checkpoint Races
                            current_map() == map_name && // Current Area
                            current_mission_tw() == mission_id && // Current Mission Selected
                            goods_collected() == 0x05 && prev(goods_collected()) == 0x04 &&
                            cheats_protection() &&
                            never(in_game_flag() == 0x00)
    )
}

achiev_crooks("Funny Innuendo", "Faster, Faster, Faster!", FOREST_MAP, 1, 5)
achiev_crooks("Up and Down and All Around", "Up, Down, In, and Out!", FOREST_MAP, 2, 5)
achiev_crooks("Treaded for the Thrill", "Ribbed For Pleasure", FOREST_MAP, 3, 5)
achiev_crooks("Zip, Flip, Thanks for the Trip", "Wham, Bam, Thank You....", FOREST_MAP, 4, 5)
achiev_crooks("Punk Meadows", "Rock Gardens", DESERT_MAP, 1, 5)
achiev_crooks("Loud and Clear", "Drilling It Home", DESERT_MAP, 2, 5)
achiev_crooks("Feel the Pain", "Feeling The Pricks", DESERT_MAP, 3, 5)
achiev_crooks("Prepare for Trouble!", "Westside Rumble", DESERT_MAP, 4, 5)
achiev_crooks("Stealing the Spotlight", "A Smooth Entrance", SNOW_MAP, 1, 5)
achiev_crooks("Personal Preference", "Shaken Not Stirred", SNOW_MAP, 2, 5)
achiev_crooks("Cold Turmoil", "Chaos On Ice", SNOW_MAP, 3, 5)
achiev_crooks("Magnate Mania", "Mogul Madness", SNOW_MAP, 4, 5)


function achiev_lootgrab(title, mission_name, map_name, mission_id, points) {
    achievement(format("{0}", title), format("Win a round of Loot Grab on \"{0}\".", mission_name), points,
                trigger =   once(run_start()) && // You're in-game
                            current_game_mode() == LOOT_GRAB && // Checkpoint Races
                            current_map() == map_name && // Current Area
                            current_mission_tw() == mission_id && // Current Mission Selected
                            deliveries_done() == 0x12 && prev(deliveries_done()) == 0x11 &&
                            cheats_protection() &&
                            never(in_game_flag() == 0x00)
    )
}

achiev_lootgrab("Sidelines", "Sticky Fingers", FOREST_MAP, 1, 5)
achiev_lootgrab("Candy Grab", "Cookie Toss", FOREST_MAP, 2, 5)
achiev_lootgrab("Traffic Jam", "Rush Hour", FOREST_MAP, 3, 5)
achiev_lootgrab("Hail to the King, Baby!", "Hail To The King...", FOREST_MAP, 4, 5)
achiev_lootgrab("Hollow Lands", "Valley of Doom", DESERT_MAP, 1, 5)
achiev_lootgrab("Bash and Dash", "Smash And Crash", DESERT_MAP, 2, 5)
achiev_lootgrab("Playing by the Book", "Stealing, Lying, And Cheating", DESERT_MAP, 3, 5)
achiev_lootgrab("Apocalypse", "The Four Horsemen", DESERT_MAP, 4, 5)
achiev_lootgrab("Snow Rally", "Winter Sport", SNOW_MAP, 1, 5)
achiev_lootgrab("Disposable Trash", "Use 'em Or Lose Them", SNOW_MAP, 2, 5)
achiev_lootgrab("Ice Ice Baby", "Ice, Ice, And More Ice", SNOW_MAP, 3, 5)
achiev_lootgrab("Rocket That...", "Rocket This...", SNOW_MAP, 4, 5)


function achiev_checkpoint_races(title, mission_name, map_name, mission_id, points) {
    achievement(format("{0}", title), format("Finish in 1st place for the Checkpoint Race \"{0}\".", mission_name), points,
                trigger =   once(run_start()) && // You're in-game
                            current_game_mode() == CHECKPOINT_RACE && // Checkpoint Races
                            current_map() == map_name && // Current Area
                            current_mission_tw() == mission_id && // Current Mission Selected
                            race_position() == 0x01 && // First Place
                            race_finished_flag() == 0x01 && prev(race_finished_flag()) == 0x00 && // Race Finished
                            cheats_protection() &&
                            never(in_game_flag() == 0x00) 
    )
}

achiev_checkpoint_races("Dusty Trail", "Over Hill, Over Dale...", FOREST_MAP, 1, 3)
achiev_checkpoint_races("Spinning Right Round", "Round n' Round", FOREST_MAP, 2, 4)
achiev_checkpoint_races("Sick Reference", "Shake Rattle And Roll", FOREST_MAP, 3, 5)
achiev_checkpoint_races("City Tour", "Once Around The Park", FOREST_MAP, 4, 5)
achiev_checkpoint_races("Slow Ride", "Southern Comfort", DESERT_MAP, 1, 4)
achiev_checkpoint_races("Country Roads", "Round Trip", DESERT_MAP, 2, 5)
achiev_checkpoint_races("One-Way Thrill Tour", "Grand Tour", DESERT_MAP, 3, 5)
achiev_checkpoint_races("Big Finale", "Over And Out", DESERT_MAP, 4, 5)
achiev_checkpoint_races("Jolly Season", "Winter Wonderland", SNOW_MAP, 1, 3)
achiev_checkpoint_races("The Oregon Trail", "She'll Be Coming Around The Mountain", SNOW_MAP, 2, 4)
achiev_checkpoint_races("Bone Jarring Hills", "Slip Sliding Away", SNOW_MAP, 3, 5)
achiev_checkpoint_races("Hors D'Oeuvre", "Smorgasbord", SNOW_MAP, 4, 5)

// =========================================
//                Leaderboards              
// =========================================

function leaderboard_score(mission_name, mission_id) {
    leaderboard(format("{0} - High Score", mission_name), format("Best score achieved while playing the mission \"{0}\".", mission_name),
                start =     once(run_start()) &&
                            in_game_flag() == 0x01 &&
                            current_game_mode() == SMUGGLERS_MISSION &&
                            current_mission_sm() == mission_id &&
                            mission_summary_final_score() > 0 &&
                            mission_summary_final_score() != prev(mission_summary_final_score()) &&
                            cheats_protection() &&
                            never(in_game_flag() == 0x00),
                cancel =    always_false(),
                submit =    always_true(),
                value =     dword(0x28AF50),
                format =    "VALUE", lower_is_better=false
    )    
}

leaderboard_score("Initiation Rites", 0x00)
leaderboard_score("The Forgotten Few", 0x01)
leaderboard_score("Secrets and Lies", 0x02)
leaderboard_score("Breaking and Exiting", 0x03)
leaderboard_score("Duty Free", 0x04)
leaderboard_score("Race War", 0x05)
leaderboard_score("Goodies From Above", 0x06)
leaderboard_score("Lost and Found", 0x07)
leaderboard_score("The Way South", 0x08)
leaderboard_score("Counterfeit Women", 0x09)
leaderboard_score("DNA or DOA", 0x0A)
leaderboard_score("Radar Troubles", 0x0B)
leaderboard_score("Bait and Switch", 0x0C)
leaderboard_score("Packing Heat", 0x0D)
leaderboard_score("Government Issued", 0x0E)
leaderboard_score("Trafficking Offenses", 0x0F)
leaderboard_score("Miscellaneous Bits", 0x10)
leaderboard_score("Red or Dead", 0x11)
leaderboard_score("Hot Zone", 0x12)
leaderboard_score("Viva La Revolution", 0x13)
leaderboard_score("Selling your Soul", 0x14)
leaderboard_score("Don't Listen Now", 0x15)
leaderboard_score("Grab and Go", 0x16)
leaderboard_score("Christmas Bonus", 0x17)
leaderboard_score("Home Comforts", 0x18)
leaderboard_score("Santa's Little Hinderer", 0x19)
leaderboard_score("Enjoying The Craic", 0x1A)
leaderboard_score("Hunter Gatherer", 0x1B)
leaderboard_score("Frenchies Fried", 0x1C)
leaderboard_score("Immoral Minority", 0x1D)
leaderboard_score("Like Candy From a Baby", 0x1E)
leaderboard_score("Big Mistake", 0x1F)
leaderboard_score("Repo Man Blues", 0x20)
leaderboard_score("Cheaters Never Prosper", 0x21)