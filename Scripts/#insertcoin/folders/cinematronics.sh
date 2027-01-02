#!/bin/bash
source ./folders/functions.sh
dir=$cinematronics

resh=$(exist "Dragon's Lair.mra")
resv=$(exist "Space Ace.mra")
if [ "$resh" == "1" ] || [ "$resv" == "1" ]; then
   add "$dir" "H" "Boxing Bugs.mra" "_Boxing Bugs" "" "VEC"
   add "$dir" "H" "Cliff Hanger.mra" "_Cliff Hanger" "" ""
   add "$dir" "H" "Dragon's Lair II - Time Warp.mra" "_Dragon's Lair II - Time Warp" "" ""
   add "$dir" "H" "Dragon's Lair.mra" "_Dragon's Lair" "" ""
   add "$dir" "H" "Space Ace.mra" "_Space Ace" "" ""
   add "$dir" "H" "Super Don Quix-ote.mra" "_Super Don Quix-ote" "" ""
   add "$dir" "H" "Thayer's Quest.mra" "_Thayer's Quest" "" ""
   add_rep "$dir" "H" "_War of the Worlds" "" "VEC"

   dot
fi