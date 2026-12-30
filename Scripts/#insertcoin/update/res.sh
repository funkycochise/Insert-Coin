#!/bin/bash
source /media/fat/Scripts/#insertcoin/folders/setup.sh

SD=/media/fat
res="/media/fat/Scripts/res"
mra=$res/_Arcade
mgl=$res/_Arcade
cores=$res/_Arcade/cores
altdir=$res/_Arcade/_alternatives
config=$res/config
games=$res/games
temp="/media/fat/Scripts/temp"
des_arcade=$SD/_Arcade
des_core=$des_arcade/cores
des_alt=$des_arcade/_alternatives
des_config=$SD/config

# Création préalable des dossiers (évite les collisions entre unzip parallèles)
mkdir -p "$temp" "$res" "$res/_Arcade/cores" "$res/_Arcade/_alternatives" "$res/config"
cd /media/fat/Scripts/res/

debug="0"
shopt -s nullglob
function debug {

if [ "$debug" == "1" ]; then
   echo -e "$1"
fi
}

function crc32zip {
   gzip -c "$1" | tail -c8 | od -An -tx4 -N4 | tr -d ' ' | tr a-f A-F
}

dot_max=111
dot_n=0
function dot {
    echo -n -e "${BLUE}█"
    dot_n=$((dot_n + 1))
    if [ "$dot_n" -ge "$dot_max" ]; then
        echo

        dot_n=0
    fi
}

# Téléchargement + décompression en parallèle (4 jobs max)
function dl {
   local file=$1 txt=$2
   #echo -e "${BLUE}${CHECK}${NC} ${txt:-$file}"
   dot
   while [ "$(jobs -rp | wc -l)" -ge 4 ]; do sleep 0.2; done
   (
      if ! { wget -q "https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/$file" -O "$temp/$file" \
             && [ -s "$temp/$file" ] \
             && unzip -qq -o "$temp/$file" -d "$res/"; }; then
         echo -e "\n${NC}Error downloading $file"
      fi
      rm -f "$temp/$file"
   ) &
}


function install {
#echo "Installing res"

   #echo "mra"
   if [ -d "$mra" ]; 
   then
      for file in $mra/*.mra; do
         #echo "$file"
         f=$(basename -- "$file")
         if [ -f "$file" ];
         then
            if [ ! -f "$des_arcade/$f" ]; then
               #echo -e "\rcopying $des_arcade/$f                                                   "
               cp -f "$file" "$des_arcade/$f"
            else
               echo "ignore $des_arcade/$f" >> /media/fat/Scripts/#insertcoin/out_ignore.txt
            fi
         fi
      done
   fi
   #echo "mgl"
   if [ -d "$mgl" ]; 
   then
      for file in $mgl/*.mgl; do
         #echo "$file"
         f=$(basename -- "$file")
         if [ -f "$file" ]; then
            #if [ ! -f "$des_arcade/$f" ]; then
               #echo -e "\r$des_arcade/$f                                                   "
               cp "$file" "$des_arcade/$f"
            #fi
         fi
      done
   fi
   #echo "cores"
   if [ -d "$cores" ]; 
   then
      for file in $cores/*.rbf; do
         f=$(basename -- "$file")
         if [ ! -f "$des_core/$f" ]; then
            #echo -e "\rcopying $des_core/$f                                                   "
            cp "$file" "$des_core/$f"
         fi
      done
   fi
   #echo "config"
   if [ -d "$config" ]; then
       for file in "$config"/*; do
          f=$(basename -- "$file")
          if [ -d "$file" ]; then
             # sous-dossier (ex: nvram) : ne copier que les .nvm, pas le dossier
             mkdir -p "$des_config/$f"
             for sub in "$file"/*.nvm; do
                sf=$(basename -- "$sub")
                if [ -f "$sub" ] && [ ! -f "$des_config/$f/$sf" ]; then
                   cp "$sub" "$des_config/$f/$sf"
                fi
             done
          elif [ ! -f "$des_config/$f" ]; then
             cp "$file" "$des_config/$f"
          fi
       done
   fi

   #echo "alternatives"
   if [ -d "$altdir" ]; 
   then
      for file in $altdir/*; 
      do
         #echo "$file"
         dir=$(basename -- "$file")
         if [ -d "$file" ];
         then
            if [ ! -d "$des_alt/$dir" ];
            then
               #echo "Creating $des_alt/$dir"
               mkdir "$des_alt/$dir"
            fi

            #echo -e "\rcopying $des_alt/$dir                                                   "
            cp -rf "$altdir/$dir/." "$des_alt/$dir/"
         fi
      done
   fi

#cleaning
rm -rf /media/fat/Scripts/res/

}

function rename {
local dir="$1"
local mra="$2"
local renamed="$3"

if [ -f "$dir/$renamed" ]; then
      # La version renommée existe déjà : si l'original est présent, on le supprime
      if [ -f "$dir/$mra" ]; then
         rm "$dir/$mra"
      fi
else
      # Pas encore renommé : on renomme si l'original existe
      if [ -f "$dir/$mra" ]; then
         mv "$dir/$mra" "$dir/$renamed"
      fi
   fi
}

function renexisting {

   #echo "Rename existing"

   #Coc mra
   #Boogie Wings
   rename "/media/fat/_Arcade/_alternatives/_Boogie Wings/" "The Great Ragtime Show (Japan, v1.3, 92.11.26).mra" "The Great Ragtime Show (Japan, v1.3, 92.11.26) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_Boogie Wings/" "The Great Ragtime Show (Japan, v1.5, 92.12.07).mra" "The Great Ragtime Show (Japan, v1.5, 92.12.07) (Coc).mra"
   #Caveman Ninja
   rename "/media/fat/_Arcade/_alternatives/_Caveman Ninja" "Caveman Ninja (US, Ver. 4).mra" "Caveman Ninja (US, Ver. 4) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_Caveman Ninja" "Caveman Ninja (World, Ver. 1).mra" "Caveman Ninja (World, Ver. 1) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_Caveman Ninja" "Tatakae Genshijin Joe & Mac (Japan, Ver. 1).mra" "Tatakae Genshijin Joe & Mac (Japan, Ver. 1) (Coc).mra"
   # Double Wings
   rename "/media/fat/_Arcade/_alternatives/_Double Wings" "Double Wings (World, Set 1).mra" "Double Wings (World, Set 1) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_Double Wings" "Double Wings (World, Set 2).mra" "Double Wings (World, Set 2) (Coc).mra"

   #Diet Go Go
   rename "/media/fat/_Arcade/_alternatives/_Diet Go Go" "Diet Go Go (Europe, Set 2).mra" "Diet Go Go (Europe, Set 2) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_Diet Go Go" "Diet Go Go (Europe, Set 3).mra" "Diet Go Go (Europe, Set 3) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_Diet Go Go" "Diet Go Go (Europe, Set 4).mra" "Diet Go Go (Europe, Set 4) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_Diet Go Go" "Diet Go Go (Japan).mra" "Diet Go Go (Japan) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_Diet Go Go" "Diet Go Go (USA).mra" "Diet Go Go (USA) (Coc).mra"
   #the cligffhanger
   rename "/media/fat/_Arcade/_alternatives/_The Cliffhanger - Edward Randy" "The Cliffhanger - Edward Randy (Japan, Ver. 3).mra" "The Cliffhanger - Edward Randy (Japan, Ver. 3) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_The Cliffhanger - Edward Randy" "The Cliffhanger - Edward Randy (World, Ver. 1).mra" "The Cliffhanger - Edward Randy (World, Ver. 1) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_The Cliffhanger - Edward Randy" "The Cliffhanger - Edward Randy (World, Ver. 2).mra" "The Cliffhanger - Edward Randy (World, Ver. 2) (Coc).mra"

   #Vapor Trail
   rename "/media/fat/_Arcade/_alternatives/_Vapor Trail" "Kuhga - Operation Code 'Vapor Trail' (Japan, Rev. 3).MRA" "Kuhga - Operation Code 'Vapor Trail' (Japan, Rev. 3) (Coc).mra"
   rename "/media/fat/_Arcade/_alternatives/_Vapor Trail" "Vapor Trail - Hyper Offence Formation (US).mra" "Vapor Trail - Hyper Offence Formation (US) (Coc).mra"



}

# --- Cleanup helpers -------------------------------------------------
# delmra <pattern>  : queue a .mra file directly under /media/fat/_Arcade
# delrbf <pattern>  : queue a .rbf core file under /media/fat/_Arcade/cores
# delalt <pattern>  : queue a whole game folder under /media/fat/_Arcade/_alternatives
# Patterns are only queued; flush_del runs ONE find per category at the end.
# Globs like "Foo*" are fine, and nothing happens when nothing matches.

_dm=(); _dr=(); _da=()
function delmra { _dm+=("$1"); }
function delrbf { _dr+=("$1"); }
function delalt { _da+=("$1"); }

function _flush_one {
   local dir="$1" type="$2"; shift 2
   [ $# -eq 0 ] && return
   [ -d "$dir" ] || return
   local args=() p
   for p in "$@"; do args+=(-o -name "$p"); done
   unset 'args[0]'
   if [ "$type" = "d" ]; then
      find "$dir" -maxdepth 1 -type d \( "${args[@]}" \) -exec rm -rf {} +
   else
      find "$dir" -maxdepth 1 -type f \( "${args[@]}" \) -delete
   fi
}

function flush_del {
   _flush_one /media/fat/_Arcade f "${_dm[@]}"
   _flush_one /media/fat/_Arcade/cores f "${_dr[@]}"
   _flush_one /media/fat/_Arcade/_alternatives d "${_da[@]}"
   _dm=(); _dr=(); _da=()
}

function process {

    case "$1" in

            "Atomiswave")
            dl "Atomiswave.zip" "Atomiswave"
            debug "Atomiswave"
            delmra "Animal Basket (DV1).mra"
            delmra "Animal Basket.mra"
            delmra "Block Pong-Pong (DV1).mra"
            delmra "Block Pong-Pong.mra"
            delmra "Demolish Fist (DV1).mra"
            delmra "Demolish Fist.mra"
            delmra "Dirty Pigskin Football (DV1).mra"
            delmra "Dirty Pigskin Football.mra"
            delmra "Dolphin Blue (DV1).mra"
            delmra "Dolphin Blue.mra"
            delmra "Extreme Hunting (DV1).mra"
            delmra "Extreme Hunting 2 (DV1).mra"
            delmra "Extreme Hunting 2.mra"
            delmra "Extreme Hunting.mra"
            delmra "Faster Than Speed (DV1).mra"
            delmra "Faster Than Speed.mra"
            delmra "Fist Of The North Star (DV1).mra"
            delmra "Fist Of The North Star.mra"
            delmra "Guilty Gear Isuka (DV1).mra"
            delmra "Guilty Gear Isuka.mra"
            delmra "Guilty Gear X ver. 1.5 (DV1).mra"
            delmra "Guilty Gear X ver. 1.5.mra"
            delmra "Knights of Valour - The Seven Spirits (DV1).mra"
            delmra "Knights of Valour - The Seven Spirits.mra"
            delmra "Maximum Speed (DV1).mra"
            delmra "Maximum Speed.mra"
            delmra "Metal Slug 6 (DV1).mra"
            delmra "Metal Slug 6.mra"
            delmra "NeoGeo Battle Coliseum (DV1).mra"
            delmra "NeoGeo Battle Coliseum.mra"
            delmra "Ranger Mission (DV1).mra"
            delmra "Ranger Mission.mra"
            delmra "Salaryman Kintaro (DV1).mra"
            delmra "Salaryman Kintaro.mra"
            delmra "Samurai Shodown VI (DV1).mra"
            delmra "Samurai Shodown VI.mra"
            delmra "Sega Bass Fishing Challenge Version A (DV1).mra"
            delmra "Sega Bass Fishing Challenge Version A.mra"
            delmra "Sega Clay Challenge (DV1).mra"
            delmra "Sega Clay Challenge.mra"
            delmra "Sports Shooting USA (DV1).mra"
            delmra "Sports Shooting USA.mra"
            delmra "Sushi Bar (DV1).mra"
            delmra "Sushi Bar.mra"
            delmra "The King of Fighters NeoWave (DV1).mra"
            delmra "The King of Fighters NeoWave.mra"
            delmra "The King of Fighters XI (DV1).mra"
            delmra "The King of Fighters XI.mra"
            delmra "The Rumble Fish (DV1).mra"
            delmra "The Rumble Fish 2 (DV1).mra"
            delmra "The Rumble Fish 2.mra"
            delmra "The Rumble Fish.mra"
            delmra "Victory Furlong (DV1).mra"
            delmra "Victory Furlong.mra"
            delmra "WaiWai Drive (DV1).mra"
            delmra "WaiWai Drive.mra"
            delrbf "AtomiswaveDV1_*.rbf"
            delrbf "AtomiswaveHDMI_*.rbf"
            delalt "_Animal Basket"
            delalt "_NeoGeo Battle Coliseum"
            delalt "_Sega Bass Fishing Challenge Version A"
            delalt "_The King of Fighters NeoWave"
            delalt "_The Rumble Fish"
            delalt "_The Rumble Fish 2"
            ;;

        "SYS11")
            dl "SYS11.zip" "Namco System11"
            debug "SYS11"
            delmra "Dancing Eyes (DC2-VER.B).mra"
            delmra "Dunk Mania (DM2-VER.C).mra"
            delmra "Kosodate Quiz My Angel 3 (KQT1-VER.A).mra"
            delmra "Pocket Racer (Japan PKR1-VER.B).mra"
            delmra "Point Blank 2 (World GNB2-VER.A).mra"
            delmra "Prime Goal EX (PG1-VER.A).mra"
            delmra "Soul Edge Ver. II (SO4-VER.C).mra"
            delmra "Star Sweep (STP1-VER.A).mra"
            delmra "Tekken (TE2 Ver.C).mra"
            delmra "Tekken 2 Ver.B (TES2-VER.D).mra"
            delmra "Xevious 3D-G (XV32-VER.B).mra"
            delrbf "XNSYSTEM11_*.rbf"
            delalt "_Dancing Eyes"
            delalt "_Dunk Mania"
            delalt "_Kosodate Quiz My Angel 3"
            delalt "_Pocket Racer"
            delalt "_Point Blank 2"
            delalt "_Prime Goal EX"
            delalt "_Soul Edge"
            delalt "_Soul Edge Ver. II"
            delalt "_Star Sweep"
            delalt "_Tekken"
            delalt "_Tekken 2"
            delalt "_Xevious 3D-G"
            ;;

	"Fuuki")
        dl "Fuuki.zip" "Fuuki"
        debug "Fuuki"
        delmra "Asura Blade - Sword of Dynasty (Japan).mra"
        delmra "Asura Buster - Eternal Warriors (USA).mra"
        delmra "Gyakuten!! Puzzle Bancho (Japan, set 1).mra"
        delmra "Susume! Mile Smile - Go Go! Mile Smile (newer).mra"
        delrbf "Fuuki_*.rbf"
        delalt "_Asura Blade - Sword of Dynasty (Japan)"
        delalt "_Asura Buster - Eternal Warriors (USA)"
        delalt "_Gyakuten!! Puzzle Bancho (Japan, set 1)"
        delalt "_Susume! Mile Smile - Go Go! Mile Smile (newer)"
        ;;

        "SystemFL")
        dl "SystemFL.zip" "SystemFL"
        debug "SystemFL"
        delmra "Speed Racer.mra"
        delmra "Final Lap R (Rev. B).mra"
        delrbf "XNSYSTEMFL_*.rbf"
        delalt "_Speed Racer"
        delalt "_Final Lap R (Rev. B)"
        ;;

        "WolfUnit")
            dl "WolfUnit.zip" "Midway Wolf"
            debug "WolfUnit removal"
            delmra "Mortal Kombat (Wolf Unit).mra"
            delmra "Mortal Kombat 3 (rev 2.1).mra"
            delmra "Mortal Kombat II (Wolf Unit).mra"
            delmra "NBA Hangtime (L1.3).mra"
            delmra "NBA Maximum Hangtime (L1.03 06-09-97).mra"
            delmra "NHL Open Ice - 2 on 2 Challenge (rev 1.21).mra"
            delmra "Rampage World Tour.mra"
            delmra "Ultimate Mortal Kombat 3.mra"
            delmra "WWF WrestleMania (rev 1.30 08-10-95).mra"
            delrbf "WolfUnit.rbf"
            delalt "_Mortal Kombat"
            delalt "_Mortal Kombat II"
            delalt "_Mortal Kombat 3"
            delalt "_NBAHangtime"
            delalt "_NBA Maximum Hangtime"
            delalt "_NHL Open Ice - 2 on 2 Challenge"
            delalt "_Rampage World Tour"
            delalt "_Ultimate Mortal Kombat 3"
            delalt "_WWF WrestleMania"
            ;;

        "TrogSmashTV")
            dl "TrogSmashTV.zip" "Trog SmashTV"
            debug "SmashTV removal"
            delmra "Smash T.V*"
            delalt "_Smash T.V*"
            delrbf "SmashTV*"
            ;;

        "CowBoys")
            dl "CowBoys.zip" "Cowboys of Moos Mesa"
            debug "moo mesa removal"
            delrbf "cowboys*.rbf"
            delmra "Wild West C.O.W.-Boys*.mra"
            delmra "Toobin*.mra"
            debug "toobin removal"
            delalt "_Toobin"
            ;;

        "PsikyoSH2")
            dl "PsikyoSH2.zip" "Psikyo SH2"
            debug "Psikyo SH2"
            delmra "Daraku Tenshi The Fallen Angels.mra"
            delmra "Dragon Blaze.mra"
            delmra "Gunbarich.mra"
            delmra "Gunbird 2 (set 1).mra"
            delmra "Lode Runner - The Dig Fight (ver. B).mra"
            delmra "Mahjong G-Taste (joystick).mra"
            delmra "Mahjong G-Taste.mra"
            delmra "Mahjong Hot Gimmick Integral (Japan).mra"
            delmra "Quiz de Idol! Hot Debut (Japan).mra"
            delmra "Sol Divide Sword Of Darkness.mra"
            delmra "Space Bomber (ver. B).mra"
            delmra "Strikers 1945 II.mra"
            delmra "Strikers 1945 III.mra"
            delmra "Taisen Hot Gimmick (Japan).mra"
            delmra "Taisen Hot Gimmick 3 Digital Surfing (Japan).mra"
            delmra "Taisen Hot Gimmick 4 Ever (Japan).mra"
            delmra "Taisen Hot Gimmick Kairakuten (Japan).mra"
            delmra "Tetris The Absolute - The Grand Master 2.mra"
            delrbf "PsikyoSH2_*"
            delalt "_Daraku Tenshi The Fallen Angels"
            delalt "_Dragon Blaze"
            delalt "_Gunbarich"
            delalt "_Gunbird 2"
            delalt "_Lode Runner - The Dig Fight"
            delalt "_Mahjong G-Taste"
            delalt "_Mahjong Hot Gimmick Integral"
            delalt "_Quiz de Idol! Hot Debut"
            delalt "_Sol Divide Sword Of Darkness"
            delalt "_Space Bomber"
            delalt "_Strikers 1945 II"
            delalt "_Strikers 1945 III"
            delalt "_Taisen Hot Gimmick"
            delalt "_Taisen Hot Gimmick 3 Digital Surfing"
            delalt "_Taisen Hot Gimmick 4 Ever"
            delalt "_Taisen Hot Gimmick Kairakuten"
            delalt "_Tetris The Absolute - The Grand Master 2"
            ;;

        "vs")
            dl "vs.zip" "Nintendo VS"
            debug "vsNES removal"
            delmra "Vs*"
            delalt "_Vs*"
            ;;

        "jtkiwi")
            debug "Kiwi"
            #delmra "Chuka*.mra"
            #delmra "The NewZealand Story*.mra"
            #delmra "Kageki*.mra"
            #delmra "Insector X*.mra"
            #delmra "Extermination*.mra"
            #delmra "Arkanoid - Revenge of DOH*.mra"
            delrbf "jtkiwi.rbf"
            delalt "_The NewZealand Story*"
            delalt "_Kageki*"
            delalt "_Insector X*"
            delalt "_Extermination*"
            delalt "_Dr. Toppel's Adventure*"
            delalt "_Chuka*"
            delalt "_Arkanoid II*"
            ;;

            "ZNComplete")
            dl "ZNComplete.zip" "ZN Complete"
            debug "ZNComplete"
            delmra "1 on 1 Government (Japan).mra"
            delmra "Aero Fighters Special (USA).mra"
            delmra "Aero Fighters Special (Ver 1.00G).mra"
            delmra "Battle Arena Toshinden 2 (USA).mra"
            delmra "Beastorizer (USA).mra"
            delmra "Beat the Champ (GV053 UAA01).mra"
            delmra "Bloody Roar (Japan, Jun 21 1997).mra"
            delmra "Bloody Roar 2 (World).mra"
            delmra "Brave Blade (Ver 1.40G).mra"
            delmra "Brave Blade (World).mra"
            delmra "Bust a Move 2 - Dance Tengoku Mix (Japan).mra"
            delmra "Chaos Heat (Ver 2.09O).mra"
            delmra "Choukou Senki Kikaioh (Japan).mra"
            delmra "Cool Boarders Arcade Jam (Export).mra"
            delmra "Crypt Killer (GQ420 UAA).mra"
            delmra "Dead Eye (GV054 UAA01).mra"
            delmra "Dead or Alive ++ (Japan USA Export).mra"
            delmra "Fighters Impact A (Ver 2.00J).mra"
            delmra "Fighters' Impact (Ver 2.02O).mra"
            delmra "Fighters' Impact (Ver 2.10G).mra"
            delmra "Flame Gunner (Export).mra"
            delmra "Flame Gunner (Ver 1.40G).mra"
            delmra "Flip Maze (Ver 2.04J).mra"
            delmra "G-Darius (Ver 2.02O).mra"
            delmra "G-Darius (Ver 2.70G).mra"
            delmra "G-Darius Ver.2 (Ver 2.03J).mra"
            delmra "Gallop Racer 2 (Export).mra"
            delmra "Gallop Racer 3 (Export).mra"
            delmra "Gallop Racer.mra"
            delmra "Go By RC (Ver 2.03O).mra"
            delmra "Heaven's Gate.mra"
            delmra "Hyper Athlete (GV021 Japan 1.00).mra"
            delmra "Hyper Olympic in Nagano (GX720 JAA).mra"
            delmra "Jikkyou Powerful Pro Yakyuu '96 (GV017 Japan 1.03).mra"
            delmra "Judge Dredd (Rev C).mra"
            delmra "Kollon (Ver 2.04JA).mra"
            delmra "Let's Attack Crazy Cross (GV027 Asia 1.10).mra"
            delmra "Logic Pro Adventure (Japan).mra"
            delmra "Magical Date (Ver 2.02J).mra"
            delmra "Magical Date EX (Ver 2.01J).mra"
            delmra "Mahjong Oh (Ver 2.06J).mra"
            delmra "Mawasunda!! (Ver 2.08J).mra"
            delmra "Monster Farm Jump (Japan).mra"
            delmra "NBA Jam Extreme (ver 1.10I).mra"
            delmra "Nagano Winter Olympics '98 (GX720 EAA).mra"
            delmra "Night Raid (Ver 2.03J).mra"
            delmra "Otenami Haiken (Ver 2.04J).mra"
            delmra "Otenami Haiken Final (Ver 2.07JC).mra"
            delmra "Otenki Kororin (Ver 2.01J).mra"
            delmra "Plasma Sword - Nightmare of Bilstein (USA).mra"
            delmra "Primal Rage II (Test Version 0.36a).mra"
            delmra "Psychic Force (Ver 2.4O).mra"
            delmra "Psychic Force EX (Ver 2.0J).mra"
            delmra "Psyvariar -Medium Unit- (Ver 2.02O).mra"
            delmra "Psyvariar -Revision- (Ver 2.04J).mra"
            delmra "Ray Storm (Ver 2.06A).mra"
            delmra "RayCrisis (Ver 2.03O).mra"
            delmra "RayStorm (Ver 2.60G).mra"
            delmra "Rival Schools - United By Fate (USA).mra"
            delmra "Shanghai Matekibuyuu (Japan).mra"
            delmra "Shanghai Matekibuyuu (Ver 1.20G).mra"
            delmra "Shanghai Sangokuhai Tougi (Ver 2.01J 20020118 182658).mra"
            delmra "Shanghai Shoryu Sairin (Ver 2.03J).mra"
            delmra "Shikigami no Shiro (Ver 2.03J).mra"
            delmra "Shiritsu Justice Gakuen - Legion of Heroes (Japan 971216).mra"
            delmra "Sonic Wings Limited (Japan).mra"
            delmra "Soutenryu (Ver 2.07J).mra"
            delmra "Space Invaders Anniversary (Ver 2.02J).mra"
            delmra "Star Gladiator 2 - Nightmare of Bilstein (Japan).mra"
            delmra "Star Gladiator Episode I - Final Crusade (USA).mra"
            delmra "Street Fighter EX (USA).mra"
            delmra "Street Fighter EX Plus (USA 970311).mra"
            delmra "Street Fighter EX2 (USA 980526).mra"
            delmra "Street Fighter EX2 Plus (USA).mra"
            delmra "Strider 2 (USA).mra"
            delmra "Strider Hiryu 2 (Japan).mra"
            delmra "Super Football Champ (Ver 2.5O).mra"
            delmra "Super Puzzle Bobble (Ver 2.05O).mra"
            delmra "Susume! Taisen Puzzle-Dama (GV027 Japan 1.20).mra"
            delmra "Tech Romancer (USA).mra"
            delmra "Tecmo World Cup Millennium (Japan).mra"
            delmra "Tetris - The Grand Master (Japan).mra"
            delmra "The Block Kuzushi (Japan).mra"
            delmra "The Block Kuzushi (Ver 1.10G).mra"
            delmra "The Simpsons Bowling (GQ829 UAA).mra"
            delmra "Tokimeki Memorial Oshiete Your Heart (GQ673 JAA).mra"
            delmra "Tokimeki Memorial Oshiete Your Heart Seal Version (GE755 JAA).mra"
            delmra "Tokimeki Memorial Oshiete Your Heart Seal Version Plus (GE756 JAA).mra"
            delmra "Tokimeki Memorial Oshiete Your Heart Seal Version Plus (GE756 JAB).mra"
            delmra "Tondemo Crisis (Japan).mra"
            delmra "Usagi (Ver 2.02J).mra"
            delmra "Wedding Rhapsody (GX624 JAA).mra"
            delmra "XII Stag (Ver 2.01J).mra"
            delmra "Zoku Otenamihaiken (Ver 2.05J).mra"
            delmra "Zooo (Ver 2.01JA).mra"
            delmra "G-Darius*.mra"
            delmra "Fighters Impact*.mra"
            delmra "Ray Storm*.mra"
            delmra "Fighters' Impact (Ver 2.02A).mra"
            delmra "Rival Schools - United By Fate (Europe).mra"
            delmra "Strider 2 (Europe).mra"
            delmra "Tech Romancer (Europe).mra"
            delrbf "XNKonamiGQ_*.rbf"
            delrbf "XNKonamiGVGun_*.rbf"
            delrbf "XNKonamiGVTrack_*.rbf"
            delrbf "XNKonamiGV_*.rbf"
            delrbf "XNZN1AcclaimGun_*.rbf"
            delrbf "XNZN1Acclaim_*.rbf"
            delrbf "XNZN1Atlus_*.rbf"
            delrbf "XNZN1Capcom_*.rbf"
            delrbf "XNZN1Metro_*.rbf"
            delrbf "XNZN1Raizing_*.rbf"
            delrbf "XNZN1TaitoFX1A_*.rbf"
            delrbf "XNZN1TaitoFX1B_*.rbf"
            delrbf "XNZN1TecmoVSys_*.rbf"
            delrbf "XNZN1TWarner_*.rbf"
            delrbf "XNZN2Capcom_*.rbf"
            delrbf "XNZN2TaitoGNET_*.rbf"
            delrbf "XNZN1_*.rbf"
            delrbf "ZN1Capcom_*.rbf"
            delrbf "Arcade-ZN2Capcom_*.rbf"
            delalt "_1 on 1 Government"
            delalt "_Aero Fighters Special"
            delalt "_Battle Arena Toshinden 2"
            delalt "_Beastorizer"
            delalt "_Beat the Champ"
            delalt "_Bloody Roar"
            delalt "_Bloody Roar 2"
            delalt "_Brave Blade"
            delalt "_Bust a Move 2 - Dance Tengoku Mix"
            delalt "_Chaos Heat"
            delalt "_Choukou Senki Kikaioh"
            delalt "_Cool Boarders Arcade Jam"
            delalt "_Crypt Killer"
            delalt "_Dead Eye"
            delalt "_Dead or Alive ++"
            delalt "_Fighters Impact"
            delalt "_Fighters Impact A"
            delalt "_Fighters' Impact"
            delalt "_Flame Gunner"
            delalt "_Flip Maze"
            delalt "_G-Darius"
            delalt "_G-Darius Ver.2"
            delalt "_Gallop Racer"
            delalt "_Gallop Racer 2"
            delalt "_Gallop Racer 3"
            delalt "_Go By RC"
            delalt "_Heaven's Gate"
            delalt "_Hyper Athlete"
            delalt "_Hyper Olympic in Nagano"
            delalt "_Jikkyou Powerful Pro Yakyuu '96"
            delalt "_Judge Dredd"
            delalt "_Kollon"
            delalt "_Let's Attack Crazy Cross"
            delalt "_Logic Pro Adventure"
            delalt "_Magical Date"
            delalt "_Magical Date EX"
            delalt "_Mahjong Oh"
            delalt "_Mawasunda!!"
            delalt "_Monster Farm Jump"
            delalt "_NBA Jam Extreme"
            delalt "_Nagano Winter Olympics '98"
            delalt "_Night Raid"
            delalt "_Otenami Haiken"
            delalt "_Otenami Haiken Final"
            delalt "_Otenki Kororin"
            delalt "_Plasma Sword - Nightmare of Bilstein"
            delalt "_Primal Rage II"
            delalt "_Psychic Force"
            delalt "_Psychic Force EX"
            delalt "_Psyvariar -Medium Unit-"
            delalt "_Psyvariar -Revision-"
            delalt "_Ray Storm"
            delalt "_RayCrisis"
            delalt "_RayStorm"
            delalt "_Rival Schools - United By Fate"
            delalt "_Shanghai Matekibuyuu"
            delalt "_Shanghai Sangokuhai Tougi"
            delalt "_Shanghai Shoryu Sairin"
            delalt "_Shikigami no Shiro"
            delalt "_Shiritsu Justice Gakuen - Legion of Heroes"
            delalt "_Sonic Wings Limited"
            delalt "_Soutenryu"
            delalt "_Space Invaders Anniversary"
            delalt "_Star Gladiator 2 - Nightmare of Bilstein"
            delalt "_Star Gladiator Episode I - Final Crusade"
            delalt "_Street Fighter EX"
            delalt "_Street Fighter EX Plus"
            delalt "_Street Fighter EX2"
            delalt "_Street Fighter EX2 Plus"
            delalt "_Strider 2"
            delalt "_Strider Hiryu 2"
            delalt "_Super Football Champ"
            delalt "_Super Puzzle Bobble"
            delalt "_Susume! Taisen Puzzle-Dama"
            delalt "_Tech Romancer"
            delalt "_Tecmo World Cup Millennium"
            delalt "_Tetris - The Grand Master"
            delalt "_The Block Kuzushi"
            delalt "_The Simpsons Bowling"
            delalt "_Tokimeki Memorial Oshiete Your Heart"
            delalt "_Tokimeki Memorial Oshiete Your Heart Seal Version"
            delalt "_Tokimeki Memorial Oshiete Your Heart Seal Version Plus"
            delalt "_Tondemo Crisis"
            delalt "_Usagi"
            delalt "_Wedding Rhapsody"
            delalt "_XII Stag"
            delalt "_Zoku Otenamihaiken"
            delalt "_Zooo"
            delmra "Chaos Heat (V2.09O).mra"
            delmra "Flip Maze (V2.04J).mra"
            delmra "Go By RC (V2.03O).mra"
            delmra "Kollon (V2.04JA).mra"
            delmra "Mahjong Oh (V2.06J).mra"
            delmra "Night Raid (V2.03J).mra"
            delmra "Otenami Haiken (V2.04J).mra"
            delmra "Otenami Haiken Final (V2.07JC).mra"
            delmra "Otenki Kororin (V2.01J).mra"
            delmra "Psyvariar -Medium Unit- (V2.02O).mra"
            delmra "Psyvariar -Revision- (V2.04J).mra"
            delmra "Ray Crisis (V2.03O).mra"
            delmra "Shanghai Sangokuhai Tougi (Ver 2.01J).mra"
            delmra "Shanghai Shoryu Sairin (V2.03J).mra"
            delmra "Shikigami no Shiro (V2.03J).mra"
            delmra "Soutenryu (V2.07J).mra"
            delmra "Space Invaders Anniversary (V2.02J).mra"
            delmra "Super Puzzle Bobble (V2.05O).mra"
            delmra "Usagi (V2.02J).mra"
            delmra "XII Stag (V2.01J).mra"
            delmra "Zoku Otenamihaiken (V2.03J).mra"
            delmra "Zooo (V2.01JA).mra"
            delrbf "TaitoGNET_*.rbf"
            delalt "_Ray Crisis"
            ;;

        "SYS12")
            dl "SYS12.zip" "Namco System12"
            debug "System12"

            delmra "Aqua Rush (Japan AQ1-VER.A1).mra"
            delmra "Attack Pla Rail (Japan, AP1-VER.A).mra"
            delmra "Derby Quiz My Dream Horse (Japan, MDH1-VER.A2).mra"
            delmra "Ehrgeiz (World, EG2-VER.A).mra"
            delmra "Fighting Layer (Asia, FTL3-VER.A).mra"
            delmra "Ghoul Panic (World OB2-VER.A).mra"
            delmra "Golgo 13 (Japan, GLG1-VER.A).mra"
            delmra "Gunbarl (Japan GNB4-VER.A).mra"
            delmra "Kaiun Quiz (Japan, KW1-VER.A).mra"
            delmra "Kart Duel (World, KTD2-VER.A).mra"
            delmra "Libero Grande (World LG2-VER.A).mra"
            delmra "Mr. Driller (Japan, DRI1-VER.A2).mra"
            delmra "Oh! Bakyuuun (Japan OB1-VER.A).mra"
            delmra "Paca Paca Passion (Japan PPP1-VER.A2).mra"
            delmra "Paca Paca Passion 2 (Japan PKS1-VER.A).mra"
            delmra "Paca Paca Passion Special (Japan PSP1-VER.A).mra"
            delmra "Point Blank 2 (World GNB5-VER.A).mra"
            delmra "Shin Nihon Pro Wrestling Toukon Retsuden 3 Arcade Edition (Japan TR1-VER.A).mra"
            delmra "Soul Calibur (World SOC12-VER.A2).mra"
            delmra "Super World Stadium '98 (Japan SS81-VER.A).mra"
            delmra "Super World Stadium '99 (Japan SS91-VER.A3).mra"
            delmra "Techno Drive (Japan, TH1-VER.B).mra"
            delmra "Tekken 3 (World TET2-VER.E1).mra"
            delmra "Tekken Tag Tournament (World TEG2-VER.C1).mra"
            delmra "Tenkomori Shooting (World, TKM2-VER.A1).mra"
            delmra "Truck Kyosokyoku (US, TKK2-VER.A).mra"
            delmra "Um Jammer Lammy NOW! (Japan, UL1-VER.A).mra"
            delrbf "SYSTEM12_*.rbf"
            delrbf "XNSYSTEM12_*.rbf"
            delalt "_Aqua Rush"
            delalt "_Attack Pla Rail"
            delalt "_Derby Quiz My Dream Horse"
            delalt "_Ehrgeiz"
            delalt "_Fighting Layer"
            delalt "_Ghoul Panic"
            delalt "_Golgo 13"
            delalt "_Gunbarl"
            delalt "_Kaiun Quiz"
            delalt "_Kart Duel"
            delalt "_Libero Grande"
            delalt "_Mr. Driller"
            delalt "_Oh! Bakyuuun"
            delalt "_Paca Paca Passion"
            delalt "_Paca Paca Passion 2"
            delalt "_Paca Paca Passion Special"
            delalt "_Point Blank 2"
            delalt "_Shin Nihon Pro Wrestling Toukon Retsuden 3 Arcade Edition"
            delalt "_Soul Calibur"
            delalt "_Super World Stadium '98 (Japan SS81-VER.A)"
            delalt "_Super World Stadium '99"
            delalt "_Techno Drive"
            delalt "_Tekken 3"
            delalt "_Tekken Tag Tournament"
            delalt "_Tenkomori Shooting"
            delalt "_Truck Kyosokyoku"
            delalt "_Um Jammer Lammy NOW!"
            ;;

        "SSV")
            dl "SSV.zip" "SSV"
            debug "SSV"
            #sammy
            delmra "Change Air Blade.mra"
            delmra "Dyna Gear.mra"
            #seta
            delmra "Twin Eagle II - The Rescue Mission.mra"
            delmra "Ultra X Weapons - Ultra Keibitai.mra"
            #visco
            delmra "Drift Out '94 - The Hard Order.mra"
            delmra "Monster Slider.mra"
            delmra "Storm Blade.mra"
            delmra "Survival Arts.mra"
            delmra "Vasara.mra"
            delmra "Vasara 2.mra"
            #

            delrbf "SSV_*.rbf"
            #sammy
            delalt "_Change Air Blade"
            delalt "_Dyna Gear"
            #seta
            delalt "_Twin Eagle II - The Rescue Mission"
            delalt "_Ultra X Weapons - Ultra Keibitai"
            #visco
            delalt "_Drift Out '94 - The Hard Order"
            delalt "_Monster Slider"
            delalt "_Storm Blade"
            delalt "_Survival Arts"
            delalt "_Vasara"
            delalt "_Vasara 2"
            ;;

        "Seibu")
            dl "Seibu.zip" "Seibu Kaihatsu"
            debug "Seibu"
            delmra "E Jong High School (Japan).mra"
            delmra "Raiden Fighters (Germany).mra"
            delmra "Raiden Fighters 2 - Operation Hell Dive (Germany).mra"
            delmra "Raiden Fighters Jet (Germany).mra"
            delmra "Senkyu (Japan, newer).mra"
            delmra "Viper Phase 1 (New Version, World).mra"
            delalt "_Raiden Fighters"
            delalt "_Raiden Fighters 2 - Operation Hell Dive"
            delalt "_Raiden Fighters Jet"
            delalt "_Senkyu"
            delalt "_Viper Phase 1"
            delrbf "SeibuSPI.rbf"
            ;;

        "Psikyo")
            dl "Psikyo.zip" "Psikyo 1st gen"
            debug "Psikyo"
            delmra "Battle K-Road.mra"
            delmra "Gunbird (World).mra"
            delmra "Samurai Aces (World).mra"
            delmra "Strikers 1945 (World).mra"
            delmra "Tengai (World).mra"
            delalt "_Battle K-Road"
            delalt "_Gunbird"
            delalt "_Samurai Aces"
            delalt "_Strikers 1945"
            delalt "_Tengai"
            ;;

        "PunchOut")
            dl "PunchOut.zip" "Punch Out/Super Punch Out"
            debug "Punch Out/Super Punch Out"
            delmra "Arm Wrestling.mra"
            delmra "Punch-Out!! (Rev B).mra"
            delmra "Super Punch-Out!! (Rev B).mra"
            delalt "_Punch-Out!!"
            delalt "_Super Punch-Out!!"
            delalt "_Arm Wrestling"
            delrbf "Punchout_*.rbf"
            ;;

        "Vindicators")
            dl "Vindicators.zip" "Vindicators"
            debug "Vindicators"
            delmra "Vindicators.mra"
            delalt "_Vindicators"
            delrbf "Vindicators_*.rbf"
            ;;

        "IRobot")
            dl "IRobot.zip" "I, Robot"
            debug "I, Robot"
            delmra "I, Robot.mra"
            delrbf "I-Robot_*.rbf"
            delalt "_I, Robot"
            ;;

        "Model1")
            dl "SegaModel1.zip" "SEGA Model1"
            debug "SEGA Model1"

            delmra "Sega NetMerc.mra"
            delmra "Star Wars Arcade.mra"
            delmra "Virtua Fighter.mra"
            delmra "Virtua Racing.mra"
            delmra "Wing War.mra"
            delrbf "Model1_*.rbf"

            delalt "_NetMerc"
            delalt "_Star Wars Arcade"
            delalt "_Virtua Fighter"
            delalt "_Virtua Racing"
            delalt "_Wing War"
            ;;

        "SunA")
            dl "SunA.zip" "SunA"
            debug "Suna"
            delmra "Brick Zone.mra"
            delmra "Hard Head.mra"
            delmra "Hard Head 2.mra"
            delrbf "Suna8bit*.rbf"
            delalt "_Brick Zone"
            delalt "_Hard Head"
            delalt "_Hard Head 2"
            ;;

        "TaitoF3")
            dl "TaitoF3.zip" "Taito F3"
            debug "TaitoF3"
            delmra "Arabian Magic.mra"
            delmra "Arkanoid Returns.mra"
            delmra "Bubble Bobble II.mra"
            delmra "Bubble Memories.mra"
            delmra "Cleopatra Fortune.mra"
            delmra "Command War.mra"
            delmra "Dan-Ku-Ga.mra"
            delmra "Darius Gaiden.mra"
            delmra "Elevator Action Returns.mra"
            delmra "Gekirindan.mra"
            delmra "Grid Seeker.mra"
            delmra "International Cup 94.mra"
            delmra "Kaiser Knuckle.mra"
            delmra "Land Maker.mra"
            delmra "Light Bringer.mra"
            delmra "Pop 'n Pop.mra"
            delmra "Puchi Carat.mra"
            delmra "Puzzle Bobble 2.mra"
            delmra "Puzzle Bobble 3.mra"
            delmra "Puzzle Bobble 4.mra"
            delmra "Quiz de Hyuuhyuu.mra"
            delmra "Quiz Theater.mra"
            delmra "Ray Force.mra"
            delmra "Recalhorn.mra"
            delmra "Riding Fight.mra"
            delmra "Ring Rage.mra"
            delmra "Space Invaders '95.mra"
            delmra "Super Cup Finals.mra"
            delmra "Taito Cup Finals.mra"
            delmra "Taito Power Goal.mra"
            delmra "Top Ranking Stars.mra"
            delmra "Twin Cobra II.mra"
            delmra "Twin Qix.mra"
            delrbf "Rayforce_*.rbf"
            delrbf "TaitoF3_*.rbf"
            delalt "_Arabian Magic"
            delalt "_Arkanoid Returns"
            delalt "_Bubble Bobble II"
            delalt "_Bubble Memories"
            delalt "_Cleopatra Fortune"
            delalt "_Command War"
            delalt "_Dan-Ku-Ga"
            delalt "_Darius Gaiden"
            delalt "_Elevator Action Returns"
            delalt "_Gekirindan"
            delalt "_Grid Seeker"
            delalt "_International Cup 94"
            delalt "_Kaiser Knuckle"
            delalt "_Land Maker"
            delalt "_Light Bringer"
            delalt "_Pop 'n Pop"
            delalt "_Puchi Carat"
            delalt "_Puzzle Bobble 2"
            delalt "_Puzzle Bobble 3"
            delalt "_Puzzle Bobble 4"
            delalt "_Quiz de Hyuuhyuu"
            delalt "_Quiz Theater"
            delalt "_Ray Force"
            delalt "_Recalhorn"
            delalt "_Riding Fight"
            delalt "_Ring Rage"
            delalt "_Space Invaders '95"
            delalt "_Super Cup Finals"
            delalt "_Taito Cup Finals"
            delalt "_Taito Power Goal"
            delalt "_Top Ranking Stars"
            delalt "_Twin Cobra II"
            delalt "_Twin Qix"
            ;;

        "SYS22")
            dl "SYS22.zip" "Namco System22"
            debug "System22"
            delmra "Ace Driver- Racing Evolution (World, AD2).mra"
            delmra "Ace Driver- Victory Lap (World, ADV2 Ver.B).mra"
            delmra "Air Combat 22 (Japan, ACS1 Ver.B).mra"
            delmra "Alpine Racer (World, AR2 Ver.D).mra"
            delmra "Alpine Racer 2 (World, ARS2 Ver.B).mra"
            delmra "Alpine Surfer (World, AF2 Ver.A).mra"
            delmra "Aqua Jet (World, AJ2 Ver.B).mra"
            delmra "Armadillo Racing (World, AM2 Ver.A).mra"
            delmra "Cyber Commando (Japan, CY1).mra"
            delmra "Cyber Cycles (World, CB2 Ver.C).mra"
            delmra "Dirt Dash (World, DT2 Ver.C).mra"
            delmra "Prop Cycle (World, PR2 Ver.A).mra"
            delmra "Rave Racer (World, RV2 Ver.B).mra"
            delmra "Ridge Racer (World, RR2 Ver.B).mra"
            delmra "Ridge Racer (World, RR2).mra"
            delmra "Ridge Racer 2 (World, RRS2).mra"
            delmra "Time Crisis (World, TS2 Ver.B).mra"
            delmra "Tokyo Wars (World, TW2 Ver.A).mra"

            delrbf "XNSUPER22_*.rbf"
            delrbf "XNSYSTEM22_*.rbf"
            delalt "_Ace Driver- Racing Evolution"
            delalt "_Ace Driver- Victory Lap"
            delalt "_Ace Driver- Victory Lap (World, ADV2 Ver.B)"
            delalt "_Air Combat 22"
            delalt "_Alpine Racer"
            delalt "_Alpine Racer 2"
            delalt "_Alpine Surfer"
            delalt "_Aqua Jet"
            delalt "_Armadillo Racing"
            delalt "_Cyber Commando"
            delalt "_Cyber Cycles"
            delalt "_Dirt Dash"
            delalt "_Prop Cycle"
            delalt "_Rave Racer"
            delalt "_Ridge Racer"
            delalt "_Ridge Racer 2"
            delalt "_Time Crisis"
            delalt "_Tokyo Wars"
            ;;

        "SegaS32")
            dl "SegaS32.zip" "Sega System 32"
            debug "goldenaxe2 removal"
            delrbf "s32GoldenAxe.rbf"
            delrbf "SegaSystem32_*.rbf"
            delalt "_Golden Axe The Revenge of Death Adder"
            debug "Sega System12"
            delmra "Alien3 The Gun (World).mra"
            delmra "Arabian Fight (World).mra"
            delmra "Burning Rival (World).mra"
            delmra "Dark Edge (World).mra"
            delmra "Golden Axe The Revenge of Death Adder (World, Rev B).mra"
            delmra "Holosseum (US, Rev A).mra"
            delmra "Jurassic Park (World, Rev A).mra"
            delmra "Rad Rally (World).mra"
            delmra "Slip Stream (Brazil 950515).mra"
            delmra "Spider-Man The Videogame (World).mra"
            delmra "Super Visual Football European Sega Cup (Rev A).mra"
            delmra "Super Visual Soccer Sega Cup (US, Rev A).mra"
            delmra "The J.League 1994 (Japan).mra"
            delalt "_Alien3 The Gun"
            delalt "_Arabian Fight"
            delalt "_Burning Rival"
            delalt "_Dark Edge"
            delalt "_Golden Axe The Revenge of Death Adder"
            delalt "_Holosseum"
            delalt "_Jurassic Park"
            delalt "_Rad Rally"
            delalt "_Slip Stream"
            delalt "_Spider-Man The Videogame"
            delalt "_Super Visual Football European Sega Cup"
            delalt "_Super Visual Soccer Sega Cup"
            delalt "_The J.League 1994"
            ;;

        "res")
            dl "res.zip" "Neogeo / IremM92 Turbo mras"
            ;;

        "Argus")
            dl "Argus.zip" "Argus"
            debug "The legend of Kage"
            delmra "The Legend of Kage (bootleg set 1).mra"
            delrbf "LegendOfKage_*.rbf"
            delalt "_The legend of Kage"
            ;;

        "asterix")
            dl "asterix.zip" "Asterix"
            debug "Asterix"
            delmra "Asterix (FF ver EAD).mra"
            delrbf "ffasterix_*.rbf"
            delrbf "asterix_*.rbf"
            delalt "_Asterix"
            ;;

        "Atari")
            dl "Atari.zip" "Atari"
            delmra "Cloak & Dagger (rev 5).mra"
            delmra "Marble Madness II (prototype).mra"
            delmra "Millipede.mra"
            delmra "Paperboy (rev 3).mra"
            delrbf "CloakAndDagger_*.rbf"
            delrbf "MarbleMadness2.rbf"
            delrbf "Millipede_*.rbf"
            delrbf "Paperboy_*.rbf"
            delalt "_Cloak & Dagger"
            delalt "_Marble Madness II"
            delalt "_Millipede"
            delalt "_Paperboy"
            ;;

        "Banpresto")
            dl "Banpresto.zip" "Banpresto 68000"
            debug "Banpresto"
            delmra "Mazinger Z (Japan) (Coc).mra"
            delmra "Bishoujo Senshi Sailor Moon (Version 95-03-22B, Japan) (Coc).mra"
            delmra "Akuu Gallet (Japan) (Coc).mra"
            delrbf "sailormn_mister_*.rbf"
            delrbf "mazinger_mister_*.rbf"
            delrbf "agallet_mister_*.rbf"
            delalt "_Pretty Soldier Sailor Moon"
            delalt "_Mazinger Z"
            delalt "_Air Gallet"

            ;;

        "Batsugun")
            dl "Batsugun.zip" "Batsugun"
            debug "Batsugun"
            delmra "Batsugun.mra"
            delrbf "Batsugun_*.rbf"
            delalt "_Batsugun"
            ;;

        "blahm1d_lkage")
            dl "blahm1d_lkage.zip" "The legend of Kage"
            debug "The legend of Kage"
            delmra "The Legend of Kage (bootleg set 1).mra"
            delrbf "LegendOfKage_*.rbf"
            delalt "_The legend of Kage"
            ;;

        "blahm1d_NARC")
            dl "blahm1d_NARC.zip" "NARC"
            debug "NARC"
            delmra "Narc (rev 7.00) [DDR3 v9].mra"
            delrbf "Arcade-NARC-v9.rbf"
            delalt "_NARC"
            ;;

        "blahm1d_Rampage")
            dl "blahm1d_Rampage.zip" "Rampage World Tour"
            debug "Rampage World Tour"
            delmra "Rampage World Tour.mra"
            delrbf "RampageWT-2E.rbf"
            delalt "_Rampage World Tour"
            ;;

        "Breakthru")
            dl "Breakthru.zip" "Breakthru"
            debug "Breakthru"
            delmra "Break Thru (World).mra"
            delrbf "xnbrkthru_*.rbf"
            delalt "_Breakthru"
            ;;

        "BuckRodgers")
            dl "BuckRodgers.zip" "BuckRodgers"
            debug "BuckRodgers"
            delmra "Buck Rogers Planet of Zoom (not encrypted, set 1).mra"
            delrbf "SegaVCO_*.rbf"
            delalt "_Buck Rogers Planet of Zoom"
            ;;

        "Bucky")
            dl "Bucky.zip" "Bucky O'Hare"

            debug "Bucky"
            delmra "Bucky O'Hare.mra"
            delrbf "Bucky_*.rbf"
            delalt "_Bucky O'Hare"
            ;;

        "Cave68K")
            dl "Cave68K.zip" "Cave68K"
            delrbf "cave_*.rbf"
            ;;

        "DECOCassette")
            dl "DECOCassette.zip" "Deco Cassette"
            debug "EmpireCity"
            delmra "Tornado (DECO).mra"
            delmra "The Tower (DECO).mra"
            delmra "Terranean (DECO).mra"
            delmra "Sweet Heart (DECO).mra"
            delmra "Super Doubles Tennis (DECO).mra"
            delmra "Super Astro Fighter (DECO).mra"
            delmra "Skater (DECO).mra"
            delmra "Scrum Try (set 2) (DECO).mra"
            delmra "Scrum Try (DECO).mra"
            delmra "Rootin' Tootin' (DECO).mra"
            delmra "Pro Tennis (Japan) (DECO).mra"
            delmra "Pro Tennis (DECO).mra"
            delmra "Pro Soccer (Japan) (DECO).mra"
            delmra "Pro Soccer (DECO).mra"
            delmra "Pro Golf (Japan) (DECO).mra"
            delmra "Pro Golf (DECO).mra"
            delmra "Pro Bowling (DECO).mra"
            delmra "Peter Pepper's Ice Cream Factory (set 2) (DECO).mra"
            delmra "Peter Pepper's Ice Cream Factory (DECO).mra"
            delmra "Oozumou - Grand Sumo (DECO).mra"
            delmra "Ocean to Ocean (Japan) (DECO).mra"
            delmra "Ocean to Ocean (DECO).mra"
            delmra "Night Star (set 2) (DECO).mra"
            delmra "Night Star (DECO).mra"
            delmra "Night Slashers (Japan Rev 1.2, DE-0397-0 PCB).mra"
            delmra "Nebula (DECO).mra"
            delmra "Mission-X (DECO).mra"
            delmra "Manhattan (Japan) (DECO).mra"
            delmra "Lucky Poker (DECO).mra"
            delmra "Lock'n'Chase (Japan) (DECO).mra"
            delmra "Lock'n'Chase (DECO).mra"
            delmra "La-Pa-Pa (DECO).mra"
            delmra "Highway Chase (DECO).mra"
            delmra "Hamburger (Japan) (DECO).mra"
            delmra "Graplop (Prototype) (DECO).mra"
            delmra "Graplop (Japan) (DECO).mra"
            delmra "Flying Ball (DECO).mra"
            delmra "Flash Boy (DECO).mra"
            delmra "Fishing (Japan) (DECO).mra"
            delmra "Fighting Ice Hockey (DECO).mra"
            delmra "DS Telejan (DECO).mra"
            delmra "Disco No.1 (DECO).mra"
            delmra "DECO Test Tape (DECO).mra"
            delmra "DECO Darksoft Multigame (v16) (DECO).mra"
            delmra "DECO Darksoft Multigame (v15) (DECO).mra"
            delmra "DECO Darksoft Multigame (DECO).mra"
            delmra "Cluster Buster (DECO).mra"
            delmra "Burnin Rubber (set 2) (DECO).mra"
            delmra "Burnin Rubber (Japan) (DECO).mra"
            delmra "Burger Time (DECO).mra"
            delmra "Bump 'n' Jump (DECO).mra"
            delmra "Boulder Dash (DECO).mra"
            delmra "Astro Fantasia (DECO).mra"
            delmra "Angler Dangler (DECO).mra"
            delmra "18 Challenge Pro Golf (DECO).mra"
            delrbf "DECOCassette_*.rbf"
            delalt "_Deco-Cassette"
            ;;

            "Dogyuun")
            dl "Dogyuun.zip" "Dogyuun"
            debug "Dogyuun"
            delmra "Dogyuun.mra"
            delrbf "Dogyuun.rbf"
            delalt "_Dogyuun"
            ;;

            "EmpireCity")
            dl "EmpireCity.zip" "EmpireCity"
            debug "EmpireCity"
            delmra "Empire City.mra"
            delrbf "empirecity_*.rbf"
            delalt "_Empire City"
            ;;

            "Gaelco")
            dl "Gaelco.zip" "Gaelco"
            debug "Gaelco"
            delmra "World Rally Championship (set 2).mra"
            delmra "Thunder Hoop.mra"
            delmra "Thunder Hoop (ver. 1, checksum 02a09f7d).mra"
            delmra "TH Strikes Back.mra"
            delmra "Squash.mra"
            delmra "Squash (World, ver. 1.0, checksum 015aef61).mra"
            delmra "Glass.mra"
            delmra "Alligator Hunt.mra"
            delrbf "wrally.rbf"
            delrbf "jtthundr.rbf"
            delrbf "jtthoop2.rbf"
            delrbf "jtthoop.rbf"
            delrbf "jtsquash.rbf"
            delrbf "jtaligator.rbf"
            delrbf "glass_*.rbf"
            delalt "_Alligator Hunt"
            delalt "_Biomechanical Toy"
            delalt "_Glass"
            delalt "_Squash"
            delalt "_TH Strikes Back"
            delalt "_Thunder Hoop"
            delalt "_World Rally Championship"
            ;;

            "GrindStormer")
            dl "GrindStormer.zip" "GrindStormer"
            debug "GrindStormer"
            delmra "Grind Stormer.mra"
            delrbf "GrindStormer_*.rbf"
            delalt "_Grind Stormer"
            ;;

            "Guardians")
            dl "Guardians.zip" "Guardians"
            debug "Guardians"
            delmra "Guardians - Denjin Makai II (P-FG01-1 PCB).mra"
            delrbf "Guardians_*.rbf"
            delalt "_Guardians"
            ;;

            "Ikki")
            dl "Ikki.zip" "Ikki"
            debug "Ikki"
            delmra "Ikki.mra"
            delmra "BanBam.mra"
            delmra "Markham.mra"
            delmra "Strength & Skill.mra"
            delrbf "Ikki*.rbf"
            delalt "_Ikki"
            ;;

            "jlrh_OperWolf")
            dl "jlrh_OperWolf.zip" "Operation Wolf"
            delmra "Operation Wolf (World, rev 2, set 1).mra"
            delrbf "opwolf_*.rbf"
            delalt "_Operation Wolf"
            ;;

            "Kaneko")
            dl "Kaneko.zip" "Kaneko Super Nova"
            delmra "Cyvern - The Dragon Weapons (US).mra"
            delmra "Gals Panic 4 (Europe).mra"
            delmra "Gals Panic DX (Asia).mra"
            delmra "Gals Panic EX (Korea).mra"
            delmra "Gals Panic S - Extra Edition (Europe, revision 1).mra"
            delmra "Gals Panic S2 (Europe, version 3).mra"
            delmra "Gals Panic S3 (Japan).mra"
            delmra "Gals Panic SU (Korea, version 5).mra"
            delmra "Guts'n (Japan).mra"
            delmra "Jan Jan Paradise 2.mra"
            delmra "Jan Jan Paradise.mra"
            delmra "Panic Street (Japan).mra"
            delmra "Puzz Loop (Europe, v0.94).mra"
            delmra "Saru-Kani-Hamu-Zou (Japan).mra"
            delmra "Sen-Know (Japan).mra"
            delmra "Sengeki Striker (Asia).mra"
            delmra "Tel Jan.mra"
            delmra "VS Block Breaker (Europe).mra"
            delmra "VS Mahjong Otome Ryouran (revision 2).mra"
            delrbf "SKNS_*.rbf"
            delalt "_Cyvern - The Dragon Weapons"
            delalt "_Gals Panic 4"
            delalt "_Gals Panic DX"
            delalt "_Gals Panic EX"
            delalt "_Gals Panic S - Extra Edition"
            delalt "_Gals Panic S2"
            delalt "_Gals Panic S3"
            delalt "_Gals Panic SU"
            delalt "_Guts'n"
            delalt "_Jan Jan Paradise 2"
            delalt "_Jan Jan Paradise"
            delalt "_Panic Street"
            delalt "_Puzz Loop"
            delalt "_Saru-Kani-Hamu-Zou"
            delalt "_Sen-Know"
            delalt "_Sengeki Striker"
            delalt "_Tel Jan"
            delalt "_VS Block Breaker"
            delalt "_VS Mahjong Otome Ryouran"
            ;;

            "Kaneko16")
            dl "Kaneko16.zip" "Kaneko 16"
            delmra "Blaze On (Japan).mra"
            delmra "Explosive Breaker (World).mra"
            delmra "Magical Crystals (World, 92-01-10).mra"
            delmra "Wing Force (Japan, prototype).mra"
            delrbf "Kaneko16_*.rbf"
            delalt "_Blaze On"
            delalt "_Explosive Breaker"
            delalt "_Magical Crystals"
            delalt "_Wing Force"
            ;;

            "KickAndRun")
            dl "KickAndRun.zip" "KickAndRun"
            delmra "kicknrun.mra"
            delrbf "KickAndRun_*.rbf"
            delalt "_kicknrun"
            ;;

            "MegaPlay")
            dl "MegaPlay.zip" "SEGA Megaplay"
            delmra "Sega Mega Play - 4 Cart Test.mra"
            delmra "Sega Mega Play - Bio-hazard Battle.mra"
            delmra "Sega Mega Play - Columns III.mra"
            delmra "Sega Mega Play - Golden Axe II (Rev B).mra"
            delmra "Sega Mega Play - Golden Axe II.mra"
            delmra "Sega Mega Play - Grand Slam.mra"
            delmra "Sega Mega Play - Gunstar Heroes.mra"
            delmra "Sega Mega Play - Mazin Wars.mra"
            delmra "Sega Mega Play - Shinobi III.mra"
            delmra "Sega Mega Play - Sonic The Hedgehog 2.mra"
            delmra "Sega Mega Play - Sonic The Hedgehog.mra"
            delmra "Sega Mega Play - Streets of Rage II.mra"
            delmra "Sega Mega Play - Tecmo World Cup.mra"
            delrbf "MegaPlay_*.rbf"
            delalt "_Sega Mega Play - 4 Cart Test"
            delalt "_Sega Mega Play - Bio-hazard Battle"
            delalt "_Sega Mega Play - Columns III"
            delalt "_Sega Mega Play - Golden Axe II"
            delalt "_Sega Mega Play - Grand Slam"
            delalt "_Sega Mega Play - Gunstar Heroes"
            delalt "_Sega Mega Play - Mazin Wars"
            delalt "_Sega Mega Play - Shinobi III"
            delalt "_Sega Mega Play - Sonic The Hedgehog 2"
            delalt "_Sega Mega Play - Sonic The Hedgehog"
            delalt "_Sega Mega Play - Streets of Rage II"
            delalt "_Sega Mega Play - Tecmo World Cup"
            ;;

            "SegaG80")
            dl "SegaG80.zip" "SEGA G80 correct core"
            delmra "005.mra"
            delmra "Astro Blaster.mra"
            delmra "Monster Bash.mra"
            delmra "Pig Newton.mra"
            delmra "Sindbad Mystery.mra"
            delmra "Space Odyssey.mra"
            delmra "Star Trek.mra"
            delmra "Tac-Scan.mra"
            delrbf "SegaG80_*.rbf"
            delalt "_005"
            delalt "_Astro Blaster"
            delalt "_Monster Bash"
            delalt "_Pig Newton"
            delalt "_Sindbad Mystery"
            delalt "_Space Odyssey"
            delalt "_Star Trek"
            delalt "_Tac-Scan"
            ;;

            "SegaS24")
            dl "SegaS24.zip" "Sega System 24"
            delmra "Bonanza Bros.mra"
            delmra "Crack Down.mra"
            delmra "Gain Ground.mra"
            delmra "Hot Rod.mra"
            delmra "Rough Racer.mra"
            delmra "Scramble Spirits.mra"
            delrbf "segas24_*.rbf"
            delalt "_Bonanza Bros"
            delalt "_Crack Down"
            delalt "_Gain Ground"
            delalt "_Hot Rod"
            delalt "_Rough Racer"
            delalt "_Scramble Spirits"
            ;;

            "SFTM")
            dl "SFTM.zip" "Street Fighter The Movie"
            delmra "Street Fighter - The Movie (v1.12).mra"
            delalt "_Street Fighter - The Movie"
            delrbf "ITech32_*.rbf"
            ;;

            "sms")
            dl "sms.zip" "SMS Sega System-E"
            delrbf "SMS_*.rbf"
            ;;

            "Spider-Man")
            dl "Spider-Man.zip" "Spider man the video game"
            delmra "Holosseum (US, Rev A).mra"
            delmra "Spider-Man The Videogame (World).mra"
            delrbf "SegaS32.rbf"
            delalt "_Holosseum"
            delalt "_Spider-Man The Videogame"
            ;;

            "SuperOffroad")
            dl "SuperOffroad.zip" "Super Off Road"
            delmra "PigOut.mra"
            delmra "SuperOffRoad.mra"
            delmra "TrackPak.mra"
            delrbf "SuperOffRoad_*.rbf"
            delalt "_PigOut"
            delalt "_SuperOffRoad"
            delalt "_TrackPak"
            ;;

            "taitosj")
            dl "taitosj.zip" "Taito SJ"
            delmra "Jungle Hunt (US).mra"
            delmra "Pirate Pete.mra"
            delmra "jetpac_sj.mra"
            delalt "_Jungle Hunt"
            delalt "_Pirate Pete"
            delalt "_jetpac_sj"
            ;;

            "T-Unit")
            dl "T-Unit.zip" "Midway T-Unit"
            delmra "Judge Dredd (rev TA1 7-12-92, location test).mra"
            delmra "Mortal Kombat (rev 5.0 T-Unit 03-19-93).mra"
            delmra "Mortal Kombat II (rev L3.1).mra"
            delmra "NBA Jam (rev 3.01 4-07-93).mra"
            delmra "NBA Jam Tournament Edition (rev 4.0 3-23-94).mra"
            delrbf "Arcade-TUnit-CRT-Adjust.rbf"
            delalt "_Judge Dredd"
            delalt "_Mortal Kombat"
            delalt "_Mortal Kombat II"
            delalt "_NBA Jam"
            delalt "_NBA Jam Tournament Edition"
            ;;

            "TwinHawk")
            dl "TwinHawk.zip" "TwinHawk/Daisenpu"
            delmra "Twin Hawk (World).mra"
            delrbf "TwinHawk_*.rbf"
            delalt "_Twin Hawk"
            ;;

            "Universal")
            dl "Universal.zip" "Universal"
            delmra "American Soccer.mra"
            delmra "Do! Run Run.mra"
            delmra "Indoor Soccer.mra"
            delmra "Jumping Jack.mra"
            delmra "Kick Rider.mra"
            delmra "Mr. Do! vs. Unicorns.mra"
            delmra "Mr. Do's Castle.mra"
            delmra "Mr. Do's Wild Ride.mra"
            delmra "Super Pierrot.mra"
            delrbf "Universal_DoCastle.rbf"
            delalt "_American Soccer"
            delalt "_Do! Run Run"
            delalt "_Indoor Soccer"
            delalt "_Jumping Jack"
            delalt "_Kick Rider"
            delalt "_Mr. Do! vs. Unicorns"
            delalt "_Mr. Do's Castle"
            delalt "_Mr. Do's Wild Ride"
            delalt "_Super Pierrot"
            ;;

            "KillerInstinct")
            dl "KillerInstinct.zip" "Killer Instinct"
            delmra "Killer Instinct 2.mra"
            delmra "Killer Instinct.mra"
            delrbf "KillerInstinct_*.rbf"
            delalt "_Killer Instinct 2"
            delalt "_Killer Instinct"
            ;;

            "CaveCV1K")
            dl "CaveCV1K.zip" "Cave CV1K"
            debug "Cave CV1K"
            delmra "Akai Katana*.mra"
            delmra "Deathsmiles*.mra"
            delmra "DoDonPachi Dai-Fukkatsu*.mra"
            delmra "DoDonPachi SaiDaiOuJou*.mra"
            delmra "Espgaluda II*.mra"
            delmra "Flying shark (Slop*.mra"
            delmra "Ibara*.mra"
            delmra "Muchi Muchi Pork*.mra"
            delmra "Mushihime-Sama*.mra"
            delmra "Pink Sweets*.mra"
            delmra "Puzzle! Mushihime-Tama*.mra"
            delrbf "ikacore_CV1k_*.rbf"
            delalt "_Akai Katana"
            delalt "_Deathsmiles"
            delalt "_DoDonPachi Dai-Fukkatsu"
            delalt "_DoDonPachi SaiDaiOuJou"
            delalt "_Espgaluda II"
            delalt "_Ibara"
            delalt "_Muchi Muchi Pork!"
            delalt "_Mushihime-Sama"
            delalt "_Mushihime-Sama Futari"
            delalt "_Pink Sweets Ibara Sorekara"
            delalt "_Puzzle! Mushihime-Tama"
            ;;

            "EscapeRobotMonster")
            dl "EscapeRobotMonster.zip" "Escape From The Planet of the robot monsters"
            delmra "Escape from the Planet of the Robot Monsters (set 1).mra"
            delrbf "Escape_*.rbf"
            delalt "_Escape from the Planet of the Robot Monsters"
            ;;




            "EscKids")
            dl "EscKids.zip" "Escape Kids"
            delmra "Escape Kids.mra"
            delrbf "EscapeKids_*.rbf"
            delalt "_Escape Kids"
            ;;

            "SpaceHarrier")
            dl "SpaceHarrier.zip" "Space Harrier"
            delmra "Hang-On.mra"
            delmra "Space Harrier (Rev A, 8751 315-5163A).mra"
            delrbf "SegaSpaceHarrier_*.rbf"
            delalt "_Hang-On"
            delalt "_Space Harrier"
            ;;

            "XYBots")
            dl "XYBots.zip" "XY Bots"
            delmra "Xybots.mra"
            delrbf "Xybots_*.rbf"
            delalt "_Xybots"
            ;;

            "SegaYBoard")
            dl "SegaYBoard.zip" "Sega YBoard"
            delmra "G-LOC Air Battle.mra"
            delmra "G-LOC R360.mra"
            delmra "Galaxy Force II.mra"
            delmra "Power Drift.mra"
            delmra "Rail Chase.mra"
            delmra "Strike Fighter.mra"
            delrbf "SegaYBoard_*.rbf"
            delalt "_G-LOC Air Battle"
            delalt "_G-LOC R360"
            delalt "_Galaxy Force II"
            delalt "_Power Drift"
            delalt "_Rail Chase"
            delalt "_Strike Fighter"
            ;;

            "HardDrivin")
            dl "HardDrivin.zip" "Hard Drivin'"
            delmra "Hard Drivin' (Cockpit, rev 7).mra"
            delrbf "HardDrivin_cockpit.rbf"
            delalt "_Hard Drivin'"
            ;;

            "RaceDrivin")
            dl "RaceDrivin.zip" "Race Drivin'"
            debug "Race Drivin'"
            delmra "Race Drivin' (Cockpit, rev 5).mra"
            delrbf "RaceDrivin_cockpit_*.rbf"
            delalt "_Race Drivin'"
            ;;

            "Jaleco MS32")
            dl "JalecoMS32.zip" "Jaleco MS32"
            debug "Jaleco MS32"
            delmra "Best Bout Boxing (ver 1.3).mra"
            delmra "Desert War - Wangan Sensou (ver 1.0).mra"
            delmra "Gratia - Second Earth (ver 1.0, 92047-01 version).mra"
            delmra "Hayaoshi Quiz Grand Champion Taikai.mra"
            delmra "Hayaoshi Quiz Nettou Namahousou (ver 1.5).mra"
            delmra "Idol Janshi Suchie-Pai II (ver 1.1).mra"
            delmra "Mahjong Angel Kiss (ver 1.0, 92047-01 version).mra"
            delmra "P-47 Aces (ver 1.1).mra"
            delmra "Ryuusei Janshi Kirara Star (ver 1.0, 92047-01 version).mra"
            delmra "Tetris Plus (ver 1.0).mra"
            delmra "Tetris Plus 2 (ver 1.0, MegaSystem 32 Version).mra"
            delmra "The Game Paradise - Master of Shooting! (ver 1.0).mra"
            delmra "Vs. Janshi Brandnew Stars (Ver 1.1, MegaSystem 32 Version).mra"
            delmra "World PK Soccer V2 (ver 1.1).mra"
            delrbf "JalecoMS32_*.rbf"
            delalt "_Best Bout Boxing"
            delalt "_Desert War - Wangan Sensou"
            delalt "_Gratia - Second Earth"
            delalt "_Hayaoshi Quiz Grand Champion Taika"
            delalt "_Hayaoshi Quiz Nettou Namahousou"
            delalt "_Idol Janshi Suchie-Pai II"
            delalt "_Mahjong Angel Kiss"
            delalt "_P-47 Aces"
            delalt "_Ryuusei Janshi Kirara Star"
            delalt "_Tetris Plus"
            delalt "_Tetris Plus 2"
            delalt "_The Game Paradise - Master of Shooting!"
            delalt "_Vs. Janshi Brandnew Stars"
            delalt "_World PK Soccer V2"
            ;;

            "OutRunners")
            dl "Outrunners.zip" "OutRunners"
            debug "OutRunners"
            delmra "OutRunners.mra"
            delrbf "SegaSystem32Multi_*"
            delalt "_Outrunners"
            ;;

            "MadGear")
            dl "MadGear.zip" "MadGear/LED Storm"
            debug "MadGear"
            delmra "Mad Gear (US).mra"
            delmra "Led Storm Rally 2011 (World).mra"
            delmra "Last Duel (US New Ver.).mra"
            delrbf "madgear_*.rbf"
            delrbf "lastduel_*.rbf"
            delalt "_Mad Gear"
            delalt "_Led Storm Rally 2011"
            delalt "_Last Duel"
            ;;

            "Blasteroids")
            dl "Blasteroids.zip" "Blasteroids"
            debug "Blasteroids"
            delmra "Blasteroids.mra"
            delalt "_Blasteroids"
            ;;

            "Badlands")
            dl "Badlands.zip" "Badlands"
            debug "Badlands"
            delmra "Badlands.mra"
            delalt "_Badlands"
            ;;

            "MrDo")
            dl "MrDo.zip" "Mr Do games"
            debug "MrDo"
            delmra "Do! Run Run.mra"
            delmra "Mr. Do's Wild Ride.mra"
            delmra "Mr. Do's Castle.mra"
            delrbf "DoCastle_*.rbf"
            delalt "_Do! Run Run"
            delalt "_Mr. Do's Wild Ride"
            delalt "_Mr. Do's Castle"
            ;;

            "TaitoAsuka")
            dl "TaitoAsuka.zip" "TaitoAsuka"
            debug "TaitoAsuka"
            delmra "Asuka & Asuka (World).mra"
            delmra "Asuka & Asuka (World, bazset).mra"
            delmra "Bonze Adventure (World, rev 1).mra"
            delmra "Bonze Adventure (World, bazset).mra"
            delmra "Cadash (World).mra"
            delmra "Cadash (World, bazset).mra"
            delmra "Galmedes (Japan).mra"
            delmra "Galmedes (Japan, bazset).mra"
            delmra "Kokontouzai Eto Monogatari (Japan).mra"
            delmra "Maze of Flott (Japan).mra"
            delmra "Maze of Flott (Japan, bazset).mra"
            delmra "U.N. Defense Force - Earth Joker (US-Japan, set 1).mra"
            delmra "U.N. Defense Force - Earth Joker (US-Japan, set 1, bazset).mra"

            delrbf "BonzeAdventure_*.rbf"
            delrbf "Asuka_*.rbf"
            delrbf "Cadash_*.rbf"
            delrbf "EarthJoker_*.rbf"
            delrbf "MazeOfFlott_*.rbf"
            delalt "_Asuka & Asuka"
            delalt "_Bonze Adventure"
            delalt "_Cadash"
            delalt "_Galmedes"
            delalt "_Maze of Flott"
            delalt "_U.N. Defense Force - Earth Joker"
            ;;

            "NamcoClassicCollection")
            dl "NamcoClassicCollection.zip" "Namco Classic Collection"
            debug "Namco Classic Collection"
            delmra "Namco Classic Collection Vol.1.mra"
            delmra "Namco Classic Collection Vol.2.mra"
            delrbf "NamcoND1_*.rbf"
            delalt "_Namco Classic Collection"
            ;;

            "LegendOfMakai")
            dl "LegendOfMakai.zip" "LegendOfMakai"
            debug "LegendOfMakai"
            delmra "Legend of Makai (World).mra"
            delrbf "JalecoMS1Z_*.rbf"
            delalt "_Legend of Makai"
            ;;

            "NMK16")
            dl "NMK16.zip" "NMK16"
            debug "NMK16"
            delmra "Acrobat Mission.mra"
            delmra "Air Attack (set 1).mra"
            delmra "Bio-ship Paladin.mra"
            delmra "Black Heart.mra"
            delmra "Bombjack Twin (set 1).mra"
            delmra "Bubble 2000.mra"
            delmra "Dolmen.mra"
            delmra "Guardian Storm (horizontal, not encrypted).mra"
            delmra "GunNail (28th May. 1992).mra"
            delmra "Hacha Mecha Fighter (19th Sep. 1991, protected, set 1).mra"
            delmra "Koutetsu Yousai Strahl (World).mra"
            delmra "Mang-Chi.mra"
            delmra "Many Block.mra"
            delmra "Nouryoku Koujou Iinkai.mra"
            delmra "Pop's Pop's.mra"
            delmra "Power Instinct (USA).mra"
            delmra "Puzzle World.mra"
            delmra "Rapid Hero (NMK).mra"
            delmra "Saboten Bombers (set 1).mra"
            delmra "Spectrum 2000 (vertical, Korea).mra"
            delmra "S.S. Mission.mra"
            delmra "Stagger I (Japan).mra"
            delmra "Super Spacefortress Macross - Chou-Jikuu Yousai Macross.mra"
            delmra "Super Spacefortress Macross II - Chou-Jikuu Yousai Macross II.mra"
            delmra "Task Force Harrier.mra"
            delmra "Thunder Dragon 2 (9th Nov. 1993).mra"
            delmra "Thunder Dragon (8th Jan. 1992, unprotected).mra"
            delmra "Tom Tom Magic.mra"
            delmra "Twin Action.mra"
            delmra "US AAF Mustang (25th May. 1990).mra"
            delmra "Vandyke (Japan).mra"
            delrbf "NMK16_Afega_*.rbf"
            delrbf "NMK16_Gunnail_*.rbf"
            delrbf "NMK16_Macross2_*.rbf"
            delrbf "NMK16_Raphero_*.rbf"
            delalt "_Acrobat Mission"
            delalt "_Air Attack"
            delalt "_Arcadia"
            delalt "_Bio-ship Paladin"
            delalt "_Black Heart"
            delalt "_Bombjack Twin"
            delalt "_Bubble 2000"
            delalt "_Dolmen"
            delalt "_Guardian Storm"
            delalt "_GunNail"
            delalt "_Hacha Mecha Fighter"
            delalt "_Koutetsu Yousai Strahl"
            delalt "_Mang-Chi"
            delalt "_Many Block"
            delalt "_Nouryoku Koujou Iinkai"
            delalt "_Pop's Pop's"
            delalt "_Power Instinct"
            delalt "_Puzzle World"
            delalt "_Rapid Hero"
            delalt "_Saboten Bombers"
            delalt "_Spectrum 2000"
            delalt "_S.S. Mission"
            delalt "_Stagger I"
            delalt "_Super Spacefortress Macross - Chou-Jikuu Yousai Macross"
            delalt "_Super Spacefortress Macross II"
            delalt "_Task Force Harrier"
            delalt "_Thunder Dragon 2"
            delalt "_Thunder Dragon"
            delalt "_Tom Tom Magic"
            delalt "_Twin Action"
            delalt "_US AAF Mustang"
            delalt "_Vandyke"
            ;;

            "Rampart")
            dl "Rampart.zip" "Rampart"
            debug "Rampart"
            delmra "Rampart.mra"
            delrbf "Rampart_*.rbf"
            delalt "_Rampart"
            ;;

            "Batman")
            dl "Batman.zip" "Batman"
            debug "Batman"
            delmra "Batman.mra"
            delrbf "Batman_*.rbf"
            delalt "_Batman"
            ;;

            "AtariG1")
            dl "AtariG1.zip" "AtariG1"
            debug "AtariG1"
            delmra "Hydra.mra"
            delmra "Pit Fighter (rev 9).mra"
            delrbf "Atari-G1_*.rbf"
            delalt "_Hydra"
            delalt "_Pit Fighter"
            ;;

            "KonamiGX")
            dl "KonamiGX.zip" "KonamiGX"
            debug "KonamiGX"
            delmra "Crazy Cross (ver EAA).mra"
            delmra "Daisu-Kiss (ver JAA).mra"
            delmra "Dragoon Might (ver AAB).mra"
            delmra "Fantastic Journey (ver EAA).mra"
            delmra "Konami's Open Golf Championship (ver EAE).mra"
            delmra "Lethal Enforcers II Gun Fighters (ver EAA).mra"
            delmra "Racin' Force (ver EAC).mra"
            delmra "Run and Gun 2 (ver UAA).mra"
            delmra "Rushing Heroes (ver UAB).mra"
            delmra "Salamander 2 (ver JAA).mra"
            delmra "Sexy Parodius (ver JAA).mra"
            delmra "Soccer Superstars (ver EAC).mra"
            delmra "Taisen Tokkae-dama (ver JAA).mra"
            delmra "Tokimeki Memorial Taisen Puzzle-dama (ver JAB).mra"
            delmra "Twin Bee Yahhoo! (ver JAA).mra"
            delmra "Winning Spike (ver EAA).mra"

            delrbf "KonamiGX_*.rbf"
            delrbf "KonamiGXT1_*.rbf"
            delrbf "KonamiGXT34_*.rbf"

            delalt "_Crazy Cross"
            delalt "_Daisu-Kiss"
            delalt "_Dragoon Might"
            delalt "_Fantastic Journey"
            delalt "_Konami's Open Golf Championship"
            delalt "_Lethal Enforcers II Gun Fighters"
            delalt "_Racin' Force"
            delalt "_Run and Gun 2"
            delalt "_Rushing Heroes"
            delalt "_Salamander 2"
            delalt "_Sexy Parodius"
            delalt "_Soccer Superstars"
            delalt "_Taisen Tokkae-dama"
            delalt "_Tokimeki Memorial Taisen Puzzle-dama"
            delalt "_Twin Bee Yahhoo!"
            delalt "_Versus Net Soccer"
            delalt "_Winning Spike"
            ;;

            "KonamiHornet")
            dl "KonamiHornet.zip" "KonamiHornet"
            debug "KonamiHornet"
            delmra "Gradius IV Fukkatsu (ver JAC).mra"

            delrbf "KonamiHornet_*.rbf"

            delalt "_Gradius IV Fukkatsu"
            ;;

           "StunRunner")
            dl "StunRunner.zip" "StunRunner"
            debug "StunRunner"
            delmra "S.T.U.N. Runner.mra"
            delrbf "StunRunner_*.rbf"
            delalt "_S.T.U.N. Runner"
            ;;

           "DrMicro")
            dl "DrMicro.zip" "Dr. Micro"
            debug "DrMicro"
            delmra "Dr. Micro.mra"
            delrbf "DrMicro_*.rbf"
            delalt "_Dr. Micro"
            ;;

            "NamcoSystem2")
            dl "NamcoSystem2.zip" "Namco System2"
            debug "NamcoSystem2"
            delmra "Assault (Rev B).mra"
            delmra "Bubble Trouble - Golly! Ghost! 2 (World, Rev B).mra"
            delmra "Burning Force (Japan, new version (Rev C)).mra"
            delmra "Cosmo Gang the Video (US).mra"
            delmra "Dirt Fox (Japan).mra"
            delmra "Dragon Saber (World, DO2).mra"
            delmra "Final Lap (Rev E).mra"
            delmra "Final Lap 2 (World, Rev B).mra"
            delmra "Final Lap 3 (World, Rev C).mra"
            delmra "Finest Hour (Japan).mra"
            delmra "Four Trax (World).mra"
            delmra "Golly! Ghost!.mra"
            delmra "Kyuukai Douchuuki (Japan, new version (Rev B)).mra"
            delmra "Lucky & Wild.mra"
            delmra "Marvel Land (Japan).mra"
            delmra "Metal Hawk (Rev C).mra"
            delmra "Mirai Ninja (Japan, set 1).mra"
            delmra "Ordyne (World).mra"
            delmra "Phelios.mra"
            delmra "Rolling Thunder 2.mra"
            delmra "Steel Gunner (Rev B).mra"
            delmra "Steel Gunner 2 (US).mra"
            delmra "Super World Stadium '92 (Japan).mra"
            delmra "Super World Stadium '93 (Japan).mra"
            delmra "Super World Stadium (Japan).mra"
            delmra "Suzuka 8 Hours (World, Rev C).mra"
            delmra "Suzuka 8 Hours 2 (World, Rev B).mra"
            delmra "Valkyrie no Densetsu (Japan).mra"
            delrbf "NamcoS2_*.rbf"
            delalt "_Assault"
            delalt "_Bubble Trouble - Golly! Ghost! 2"
            delalt "_Burning Force"
            delalt "_Cosmo Gang the Video"
            delalt "_Dirt Fox"
            delalt "_Dragon Saber"
            delalt "_Final Lap"
            delalt "_Final Lap 2"
            delalt "_Final Lap 3"
            delalt "_Finest Hour"
            delalt "_Four Trax"
            delalt "_Golly! Ghost!"
            delalt "_Kyuukai Douchuuki"
            delalt "_Lucky & Wild"
            delalt "_Marvel Land"
            delalt "_Metal Hawk"
            delalt "_Mirai Ninja"
            delalt "_Ordyne"
            delalt "_Phelios"
            delalt "_Rolling Thunder 2"
            delalt "_Steel Gunner"
            delalt "_Steel Gunner 2"
            delalt "_Super World Stadium '92"
            delalt "_Super World Stadium '93"
            delalt "_Super World Stadium"
            delalt "_Suzuka 8 Hours"
            delalt "_Suzuka 8 Hours 2"
            delalt "_Valkyrie no Densetsu"
            ;;

            "Jedi")
            dl "Jedi.zip" "Return of the Jedi"
            debug "Jedi"
            delmra "Return of the Jedi.mra"
            delrbf "Jedi_*.rbf"
            delalt "_Return of the Jedi"
            ;;

            "ChaseHQ")
            dl "ChaseHQ.zip" "ChaseHQ"
            debug "ChaseHQ"
            delmra "Chase HQ (World).mra"
            delrbf "Chase_HQ_*.rbf"
            delalt "_Chase HQ"
            ;;

            "NamcoB1")
            dl "NamcoB1.zip" "Namco B1"
            debug "NamcoB1"
            delmra "Great Sluggers '94.mra"
            delmra "Great Sluggers (Japan).mra"
            delmra "J-League Soccer V-Shoot (Japan).mra"
            delmra "Nebulas Ray (World, NR2).mra"
            delmra "Point Blank (World, GN2 Rev B, set 1).mra"
            delmra "Super World Stadium '95 (Japan).mra"
            delmra "Super World Stadium '96 (Japan).mra"
            delmra "Super World Stadium '97 (Japan).mra"
            delrbf "Namco_NB1_*.rbf"
            delalt "_Great Sluggers '94"
            delalt "_Nebulas Ray"
            delalt "_Point Blank"
            ;;

            "Tecmo16")
            dl "Tecmo16.zip" "Tecmo16"
            debug "Tecmo16"
            delmra "Final Star Force (US).mra"
            delmra "Ganbare Ginkun.mra"
            delmra "Riot (NMK).mra"
            delrbf "Tecmo16_*.rbf"
            delalt "_Final Star Force"
            delalt "_Riot"
            ;;

            "Deco8")
            dl "Deco8.zip" "Deco8"
            debug "Deco8"
            delmra "Captain Silver.mra"
            delmra "Cobra-Command.mra"
            delmra "Garyo Retsuden.mra"
            delmra "Gondomania.mra"
            delmra "Last Mission.mra"
            delmra "Meikyuu Hunter G.mra"
            delmra "Psycho-Nics Oscar.mra"
            delmra "Shackled.mra"
            delmra "SRD - Super Real Darwin.mra"
            delmra "The Real Ghostbusters.mra"

            delmra "SRD - Super Real Darwin (World).mra"
            delrbf "DEC8_*.rbf"
            delalt "_Captain Silver"
            delalt "_Cobra-Command"
            delalt "_Garyo Retsuden"
            delalt "_Gondomania"
            delalt "_Last Mission"
            delalt "_Meikyuu Hunter G"
            delalt "_Psycho-Nics Oscar"
            delalt "_Shackled"
            delalt "_SRD - Super Real Darwin"
            delalt "_SRD Super Real Darwin"
            ;;

            "KonamiGT")
            dl "KonamiGT.zip" "KonamiGT"
            debug "KonamiGT"
            delmra "Konami GT (FF, Konami, 1985).mra"
            delrbf "ffkonamigt_*.rbf"
            delalt "_Konami GT"
            ;;

            "WECLeMan")
            dl "WECLeMan.zip" "WECLeMan"
            debug "WECLeMan"
            delmra "WEC Le Mans 24 (FF, Konami, 1986).mra"
            delrbf "ffwecleman_*.rbf"
            delalt "_WEC Le Mans 24"
            ;;

            "Xexex")
            dl "Xexex.zip" "Xexex"
            debug "Xexex"
            delmra "Xexex (FF ver EAA).mra"
            delrbf "ffxexex_*.rbf"
            delalt "_Xexex"
            ;;

            "NightStriker")
            dl "NightStriker.zip" "NightStriker"
            debug "NightStriker"
            delmra "Night Striker (World).mra"
            delrbf "Night_Striker_*.rbf"
            delalt "_Night Striker"
            ;;

            "Simple156")
            dl "Simple156.zip" "Simple156"
            debug "Simple156"
            delmra "Party Time Gonta the Diver II - Ganbare! Gonta!! 2 (World Release).mra"
            delmra "Osman*.mra"
            delmra "Joe & Mac Returns*.mra"
            delmra "Heavy Smash*.mra"
            delmra "Charlie Ninja.mra"
            delmra "Chain Reaction*.mra"
            delrbf "Simple156_*.rbf"
            delalt "_Party Time Gonta the Diver II"
            delalt "_Osman"
            delalt "_Joe & Mac Returns"
            delalt "_Heavy Smash"
            delalt "_Charlie Ninja"
            delalt "_Chain Reaction"
            ;;

            "ViolentSorm")
            dl "ViolentSorm.zip" "ViolentSorm"
            debug "ViolentSorm"
            delmra "Violent Storm.mra"
            delrbf "VioStorm_*.rbf"
            delalt "_Violent Storm"
            ;;


            "SCI")
            dl "SCI.zip" "SCI"
            debug "SCI"
            delmra "SCI (World).mra"
            delrbf "SCI_*.rbf"
            delalt "_SCI"
            ;;

            "ContinentalCircus")
            dl "ContinentalCircus.zip" "ContinentalCircus"
            debug "ContinentalCircus"
            delmra "Continental Circus (World).mra"
            delrbf "Continental_Circus.rbf"
            delalt "_Continental Circus"
            ;;

            "KanekoFamily")
            dl "KanekoFamily.zip" "KanekoFamily"
            debug "KanekoFamily"
            delmra "1000 Miglia - Great 1000 Miles Rally.mra"
            delmra "Blood Warrior.mra"
            delmra "Bonk's Adventure (World).mra"
            delrbf "KanekoFamily_*.rbf"
            delrbf "BonksAdventure.rbf"
            delalt "_1000 Miglia - Great 1000 Miles Rally"
            delalt "_Blood Warrior"
            delalt "_Bonk's Adventure"
            ;;

            "ShogunWarriors")
            dl "ShogunWarriors.zip" "ShogunWarriors"
            debug "ShogunWarriors"
            delmra "Shogun Warriors (World).mra"
            delrbf "ShogunWarriors_*.rbf"
            delalt "_Shogun Warriors"
            ;;

            "MetamorphicForce")
            dl "MetamorphicForce.zip" "MetamorphicForce"
            debug "MetamorphicForce"
            delmra "Metamorphic Force (World ver EAA).mra"
            delrbf "metamorphicforce_*.rbf"
            delalt "_Metamorphic Force"
            ;;

            "Model2")
            dl "SegaModel2.zip" "SegaModel2"
            debug "SegaModel2"
            delmra "Daytona USA (Revision A).mra"
            delmra "Desert Tank.mra"
            delmra "Virtua Cop (Revision A).mra"
            delrbf "Model2_*.rbf"
            delrbf "Model2A_*.rbf"
            delrbf "Model2C_*.rbf"
            delalt "_Daytona USA"
            delalt "_Desert Tank"
            delalt "_Virtua Cop"
            ;;

            "ZeroTeam")
            dl "ZeroTeam.zip" "ZeroTeam"
            debug "ZeroTeam"
            delmra "Zero Team USA.mra"
            delrbf "ZeroTeam_*.rbf"
            delalt "_Zero Team*"
            ;;

            "KickleCubicle")
            dl "KickleCubicle.zip" "KickleCubicle"
            debug "KickleCubicle"
            delmra "Kickle Cubicle (English title).mra"
            delmra "Meikyu Jima (Japan).mra"
            delrbf "kickle_*.rbf"
            delalt "_Kickle Cubicle"
            ;;

            "Alpha68K")
            dl "Alpha68K.zip" "Alpha68K"
            debug "Alpha68K"
            delmra "Kyros.mra"
            delmra "Super Stingray (Japan).mra"
            delrbf "Alpha68kN.rbf"
            delalt "_Kyros"
            delalt "_Super Stingray (Japan)"
            ;;

            "Appoooh")
            dl "Appoooh.zip" "Appoooh"
            debug "Appoooh"
            delmra "Appoooh.mra"
            delmra "Robo Wres 2001.mra"
            delrbf "Arcade-Appoooh_*.rbf"
            delrbf "Appoooh_*.rbf"
            delalt "_Appoooh"
            delalt "_Robo Wres 2001"
            ;;

            "JuezhanTianhuang")
            dl "JuezhanTianhuang.zip" "JuezhanTianhuang"
            debug "JuezhanTianhuang"
            delmra "Juezhan Tianhuang.mra"
            delrbf "Juezhan_Tianhuang_*.rbf"
            delalt "_Juezhan Tianhuang"
            ;;

            "PGM2")
            dl "PGM2.zip" "PGM2"
            debug "PGM2"
            delmra "DoDonPachi Dai-Ou-Jou Tamashii (V201, China).mra"
            delmra "Knights of Valour 2 New Legend (V302, Oversea).mra"
            delmra "Knights of Valour 3 (V104, China, Hong Kong, Taiwan).mra"
            delmra "Oriental Legend 2 (V104, Oversea).mra"
            delmra "The King of Fighters '98 - Ultimate Match HERO (China, V100, 09-08-23).mra"
            delrbf "PGM2_*.rbf"
            delalt "_DoDonPachi Dai-Ou-Jou Tamashii"
            delalt "_Knights of Valour 2 New Legend"
            delalt "_Knights of Valour 3"
            delalt "_Oriental Legend 2"
            delalt "_The King of Fighters '98 - Ultimate Match HERO"
            ;;

            "PC10")
            dl "PC10.zip" "PC10"
            debug "PC10"
            delmra "1942 (PlayChoice-10).mra"
            delmra "Balloon Fight (PlayChoice-10).mra"
            delmra "Baseball (PlayChoice-10).mra"
            delmra "Baseball Stars- Be a Champ! (PlayChoice-10).mra"
            delmra "Bases Loaded (Prototype, PlayChoice-10).mra"
            delmra "Captain Sky Hawk (PlayChoice-10).mra"
            delmra "Castlevania (PlayChoice-10).mra"
            delmra "Chip'n Dale- Rescue Rangers (PlayChoice-10).mra"
            delmra "Contra (PlayChoice-10).mra"
            delmra "Double Dragon (PlayChoice-10).mra"
            delmra "Double Dribble (PlayChoice-10).mra"
            delmra "Dr. Mario (PlayChoice-10).mra"
            delmra "Duck Hunt (PlayChoice-10).mra"
            delmra "Excitebike (PlayChoice-10).mra"
            delmra "Gauntlet (PlayChoice-10).mra"
            delmra "Golf (PlayChoice-10).mra"
            delmra "Gradius (PlayChoice-10).mra"
            delmra "Hogan's Alley (PlayChoice-10).mra"
            delmra "Kung Fu (PlayChoice-10).mra"
            delmra "Mario Bros. (PlayChoice-10).mra"
            delmra "Mario's Open Golf (PlayChoice-10).mra"
            delmra "Mega Man III (PlayChoice-10).mra"
            delmra "Metroid (PlayChoice-10).mra"
            delmra "Mike Tyson's Punch-Out!! (PlayChoice-10).mra"
            delmra "Ninja Gaiden (PlayChoice-10).mra"
            delmra "Ninja Gaiden Episode II- The Dark Sword of Chaos (PlayChoice-10).mra"
            delmra "Ninja Gaiden Episode III- The Ancient Ship of Doom (PlayChoice-10).mra"
            delmra "Nintendo World Cup (PlayChoice-10).mra"
            delmra "PinBot (PlayChoice-10).mra"
            delmra "PlayChoice-10 (three channels).mra"
            delmra "Power Blade (PlayChoice-10).mra"
            delmra "Pro Wrestling (PlayChoice-10).mra"
            delmra "R.C. Pro-Am (PlayChoice-10).mra"
            delmra "Rad Racer (PlayChoice-10).mra"
            delmra "Rad Racer II (PlayChoice-10).mra"
            delmra "Rockin' Kats (PlayChoice-10).mra"
            delmra "Rush'n Attack (PlayChoice-10).mra"
            delmra "Rygar (PlayChoice-10).mra"
            delmra "Solar Jetman (PlayChoice-10).mra"
            delmra "Super C (PlayChoice-10).mra"
            delmra "Super Mario Bros. (PlayChoice-10).mra"
            delmra "Super Mario Bros. 2 (PlayChoice-10).mra"
            delmra "Super Mario Bros. 3 (PlayChoice-10).mra"
            delmra "Tecmo Bowl (PlayChoice-10).mra"
            delmra "Teenage Mutant Ninja Turtles (PlayChoice-10).mra"
            delmra "Teenage Mutant Ninja Turtles II- The Arcade Game (PlayChoice-10).mra"
            delmra "Tennis (PlayChoice-10).mra"
            delmra "The Goonies (PlayChoice-10).mra"
            delmra "Tiny Toon Adventures (prototype) (PlayChoice-10).mra"
            delmra "Track & Field (PlayChoice-10).mra"
            delmra "Trojan (PlayChoice-10).mra"
            delmra "Uncle Fester's Quest- The Addams Family (PlayChoice-10).mra"
            delmra "Volley Ball (PlayChoice-10).mra"
            delmra "Wild Gunman (PlayChoice-10).mra"
            delmra "Yo! Noid (PlayChoice-10).mra"
            delrbf "PlayChoice10_*.rbf"
            delalt "_1942 (PlayChoice-10)"
            delalt "_Balloon Fight (PlayChoice-10)"
            delalt "_Baseball (PlayChoice-10)"
            delalt "_Baseball Stars- Be a Champ! (PlayChoice-10)"
            delalt "_Bases Loaded (Prototype, PlayChoice-10)"
            delalt "_Captain Sky Hawk (PlayChoice-10)"
            delalt "_Castlevania (PlayChoice-10)"
            delalt "_Chip'n Dale- Rescue Rangers (PlayChoice-10)"
            delalt "_Contra (PlayChoice-10)"
            delalt "_Double Dragon (PlayChoice-10)"
            delalt "_Double Dribble (PlayChoice-10)"
            delalt "_Dr. Mario (PlayChoice-10)"
            delalt "_Duck Hunt (PlayChoice-10)"
            delalt "_Excitebike (PlayChoice-10)"
            delalt "_Gauntlet (PlayChoice-10)"
            delalt "_Golf (PlayChoice-10)"
            delalt "_Gradius (PlayChoice-10)"
            delalt "_Hogan's Alley (PlayChoice-10)"
            delalt "_Kung Fu (PlayChoice-10)"
            delalt "_Mario Bros. (PlayChoice-10)"
            delalt "_Mario's Open Golf (PlayChoice-10)"
            delalt "_Mega Man III (PlayChoice-10)"
            delalt "_Metroid (PlayChoice-10)"
            delalt "_Mike Tyson's Punch-Out!! (PlayChoice-10)"
            delalt "_Ninja Gaiden (PlayChoice-10)"
            delalt "_Ninja Gaiden Episode II- The Dark Sword of Chaos (PlayChoice-10)"
            delalt "_Ninja Gaiden Episode III- The Ancient Ship of Doom (PlayChoice-10)"
            delalt "_Nintendo World Cup (PlayChoice-10)"
            delalt "_PinBot (PlayChoice-10)"
            delalt "_PlayChoice-10 (three channels)"
            delalt "_Power Blade (PlayChoice-10)"
            delalt "_Pro Wrestling (PlayChoice-10)"
            delalt "_R.C. Pro-Am (PlayChoice-10)"
            delalt "_Rad Racer (PlayChoice-10)"
            delalt "_Rad Racer II (PlayChoice-10)"
            delalt "_Rockin' Kats (PlayChoice-10)"
            delalt "_Rush'n Attack (PlayChoice-10)"
            delalt "_Rygar (PlayChoice-10)"
            delalt "_Solar Jetman (PlayChoice-10)"
            delalt "_Super C (PlayChoice-10)"
            delalt "_Super Mario Bros. (PlayChoice-10)"
            delalt "_Super Mario Bros. 2 (PlayChoice-10)"
            delalt "_Super Mario Bros. 3 (PlayChoice-10)"
            delalt "_Tecmo Bowl (PlayChoice-10)"
            delalt "_Teenage Mutant Ninja Turtles (PlayChoice-10)"
            delalt "_Teenage Mutant Ninja Turtles II- The Arcade Game (PlayChoice-10)"
            delalt "_Tennis (PlayChoice-10)"
            delalt "_The Goonies (PlayChoice-10)"
            delalt "_Tiny Toon Adventures (prototype) (PlayChoice-10)"
            delalt "_Track & Field (PlayChoice-10)"
            delalt "_Trojan (PlayChoice-10)"
            delalt "_Uncle Fester's Quest- The Addams Family (PlayChoice-10)"
            delalt "_Volley Ball (PlayChoice-10)"
            delalt "_Wild Gunman (PlayChoice-10)"
            delalt "_Yo! Noid (PlayChoice-10)"
            ;;

            "SYS21")
            dl "SYS21.zip" "SYS21"
            debug "SYS21"
            delmra "Air Combat (AC2, US).mra"
            delmra "Cyber Sled (CY2, World).mra"
            delmra "Solvalou (SV1, Japan).mra"
            delmra "Starblade (ST2, World).mra"
            delmra "Winning Run '91 (Japan) (1991-03-05, Ver 1.0).mra"
            delmra "Winning Run (World) (89-06-06, Ver.09).mra"
            delmra "Winning Run- Suzuka GP (Japan) (89-12-03, Ver.02).mra"
            delrbf "Arcade-XNSYSTEM21_*.rbf"
            delrbf "Arcade-XNWINRUN_*.rbf"
            delalt "_Air Combat (AC2, US)"
            delalt "_Cyber Sled (CY2, World)"
            delalt "_Solvalou (SV1, Japan)"
            delalt "_Starblade (ST2, World)"
            delalt "_Winning Run '91 (Japan) (1991-03-05, Ver 1.0)"
            delalt "_Winning Run (World) (89-06-06, Ver.09)"
            delalt "_Winning Run- Suzuka GP (Japan) (89-12-03, Ver.02)"
            ;;

            "BlackPanther")
            dl "BlackPanther.zip" "BlackPanther"
            debug "BlackPanther"
            delmra "Black Panther.mra"
            delrbf "BlackPanther_*.rbf"
            delalt "_Black Panther"
            ;;

            "PlumpPop")
            dl "PlumpPop.zip" "PlumpPop"
            debug "PlumpPop"
            delmra "Plump Pop (Japan).mra"
            delrbf "PlumpPop.rbf"
            delalt "_Plump Pop (Japan)"
            ;;

            "ChacknPop")
            dl "ChacknPop.zip" "ChacknPop"
            debug "Chack'n Pop"
            delmra "Chack'n Pop.mra"
            delrbf "ChacknPop.rbf"
            delalt "_Chack'n Pop"
            ;;

            "Fifj")
            dl "Fifj.zip" "Fix-It Felix Jr."
            debug "Fix-It Felix Jr."
            delmra "Fix-It Felix Jr..mra"
            delrbf "fifelix.rbf"
            delalt "_Fix-It Felix Jr."
            local rom="/media/fat/games/mame/felixjr.zip"
            if [ -f "$rom" ] && [ "$(crc32zip "$rom")" != "B85EFD1F" ]; then
               rm -f "$rom"
            fi
            ;;

            "BlockHole")
            dl "BlockHole.zip" "BlockHole"
            debug "BlockHole"
            delmra "Block Hole.mra"
            delrbf "blockhl_*.rbf"
            delalt "_Block Hole"
            ;;

            "GuwangeOmen")
            dl "GuwangeOmen.zip" "Guwange Omen"
            debug "GuwangeOmen"
            ;;

            "MustacheBoy")
            dl "MustacheBoy.zip" "Mustache Boy"
            debug "MustacheBoy"
            delmra "Mustache Boy (Japan).mra"
            delrbf "MustacheBoy.rbf"
            delalt "_Mustache Boy"
            ;;

            "BerlinWall")
            dl "BerlinWall.zip"
            debug "BerlinWall"
            delmra "The Berlin Wall (World).mra"
            delrbf "BerlinWall.rbf"
            delrbf "Arcade-BerlinWall.rbf"
            delalt "_The Berlin Wall"
            ;;

            "Gunpey")
            dl "Gunpey.zip" "Gunpey"
            debug "Gunpey"
            delmra "Gunpey (Japan).mra"
            delrbf "gunpey_*.rbf"
            delalt "_Gunpey"
            ;;

            "Salamander")
            dl "Salamander.zip" "Salamander"
            debug "Salamander"
            ;;

            "GTIClub")
            dl "GTIClub.zip" "GTIClub"
            debug "GTIClub"
            delmra "GTI Club (FF, Konami, 1996).mra"
            delmra "Operation Thunder Hurricane (FF, Konami, 1997).mra"
            delmra "Solar Assault (FF, Konami, 1997).mra"
            delrbf "ffgticlubsd_*.rbf"
            delrbf "ffgticlub_*.rbf"
            delrbf "ffjetwave_*.rbf"
            delalt "_GTI Club"
            delalt "_Operation Thunder Hurricane"
            delalt "_Solar Assault"
            delalt "_Jet Wave"
            ;;

            "MonacoGP")
            dl "MonacoGP.zip" "MonacoGP"
            debug "MonacoGP"
            delmra "Monaco GP.mra"
            delrbf "MonacoGP_*.rbf"
            delalt "_Monaco GP"
            ;;

            "KonamiM2")
            dl "KonamiM2.zip" "KonamiM2"
            debug "KonamiM2"
            delmra "Tobe! Polystars (ver JAA).mra"
            delrbf "KonamiM2_*.rbf"
            delalt "_Tobe! Polystars"
            ;;

	    "NamcoSystem23")
            dl "NamcoSystem23.zip" "NamcoSystem23"
            debug "NamcoSystem23"
            delmra "500 GP (US, 5GP3 Ver. C).mra"
            delmra "Angler King (Japan, AG1 Ver. A).mra"
            delmra "Crisis Zone (World, CSZO4 Ver. B).mra"
            delmra "Downhill Bikers (US, DH3 Ver. A).mra"
            delmra "Motocross Go! (US, MG2 Ver. A).mra"
            delmra "Panic Park (World, PNP2 Ver. A).mra"
            delmra "Time Crisis II (US, TSS3 Ver. B).mra"
            delrbf "Arcade-XNSUPER23S_*.rbf"
            delrbf "Arcade-XNSUPER23_*.rbf"
            delrbf "Arcade-XNSYSTEM23_*.rbf"
            delalt "_500 GP"
            delalt "_Angler King"
            delalt "_Crisis Zone"
            delalt "_Downhill Bikers"
            delalt "_Motocross Go!"
            delalt "_Panic Park"
            delalt "_Time Crisis II"
            ;;

            "BeyondKungFu")
            dl "BeyondKungFu.zip" "BeyondKungFu"
            debug "BeyondKungFu"
            delmra "Beyond Kung-Fu (FF, Irem, 1987) (location test).mra"
            delrbf "ffbkungfu_*.rbf"
            delalt "_Beyond Kung-Fu"
            ;;

            "SFZ3")
            dl "SFZ3.zip" "SFZ3"
            ;;

            "Cojag")
            dl "Cojag.zip" "Cojag"
            debug "Cojag"
            delmra "Area 51 (R3000).mra"
            delmra "Area 51 - Maximum Force Duo v2.0.mra"
            delmra "Fishin' Frenzy (prototype).mra"
            delmra "Freeze (Atari) (prototype, English voice, 96-10-25).mra"
            delmra "Maximum Force v1.05.mra"
            delmra "Vicious Circle (prototype).mra"
            delrbf "cojag020_*.rbf"
            delrbf "cojagr3k_*.rbf"
            delalt "_Area 51"
            delalt "_Area 51 - Maximum Force Duo"
            delalt "_Fishin' Frenzy"
            delalt "_Freeze"
            delalt "_Maximum Force"
            delalt "_Vicious Circle"
            ;;

            "PolePosition")
            dl "PolePosition.zip" "PolePosition"
            debug "PolePosition"
            delmra "Pole Position.mra"
            delmra "Pole Position II.mra"
            delrbf "PolePosition_*.rbf"
            delalt "_Pole Position"
            delalt "_Pole Position II"
            ;;

            "TX1")
            dl "TX1.zip" "TX1"
            debug "TX-1"
            delmra "TX-1.mra"
            delrbf "TX1.rbf"
            delalt "_TX-1"
            ;;

            "BuggyBoyJr")
            dl "BuggyBoyJr.zip" "Buggy Boy Junior"
            debug "Buggy Boy Junior"
            delmra "Buggy Boy Junior.mra"
            delrbf "Arcade-BuggyBoyJunior.rbf"
            delalt "_Buggy Boy Junior"
            ;;

            "Flower")
            dl "Flower.zip" "Flower"
            debug "Flower"
            delmra "Flower (Jap).mra"
            delrbf "Flower.rbf"
            delalt "_Flower"
            ;;

            "CinematronicsColor")
            dl "CinematronicsColor.zip" "CinematronicsColor"
            debug "CinematronicsColor"
            delmra "Boxing Bugs.mra"
            delrbf "CineColor_*.rbf"
            delalt "_Boxing Bugs"
            #delalt "_War of the Worlds"
            ;;

            *)
            echo "Unknown process: $1"
            ;;
    esac
}

find "$des_config/nvram" -mindepth 1 -maxdepth 1 -type d -name "nvram" -exec rm -rf {} +

echo -e "Resources installation in progress..."

#process "Badlands"
#process "Blasteroids"
#process "Vindicators"
#process "XYBots"
process "Argus"
process "asterix"
process "Atari"
process "AtariG1"
process "Atomiswave"
process "Banpresto"
#process "Batman"
process "Batsugun"
process "blahm1d_lkage"
process "blahm1d_NARC"
process "blahm1d_Rampage"
process "Breakthru"
#process "BuckRodgers"
process "Bucky"
process "Cave68K"
process "CaveCV1K"
process "ChaseHQ"
process "CowBoys"
process "DECOCassette"
process "Deco8"
process "Dogyuun"
process "DrMicro"
process "EmpireCity"
#process "EscapeRobotMonster"
process "EscKids"
#process "Fuuki"
process "Gaelco"
process "GrindStormer"
#process "Guardians"
process "HardDrivin"
#process "Ikki"
process "IRobot"
process "Jaleco MS32"
process "Jedi"
#process "jlrh_OperWolf"
#process "jtkiwi"
process "Kaneko"
process "Kaneko16"
#process "KickAndRun"
#process "KillerInstinct"
process "KonamiGX"
process "LegendOfMakai"
process "MadGear"
process "MegaPlay"
process "Model1"
process "MrDo"
process "NamcoB1"
process "NamcoClassicCollection"
process "NamcoSystem2"
process "NMK16"
process "OutRunners"
#process "Psikyo"
#process "PsikyoSH2"
process "PunchOut"
#process "Rampart"
process "res"
process "SegaG80"
process "SegaS24"
process "SegaS32"
process "SegaYBoard"
process "Seibu"
process "SFTM"
process "sms"
process "SpaceHarrier"
process "Spider-Man"
process "SSV"
process "StunRunner"
process "SunA"
#process "SuperOffroad"
process "SYS11"
process "SYS12"
process "SYS22"
process "SystemFL"
process "TaitoAsuka"
process "TaitoF3"
process "taitosj"
process "Tecmo16"
process "TrogSmashTV"
process "T-Unit"
#process "TwinHawk"
process "Universal"
process "vs"
process "WolfUnit"
process "ZNComplete"
process "KonamiGT"
process "WECLeMan"
process "Xexex"
process "NightStriker"
process "Simple156"
process "ViolentSorm"
process "SCI"
process "ContinentalCircus"
process "KanekoFamily"
process "ShogunWarriors"
process "MetamorphicForce"
process "Model2"
process "ZeroTeam"
process "KickleCubicle"
process "Alpha68K"
process "Appoooh"
process "JuezhanTianhuang"
process "PGM2"
process "PC10"
process "SYS21"
process "BlackPanther"
process "PlumpPop"
process "ChacknPop"
process "Fifj"
process "KonamiHornet"
process "BlockHole"
process "GuwangeOmen"
process "MustacheBoy"
process "BerlinWall"
process "Gunpey"
process "Salamander"
process "GTIClub"
process "MonacoGP"
process "KonamiM2"
process "NamcoSystem23"
process "BeyondKungFu"
process "SFZ3"
process "Cojag"
#process "PolePosition"
#process "TX1"
process "BuggyBoyJr"
process "RaceDrivin"
process "Flower"
process "CinematronicsColor"

# Attendre la fin de tous les téléchargements, puis supprimer en une passe
echo -ne "${NC}"; [ "$dot_n" -ne 0 ] && echo
wait
flush_del
echo -e "Please Wait"
install

#renaming of mra
renexisting

echo -e "${GREEN}${CHECK}${NC} Completed"
