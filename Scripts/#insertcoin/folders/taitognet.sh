#!/bin/bash
source ./folders/functions.sh
if [ "$show_system" == "1" ]; then
   dir=$taitognet
else
   dir=$taito
fi

resh=$(exist "Chaos Heat (Ver 2.09O).mra")
resv=$(exist "Aero Fighters Special (Ver 1.00G).mra")
if [ "$resh" == "1" ] || [ "$resv" == "1" ]; then
   add "$dir" "V" "Aero Fighters Special (Ver 1.00G).mra" "_Aero Fighters Special" "" "STG"
   add "$dir" "V" "Brave Blade (Ver 1.40G).mra" "_Brave Blade" "" "STG"
   add "$dir" "V" "Psyvariar -Medium Unit- (Ver 2.02O).mra" "_Psyvariar -Medium Unit-" "" "STG"
   add "$dir" "V" "Psyvariar -Revision- (Ver 2.04J).mra" "_Psyvariar -Revision-" "" "STG"
   add "$dir" "V" "Shikigami no Shiro (Ver 2.03J).mra" "_Shikigami no Shiro" "" "STG"
   add "$dir" "V" "Space Invaders Anniversary (Ver 2.02J).mra" "_Space Invaders Anniversary" "" "STG"
   add "$dir" "V" "XII Stag (Ver 2.01J).mra" "_XII Stag" "" "STG"

   add "$dir" "H" "Chaos Heat (Ver 2.09O).mra" "_Chaos Heat" "" "STG"
   add "$dir" "H" "Fighters' Impact (Ver 2.10G).mra" "_Fighters' Impact" "" "VSF"
   add "$dir" "H" "Flame Gunner (Ver 1.40G).mra" "_Flame Gunner" "" ""
   add "$dir" "H" "Flip Maze (Ver 2.04J).mra" "_Flip Maze" "" "PUZ"
   add "$dir" "H" "G-Darius (Ver 2.70G).mra" "_G-Darius" "" "STG"
   add "$dir" "H" "Go By RC (Ver 2.03O).mra" "_Go By RC" "" "RAC"
   add "$dir" "H" "Kollon (Ver 2.04JA).mra" "_Kollon" "" "PUZ"
   add "$dir" "H" "Mahjong Oh (Ver 2.06J).mra" "_Mahjong Oh" "" "MAH"
   add "$dir" "H" "Mawasunda!! (Ver 2.08J).mra" "_Mawasunda!!" "" ""
   add "$dir" "H" "Night Raid (Ver 2.03J).mra" "_Night Raid" "" "STG"
   add "$dir" "H" "Otenami Haiken (Ver 2.04J).mra" "_Otenami Haiken" "" ""
   add "$dir" "H" "Otenami Haiken Final (Ver 2.07JC).mra" "_Otenami Haiken Final" "" ""
   add "$dir" "H" "Otenki Kororin (Ver 2.01J).mra" "_Otenki Kororin" "" "PUZ"
   add "$dir" "H" "RayCrisis (Ver 2.03O).mra" "_RayCrisis" "" "STG"
   add "$dir" "H" "RayStorm (Ver 2.60G).mra" "_RayStorm" "" "STG"
   add "$dir" "H" "Shanghai Matekibuyuu (Ver 1.20G).mra" "_Shanghai Matekibuyuu" "" "PUZ"
   add "$dir" "H" "Shanghai Sangokuhai Tougi (Ver 2.01J 20020118 182658).mra" "_Shanghai Sangokuhai Tougi" "" "PUZ"
   add "$dir" "H" "Shanghai Shoryu Sairin (Ver 2.03J).mra" "_Shanghai Shoryu Sairin" "" "PUZ"
   add "$dir" "H" "Soutenryu (Ver 2.07J).mra" "_Soutenryu" "" "PUZ"
   add "$dir" "H" "Super Puzzle Bobble (Ver 2.05O).mra" "_Super Puzzle Bobble" "" "PUZ"
   add "$dir" "H" "The Block Kuzushi (Ver 1.10G).mra" "_The Block Kuzushi" "" ""
   add "$dir" "H" "Usagi (Ver 2.02J).mra" "_Usagi" "" "MAH"
   add "$dir" "H" "Zoku Otenamihaiken (Ver 2.05J).mra" "_Zoku Otenamihaiken" "" ""
   add "$dir" "H" "Zooo (Ver 2.01JA).mra" "_Zooo" "" "PUZ"
   dot
fi
