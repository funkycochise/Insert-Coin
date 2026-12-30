#!/bin/bash
source ./folders/functions.sh
if [ "$show_system" == "1" ]; then
   dir=$taitoz
else
   dir=$taito
fi

resh=$(exist "Racing Beat (World).mra")
resv=$(exist "Battle Shark (World).mra")
if [ "$resh" == "1" ] || [ "$resv" == "1" ]; then

   add "$dir" "H" "Battle Shark (World).mra" "_Battle Shark" "" ""
   add "$dir" "H" "Double Axle (US, Rev 1).mra" "_Double Axle" "" "RAC"
   add "$dir" "H" "Racing Beat (World).mra" "_Racing Beat" "" "RAC"
   add "$dir" "H" "Special Criminal Investigation (World set 1).mra" "_Special Criminal Investigation" "" "RAC"

   dot
fi