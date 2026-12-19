#!/bin/bash
source ./folders/functions.sh
dir=$cinematronics

resh=$(exist "Dragon's Lair.mra")
if [ "$resh" == "1" ] || [ "$resv" == "1" ]; then
   add "$dir" "H" "Dragon's Lair.mra" "_Dragon's Lair" "" ""
   add "$dir" "H" "Space Ace.mra" "_Space Ace" "" ""
   add "$dir" "H" "Boxing Bugs.mra" "_Boxing Bugs" "" "VEC"
   add_rep "$dir" "H" "_War of the Worlds" "" "VEC"

   dot
fi