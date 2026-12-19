#!/bin/bash
source ./folders/functions.sh
dir=$atomiswave

resh=$(exist "Fist Of The North Star.mra")
if  [ "$resh" == "1" ] || [ "$resv" == "1" ]; then

   add "$dir" "H" "Animal Basket.mra" "_Animal Basket" "" "STG"
   add "$dir" "H" "Demolish Fist.mra" "_Demolish Fist" "" ""VSF"
   add "$dir" "H" "Dolphin Blue.mra" "_Dolphin Blue" "" "ACT"
   add "$dir" "H" "Fist Of The North Star.mra" "_Fist Of The North Star" "" "VSF"
   add "$dir" "H" "Guilty Gear Isuka.mra" "_Guilty Gear Isuka" "" "VSF"
   add "$dir" "H" "Guilty Gear X ver. 1.5.mra" "_Guilty Gear X ver. 1.5" "" "VSF"
   add "$dir" "H" "Knights of Valour - The Seven Spirits.mra" "_Knights of Valour - The Seven Spirits" "" "VSF"
   add "$dir" "H" "Metal Slug 6.mra" "_Metal Slug 6" "" "ACT" 
   add "$dir" "H" "NeoGeo Battle Coliseum.mra" "_NeoGeo Battle Coliseum" "" "VSF"
   add "$dir" "H" "Salaryman Kintaro.mra" "_Salaryman Kintaro" "" ""
   add "$dir" "H" "Samurai Shodown VI.mra" "_Samurai Shodown VI" "VSF"
   add "$dir" "H" "Sushi Bar.mra" "_Sushi Bar" "" "ACT"
   add "$dir" "H" "The King of Fighters NeoWave.mra" "_The King of Fighters NeoWave" """VSF"
   add "$dir" "H" "The King of Fighters XI.mra" "_The King of Fighters XI" "" "VSF"
   add "$dir" "H" "The Rumble Fish 2.mra" "_The Rumble Fish 2" "" "VSF"
   add "$dir" "H" "The Rumble Fish.mra" "_The Rumble Fish" "" "VSF"
   add "$dir" "H" "WaiWai Drive.mra" "_WaiWai Drive" "" ""

   dot
fi