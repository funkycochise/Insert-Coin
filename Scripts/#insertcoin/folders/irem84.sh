#!/bin/bash
source ./folders/functions.sh
if [ "$show_system" == "1" ]; then
   dir=$irem84
else
   dir=$irem
fi

resh=$(exist "Cosmic Cop (World).mra")
if  [ "$resh" == "1" ] || [ "$resv" == "1" ]; then

   add "$dir" "H" "Cosmic Cop (World).mra" "_Cosmic Cop" "" "STG"
   add "$dir" "H" "Ken-Go (World).mra" "_Ken-Go" "" "ACT"
   dot
fi
