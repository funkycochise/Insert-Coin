#!/bin/bash
source ./folders/functions.sh
dir=$atari

resh=$(exist "Gauntlet (rev 14).mra")
resv=$(exist "Centipede (Rev 4).mra")
if  [ "$resh" == "1" ] || [ "$resv" == "1" ]; then

   add "$dir" "V" "Breakout (TTL).mra" "_Breakout"
   add "$dir" "V" "Centipede (Rev 4).mra" "_Centipede"
   add "$dir" "V" "Kangaroo.mra" "_Kangaroo" "" "ACT"
   add "$dir" "V" "Millipede.mra" "_Millipede"
   add "$dir" "V" "Super Breakout (Rev 04).mra" "_Super Breakout"
   add "$dir" "V" "Super Xevious.mra" "_Xevious"
   add "$dir" "V" "Toobin.mra" "_Toobin" "" "ACT"
   add "$dir" "V" "Tron.mra" "_Tron"
   add "$dir" "V" "Xevious.mra" "_Xevious" "" "STG"
   add_rep "$dir" "V" "_Tetris (Atari)"  "" "" "PUZ"

   #add "$dir" "H" "Marble Madness (set 4).mra" "_Marble Madness"
   add "$dir" "H" "Asteroids Deluxe (v3 green).mra" "_Asteroids Deluxe" "" "STG"
   add "$dir" "H" "Asteroids Deluxe (v3 orange).mra" "_Asteroids Deluxe" "" "STG"
   add "$dir" "H" "Asteroids.mra" "_Asteroid" "" "ACT"
   add "$dir" "H" "Badlands.mra" "_Badlands" "" "ACT"
   add "$dir" "H" "Batman.mra" "_Batman" "" "ACT"
   add "$dir" "H" "Battle Zone rev 2.mra" "_Battle Zone"
   add "$dir" "H" "Black Widow.mra" "_Black Widow"
   add "$dir" "H" "Blasteroids.mra" "_Blasteroids" "" "STG"
   add "$dir" "H" "Canyon Bomber.mra" "_Canyon Bomber"
   add "$dir" "H" "Cloak & Dagger (rev 5).mra" "_Cloak & Dagger" "" "ACT"
   add "$dir" "H" "Crystal Castles.mra" "_Crystal Castles"
   add "$dir" "H" "Discs of Tron.mra" "_Disc of Tron"
   add "$dir" "H" "Dominos.mra" "_Dominos"
   add "$dir" "H" "Empire Strikes Back.mra" "_Empire Strikes Back" 
   add "$dir" "H" "Escape from the Planet of the Robot Monsters (set 1).mra" "_Escape from the Planet of the Robot Monsters" "" "ACT"
   add "$dir" "H" "Food Fight (Rev 3).mra" "_Food Fight" "" "ACT"
   add "$dir" "H" "Gauntlet (rev 14).mra" "_Gauntlet" "" "ACT"
   add "$dir" "H" "Gauntlet II.mra" "_Gauntlet II" "" "ACT"
   add "$dir" "H" "Gravitar (Ver 3).mra" "_Gravitar"
   add "$dir" "H" "Hard Drivin' (Cockpit, rev 7).mra" "_Hard Drivin'" "" "RAC"
   add "$dir" "H" "Klax.mra" "_Klax" "" "PUZ"
   add "$dir" "H" "Lunar Battle (Prototype).mra" "_Lunar Battle"
   add "$dir" "H" "Lunar Lander.mra" "_Lunar Lander"
   add "$dir" "H" "Major Havoc.mra" "_Major Havoc" "" "ACT"
   add "$dir" "H" "Marble Madness II (prototype).mra" "_Marble Madness II"
   add "$dir" "H" "Missile Command (rev 3).mra" "_Missile_Command" "" "ACT"
   add "$dir" "H" "Pit Fighter (rev 9).mra" "_Pit Fighter" "" "VSF"
   add "$dir" "H" "Race Drivin' (Cockpit, rev 5).mra" "_Race Drivin'" "" "RAC"
   add "$dir" "H" "Rampart.mra" "_Rampart" "" ""
   add "$dir" "H" "Red Baron.mra" "_Red Baron"
   add "$dir" "H" "Return of the Jedi.mra" "_Return of the Jedi" "" "STG"
   add "$dir" "H" "S.T.U.N. Runner.mra" "_S.T.U.N. Runner" "" "RAC"
   add "$dir" "H" "Space Race [TTL].mra" "_Space Race"
   add "$dir" "H" "Sprint 1.mra" "_Sprint 1" "" "SPO"
   add "$dir" "H" "Sprint 2.mra" "_Sprint 2" "" "SPO"
   add "$dir" "H" "Star Wars (Rev 2).mra" "_Star Wars" 
   add "$dir" "H" "Subs.mra" "_Subs"
   add "$dir" "H" "Tempest.mra" "_Tempest" "" "ACT"
   add "$dir" "H" "Vindicators Part II (rev 3).mra" "_Vindicators part II"
   add "$dir" "H" "Xybots.mra" "_Xybots" "" ""
   add "$dir" "V" "Hydra.mra" "_Hydra" "" ""

   dot
fi