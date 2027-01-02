#!/bin/bash  
source ./folders/functions.sh
dir=$dir_newest

if [ ! -d "$targetfolder/$dir" ];
then
   #echo "Creating $targetfolder"
   mkdir "$targetfolder/$dir" 
fi

function linkfolder {

   #echo "1: $1"
   #echo "2: $2"
   #echo "3: $3"

   counter=$((counter+1))
   if [[ "$counter" -lt 100 ]]; then
      #echo "$counter - $1"
      formated=$(printf "%02d" $counter)

      if (! [ -z "$2" ]);then
         #echo "$ALT/$1 to $targetfolder/$dir/_$formated$2"
         ln -s "$ALT/$1"  "$targetfolder/$dir/_$formated$2"
      else
         #echo "$ALT/$1 to $targetfolder/$dir/_$formated$1"
         ln -s "$ALT/$1"  "$targetfolder/$dir/_$formated$1"
      fi
   fi
}


function add {

if ([ -z "$1" ]); 
then 
   linkfolder "$2"
else
   if  test -f "$ARCADE/$1" ; then
      linkfolder "$2" "$3"
   fi
fi

}

function additem {

   #echo "targetfolder: $targetfolder"
   #echo "dir: $dir"
   #echo "1: $1"

   counter=$((counter+1))
   if [[ "$counter" -lt 100 ]]; then
      #echo "$counter - $1"
      formated=$(printf "%02d" $counter)

      #echo "source: $targetfolder/$1"
      #echo "formated: _$formated$1"      
      if [ -d "$targetfolder/$1" ]; then
         ln -s "$targetfolder/$1" "$targetfolder/$dir/_$formated$1"
      fi
   fi
}

counter=0

#0102
   additem "$taitognet"
   additem "$zn1"
   additem "$zn2"
   additem "$cinematronics"

#1222
   additem "$taitoz"
   additem "$atomiswave"
   additem "$cavecv1k"


#1219
   add "Space Duel (Rev 2).mra" "_Space Duel"
   add "Boxing Bugs.mra" "_Boxing Bugs"

#1216
#   additem "$atomiswave"

#1210
   add "Flower (Jap).mra" "_Flower"

#1206
#   additem "$cavecv1k"
   additem "$irem84"

#1205
   add "Race Drivin' (Cockpit, rev 5).mra" "_Race Drivin'"
   add "Buggy Boy Junior.mra" "_Buggy Boy Junior"

#1117
   add "NK_Ghouls'n'Ghosts.mgl" "_Ghouls'n'Ghosts"

#1116
   additem "$tatsumi"

#1115
   add "Pole Position.mra" "_Pole Position"
   add "Pole Position II.mra" "_Pole Position II"

#1113
   #add "Jet Wave (FF, Konami, 1996).mra" "_Jet Wave"
   #add "Solar Assault (FF, Konami, 1997).mra" "_Solar Assault"
   #add "Operation Thunder Hurricane (FF, Konami, 1997).mra" "_Operation Thunder Hurricane"
   #add "GTI Club (FF, Konami, 1996).mra" "_GTI Club"
   additem "$konamigticlub" 
   additem "$ataricojag" 

#1110
#   additem "$taitognet"
   add "Beyond Kung-Fu (FF, Irem, 1987) (location test).mra" "_Beyond Kung-Fu"

#1109
   additem "$namco_sys23" 

#1107
   additem "$segamodel2"
   additem "$segamodel1"  

#1106
   add "Tobe! Polystars (ver JAA).mra" "_Tobe! Polystars"
   add "Monaco GP.mra" "_Monaco GP"

#1105
   additem "$taitof3"

#1103
   additem "$kanekofamily"
   add "Gunpey (Japan).mra" "_Gunpey"
   add "The Berlin Wall (World).mra" "_The Berlin Wall"

#1101
   add "Mustache Boy (Japan).mra" "_Mustache Boy"
   add "Guwange (Japan, 1999 6-24 Master Ver 16-55).mra" "_Guwange"
   add "Block Hole.mra" "_Block Hole"

#1031
   additem "$konamihornet"
   additem "$konamigx"

#1027
   add "Chack'n Pop.mra" "_Chack'n Pop"
   add "Plump Pop (Japan).mra" "_Plump Pop (Japan)"

#1024
   add "Fix-It Felix Jr..mra" "_Fix-It Felix Jr."

#1022
   additem "$namco_sys22"
   additem "$deco8"

#1021
   add "Black Panther.mra" "_Black Panther"
   additem "$namco_sys21"

#1020
   additem "$nintendo_pc10"
   additem "$igspgm2"

#1015
#   additem "$taitognet"
   additem "$namco_sys12"

#1013
   add "Appoooh.mra" "_Appoooh"
   add "Robo Wres 2001.mra" "_Robo Wres 2001"
   add "Kyros.mra" "_Kyros"
   add "Super Stingray (Japan).mra" "_Super Stingray (Japan)"
   add "Kickle Cubicle (English title).mra" "_Kickle Cubicle"

#1011
   add "Zero Team USA.mra" "_Zero Team"
   add "Metamorphic Force (World ver EAA).mra" "_Metamorphic Force"
   #add "Bonk's Adventure (World).mra" "_Bonk's Adventure"
   add "Continental Circus (World).mra" "_Continental Circus"

#1007
   add "SCI (World).mra" "_SCI"

#1006
   add "Violent Storm.mra" "_Violent Storm"
   additem "$deco_simple156"
   add "Night Striker (World).mra" "_Night Striker"
   add "Xexex (FF ver EAA).mra" "_Xexex"
   add "Konami GT (FF, Konami, 1985).mra" "_Konami GT" 
   add "WEC Le Mans 24 (FF, Konami, 1986).mra" "_WEC Le Mans 24"

#1003
   additem "$deco8"
   additem "$tecmo16"
   additem "$namco_b1"
   add "Pole Position II.mra" "_Pole Position II"
   add "Pole Position.mra" "_Pole Position"
   add "Dragon Buster.mra" "_Dragon Buster"

#1001
   add "Chase HQ (World).mra" "_Chase HQ"
   add "Return of the Jedi.mra" "_Return of the Jedi"

#0929
   additem "$sammy"
   additem "$namco_sys2"

#0928
#   additem "$konamigx"
   add "S.T.U.N. Runner.mra" "_S.T.U.N. Runner"

#0926
   add "Rampart.mra" "_Rampart"
   add "Batman.mra" "_Batman"
   add "Hydra.mra" "_Hydra"
   add "Pit Fighter (rev 9).mra" "_Pit Fighter"

#0925
   additem "$nmk16"
   add "Legend of Makai (World).mra" "_Legend of Makai" 

#0924
   additem "$namco_nd1"
   additem "$namco_sysfl"

#0923
#   additem "$cavecv1k"

#0921
   additem "$fuuki" 

#0920
   add "Maze of Flott (Japan).mra" "_Maze of Flott"
   add "Cadash (World).mra" "_Cadash"
   add "Galmedes (Japan).mra" "_Galmedes"
   add "U.N. Defense Force - Earth Joker (US-Japan, set 1).mra" "_U.N. Defense Force - Earth Joker"
   add "Asuka & Asuka (World).mra" "_Asuka & Asuka"

#0917
   add "Wardner (World).mra" "_Wardner"
   add  "Dr. Micro.mra" "_Dr. Micro" 
   add "Badlands.mra" "_Badlands"

#0914
   add "Last Duel (US New Ver.).mra" "_Last Duel"
   add "Mad Gear (US).mra" "_Mad Gear"
   add "Led Storm Rally 2011 (World).mra" "_Led Storm Rally 2011"
   additem "$jalecoms32"

#0912
   add "Seibu Cup Soccer (set 1).mra" "_Seibu Cup Soccer"
   additem "$suna" 

#0910
#   additem "$taitof3"   

#0909
   add "I, Robot.mra" "_I, Robot"
   add "Vindicators.mra" "_Vindicators"

#0907
   add "Hard Drivin' (Cockpit, rev 7).mra" "_Hard Drivin'"
   add "Punch-Out!! (Rev B).mra" "_Punch-Out!!"
   add "Super Punch-Out!! (Rev B).mra" "_Super Punch-Out!!"
   add "Arm Wrestling.mra" "_Arm Wrestling"

#0905
   add "Xybots.mra" "_Xybots"
   additem "$taitox"   
   add "Space Harrier (Rev A, 8751 315-5163A).mra" "_Space Harrier"
   additem "$uplfb"

#0903
   additem "$segayboard"
   additem "$segaxboard"

#0831
   add "Escape Kids.mra" "_Escape Kids"
   #additem "$zn1capcom"
   #additem "$zn2capcom"

   add "Escape from the Planet of the Robot Monsters (set 1).mra" "_Escape from the Planet of the Robot Monsters"

#0830
   additem "$psikyogen1"

#0827
   add "Killer Instinct.mra" "_Killer Instinct"
   add "Killer Instinct 2.mra" "_Killer Instinct 2"

#0826
   additem "$kaneko16"

#0823
   add "OutRunners.mra" "_OutRunners"
   add "Arabian.mra" "_Arabian"

#0821
   add "Street Fighter III 3rd Strike Fight for the Future (Japan 990512, NO CD).mra" "_Street Fighter III 3rd Strike Fight for the Future"
   additem "$namco_sys11"
   additem "$atarisys2"
   additem "$seta"
   additem "$visco"
   additem "$sammy"

   additem "$seibu"

#0818
   additem "$skns"

#0815
   add "Chuka Taisen (World) (P0-028-A PCB).mra" "_Chuka Taisen"
   add "Volfied (World, rev 1).mra" "_Volfied"
   add "Block Out (set 1).mra" "_Block Out"
   add "G.I. Joe (World, EAB).mra" "_G.I. Joe"
   add "Thunder Zone (World, Rev 1).mra" "_Thunder Zone"
   add "Street Fighter - The Movie (v1.12).mra" "_Street Fighter - The Movie"
   additem "$segasys32"
   additem "$segag80"
   #additem "$zn1taito"
   add "Twin Hawk (World).mra" "_Twin Hawk"

#0812
   add "Bucky O'Hare.mra" "_Bucky O'Hare"
#0810
   add "Guardians (Denjin Makai II).mra" "_Guardians"
   add "DenjinMakai.mra" "_DenjinMakai"
   add "Grind Stormer.mra" "_Grind Stormer"
   add "Raiden DX.mra" "_Raiden DX" 
   add "Raiden II (US, set 1).mra" "_Raiden II"
   add "Thunder Cross II (World).mra" "_Thunder Cross II"
   add "Rainbow Islands (rev 1).mra" "_Rainbow Islands"

#0808
   additem "$midwaytunit"
   add "Godzilla (Japan).mra" "_Godzilla"
   add "Dogyuun.mra" "_Dogyuun"

#0806
   add "Volfied (World, rev 1) .mra" "_Volfied"
   additem "$segasys24"

#0801
   additem "$deco16"
   #add "Super Burger Time (World, Set 1).mra" "_Super Burger Time"
   #add "Diet Go Go (Europe, Set 1).mra" "_Diet Go Go"
   #add "Buck Rogers Planet of Zoom (not encrypted, set 1).mra" "_Buck Rogers Planet of Zoom"
   #add "Nitro Ball (World, Set 1).mra" "_Nitro Ball"
   #add "Double Wings (Asia).mra" "_Double Wings"
   #add "Mutant Fighter (World, Ver. EM-5).mra" "_Mutant Fighter"

#0730
   
   linkfolder "_NARC"
   additem "$universal"

#0729

   #add "Dyna Gear.mra" "_Dyna Gear"
   add "Toobin.mra" "_Toobin"
   add "Asterix (FF ver EAD).mra" "_Asterix"
   add "Wild West C.O.W.-Boys of Moo Mesa (FF, Konami, 1992).mra" "_Wild West C.O.W.-Boys of Moo Mesa"

#0727
   add "Raiden (World).mra" "_Raiden"
   add "Ikki.mra" "_Ikki"
   additem "$midwaywolf"
   #add "Spider-Man The Videogame (World).mra" "_Spider-Man The Videogame"
   #add "Holosseum (US, Rev A).mra" "_Holosseum"
   #add "Golden Axe The Revenge of Death Adder (World, Rev B).mra" "_Golden Axe The Revenge of Death Adder"
   add "TrackPak.mra" "_SuperOffRoad" "_Track Pak"

#0724
   add "Pocket Gal (Japan).mra" "_Pocket Gal"
   #add "Mortal Kombat (Wolf Unit).mra" "_Mortal Kombat"
   #add "Mortal Kombat II (Wolf Unit).mra" "_Mortal Kombat II"
   #add "Ultimate Mortal Kombat 3.mra" "_Ultimate Mortal Kombat 3"
   #add "Smash T.V. (rev 8.00) [firefix mixboot].mra" "_Smash T.V."
   #add "Rampage (Rev 3, 860827).mra" "_Rampage"
   add "The Legend of Kage (bootleg set 1).mra" "_The Legend of Kage"

#0722
   add "NBAHangtime.mra" "_NBAHangtime"
   add "WWFWrestleMania.mra" "_WWFWrestleMania"

#0719
   add "Magical Error wo Sagase.mra" "_Magical Error wo Sagase"
   add "Operation Wolf (World, rev 2, set 1).mra" "_Operation Wolf"
   add "Empire City.mra" "_Empire City"
   add "Hyper Duel.mra" "_Hyper Duel"
   additem "$aleck64"
   add "SuperOffRoad.mra" "_SuperOffRoad"

#0718
   #additem "$zn1"


#0717
   add "Batsugun.mra" "_Batsugun"
   add "Gals Panic (unprotected, ver. 2.0).mra" "_Gals Panic"

#0715
   add "Heated Barrel (World version 3).mra" "_Heated Barrel"
   add "Legionnaire (World).mra" "_Legionnaire"

#0713
   additem "$gaelco"

#0710
   add "Trio The Punch (World).mra" "_Trio The Punch"

#0709
   #add "Puzzli 2 (ver. 100, WORLD).mra" "_Puzzli 2"
   #add "Puzzli 2 Super (ver. 200, WORLD).mra" "_Puzzli 2 Super"
   #add "Puzzle Star (ver. 100MG, WORLD).mra" "_Puzzle Star"

#0708
   add "Cloak & Dagger (rev 5).mra" "_Cloak & Dagger"
   add "Major Havoc.mra" "_Major Havoc"

#0705
   add "Double Dribble.mra" "_Double Dribble"
   add "Boogie Wings (Euro v1.5, 92.12.07).mra" "_Boogie Wings" 
   add "Break Thru (World).mra" "_Break Thru"
   add "Paperboy (rev 3).mra" "_Paperboy"
   add "Klax.mra" "_Klax"
   add "Gulf War II (set 1).mra" "_Gulf War II"
   add "Captain America and The Avengers (US, Rev 1.9).mra" "_Captain America and The Avengers"

#0703
   add "Night Slashers (Japan Rev 1.2, DE-0397-0 PCB).mra" "_Night Slashers"


#0630

   add "DECO Darksoft Multigame (DECO).mra" "_Deco-Cassette"

   add "Street Fighter III 2nd Impact Giant Attack (Asia 970930, NO CD).mra" "_Street Fighter III 2nd Impact Giant Attack"

#0627
   
   additem "$segamegaplay"

#0616
   add "Robocop 2 (USA v0.10).mra" "_Robocop2"

#0615
   add "Dark Seal (World, Rev. 3).mra" "_Dark Seal" 
   add "Act-Fancer Cybernetick Hyper Weapon (World, Rev. 3).mra" "_Act-Fancer"
   #add "Boogie Wings (World).mra" "_Boogie Wings"

#0612
   additem "$psikyosh2"
   #add "Dragon Blaze.mra" "_Dragon Blaze"
   #add "Gunbarich.mra" "_Gunbarich" 
   #add "Gunbird 2 (set 1).mra" "_Gunbird 2" 
   #add "Strikers 1945 II.mra" "_Strikers 1945 II"
   #add "Strikers 1945 III.mra" "_Strikers 1945 III"
   #add "Daraku Tenshi The Fallen Angels.mra" "_Daraku Tenshi The Fallen Angels"
   #add "Mahjong G-Taste.mra" "_Mahjong G-Taste"
   #add "Sol Divide Sword Of Darkness (Korea).mra" "_Sol Divide Sword Of Darkness"
   #add "Tetris The Absolute - The Grand Master 2.mra" "_Tetris The Absolute - The Grand Master 2"
   #add "Space Bomber.mra" "_Space Bomber"
   add "Red Earth (Asia 961121, NO CD).mra" "_Red Earth"
   add "Street Fighter III New Generation (Asia 970204, NO CD, BIOS set 1).mra" "_Street Fighter III New Generation"

#0611
   add "Caveman Ninja.mra" "_Caveman Ninja"

#0609
   #add "Boogie Wings (World).mra" "_Boogie Wings"

#0608
   additem "$igspgm"
   #add "S.V.G. - Spectral vs Generation (ver. 200).mra" "_S.V.G. - Spectral vs Generation"
   #add "The Gladiator (ver. 101).mra" "_The Gladiator"
   add "Cabal PGM.mra" "_Cabal PGM"
   #add "Demon Front (ver. 105).mra" "_Demon Front"
   #add "DoDonPachi Dai-Ou-Jou Black Label (Japan, 2002.10.07 Black Ver., bootleg Knights of Valour Super Heroes conversion).mra" "_DoDonPachi Dai-Ou-Jou"
   #add "DoDonPachi II - Bee Storm (World, ver. 102).mra" "_DoDonPachi II"
   #add "Dragon World 3 (ver. 106).mra" "_Dragon World 3"
   #add "Dragon World 2001 (ver. 100, Japan).mra" "_Dragon World 2001"
   #add "Espgaluda (2003.10.15 Master Ver, bootleg cartridge conversion).mra" "_Espgaluda"
   #add "Ketsui Kizuna Jigoku Tachi (2003.01.01. Master Ver., bootleg cartridge conversion).mra" "_Ketsui Kizuna Jigoku Tachi"
   #add "Knights of Valour 2 (ver. 107).mra" "_Knights of Valour 2"
   #add "Knights of Valour Super Heroes (ver. 100, CN).mra" "_Knights of Valour Super Heroes"
   #add "Martial Masters (ver. 104, 102, 102US).mra" "_Martial Masters"
   #add "Oriental Legend (ver. 126).mra" "_Oriental Legend"
   #add "Photo Y2K (ver. 102, Japanese Board).mra" "_Photo Y2K"
   #add "The Killing Blade (ver. 109, Chinese Board).mra" "_The Killing Blade"
   #add "Xiyou Shi E Zhuan Super (ver. 103, China, Tencent) (unprotected).mra" "_Xiyou Shi E Zhuan Super" 
   add "Sky Smasher.mra" "_Sky Smasher"

#0604
   add "Sagaia (dual screen) (World).mra" "_Sagaia"

#0531
   add "Tempest.mra" "_Tempest"

#0530
   add "Empire Strikes Back.mra" "_Empire Strikes Back" 

#0527
   add "Star Wars (Rev 2).mra" "_Star Wars" 
   add "Crude Buster (World, FX version).mra" "_Crude Buster"

#0526
   add "The Cliffhanger - Edward Randy (World, Ver. 3).mra" "_The Cliffhanger - Edward Randy"

#0525
   add "Cabal (World, Joystick).mra" "_Cabal"
   add "Act-Fancer Cybernetick Hyper Weapon (World, Rev. 3).mra" "_Act-Fancer Cybernetick Hyper Weapon"
   add "Vapor Trail - Hyper Offence Formation (World, Rev. 1).mra" "_Vapor Trail - Hyper Offence Formation"

#0524
   add "Super Dimension Fortress Macross (Japan).mra" "_Super Dimension Fortress Macross"

#0522
   add "US AAF Mustang (25th May. 1990).mra" "_US AAF Mustang"

#0520
   add "macross.mra" "_Macross"

#0518
   add "Space Firebird.mra" "_Space Firebird"

#0517
   add "Warrior Blade (Japan).mra" "_Warrior Blade"
   add "Gradius III (World, version R).mra" "_Gradius III"

#0516
   add "D-Con.mra" "_D-Con"
   add "Millipede.mra" "_Millipede"

#0514
   add "Blood Bros.mra" "_Blood Bros"
   add "SD Gundam Psycho Salamander no Kyoui.mra" "_SD Gundam Psycho Salamander no Kyoui"

#0510
   #add "Cobra-Command (World, Rev. 5).mra" "_Cobra-Command"
   add "The Real Ghostbusters (US 2 Players, Revision 2).mra" "_The Real Ghostbusters"

#0509
   add "Mortal Kombat II (Rev. L3.1).mra" "_Mortal Kombat II"

#0504
   add "City Connection (set 1).mra" "_City Connection"
   add "Argus.mra" "_Argus" 

#0501

   add "China Gate (US).mra" "_China Gate"

#0430
   add "Fantasy.mra" "_Fantasy"
   add "Nibbler (Set 9).mra" "_Nibbler"
   add "Pioneer Balloon.mra" "_Pioneer Balloon" 
   add "Sasuke.mra" "_Sasuke"
   add "Satan Of Saturn.mra" "_Satan Of Saturn"
   add "Vanguard.mra" "_Vanguard"

#0425
   add "Darius II (Japan, rev 1).mra" "_Darius II"
   add "The Ninja Warriors (World).mra" "_The Ninja Warriors"

#0418
   add "Mortal Kombat (Rev. 4.0 09-28-92).mra" "_Mortal Kombat"
   add "Smash T.V. (Rev. 8.00).mra" "_Smash TV"
   add "NARC (Rev. 7.00).mra" "_NARC"

#0404
   add "Darius (World).mra" "_Darius"
   add "Big Tournament Golf (Hack Scotland Course from CD).mgl" "_Neo Turf Masters" "_Big Tournament Golf (Hack Scotland Course from CD)"

#0403
   #add "Psycho-Nics Oscar (World).mra" "_Psycho-Nics Oscar"

#0402
   add "Tumble Pop (World).mra" "_Tumble Pop"
   add "Kangaroo.mra" "_Kangaroo"

#0401
   add "Mat Mania.mra" "_Mat Mania"
   add "Mania Challenge (Set 1).mra" "_Mania Challenge"

#0321
   add "Adventure Canoe.mra" "_Adventure Canoe"

#0313
   add "Caliber 50 (Ver. 1.01).mra" "_Caliber 50"

#0303
   add "Vastar.mra" "_Vastar"
   add "Planet Probe.mra" "_Planet Probe"
   add "The Legend of Kage (Rev 2) (Coc).mra" "_The Legend of Kage"
   add "KiKi KaiKai (Japan).mra" "_KiKi KaiKai"

#0222   
   add "Back Fire (Tecmo).mra" "_Back Fire"
   add "Blue Print (Midway).mra" "_Blue Print"
   add "Saturn (Zilec).mra" "_Saturn"
   add "Grasspin (Jaleco).mra" "_Grasspin"
   add "Juno First.mra" "_Juno First"

#0209
   add "Tutankham.mra" "_Tutankham"

#0115
   add "Hishou Zame (Japan).mra" "_Flying Shark"

#0102
   add "Premier Soccer (ver EAB).mra" "_Premier Soccer"

#1227
   add "Snow Bros. - Nick & Tom (Japan).mra" "_Snow Bros. - Nick & Tom"

   additem "$vs"

#1112
   add "Kyukyoku Tiger (Japan, 2P Co-op).mra" "_Twin Cobra"

#0711
   add "Bang Bang Busters 2 (demo).mgl" "_Bang Bang Busters 2"
   add "Run and Gun (ver EAA 1993 10.8).mra" "_Run and Gun"

#3110
   add "D. D. Crew (World, 3 Players) (FD1094 317-0190).mra" "_D. D. Crew"
   add "Hammer Away (Japan, prototype).mra" "_Hammer Away"

#2510
   add "Clockwork Aquario (prototype).mra" "_Clockwork Aquario"
   add "Wally wo Sagase! (rev B, Japan, 2 players) (FD1094 317-0197B).mra" "_Wally wo Sagase!"

#1010
   add "Teenage Mutant Ninja Turtles - Turtles in Time (4 Players ver UAA).mra" "_Teenage Mutant Ninja Turtles 2" "_TMNT2 (Jotego)"

#0912
   add "Golfing Greats (World, version L).mra" "_Golfing Greats"

#0911
   add "Dead Connection (World).mra" "_Dead Connection"
   add "Metal Black (World).mra" "_Metal Black"
   add "Thunder Fox (World, rev 1).mra" "_Thunder Fox" 

#0829
   add "Surprise Attack (World ver. K).mra" "_Surprise Attack"

#0805
add "Akuu Gallet (Japan).mra" "_Air Gallet"

#0730
add "StarForce.mra" "_StarForce"
add "Baluba-louk no Densetsu (Japan).mra" "_Baluba-louk no Densetsu"

#0704
add "Ajax.mra" "_Ajax"

#2706
add "Lightning Fighters (World).mra" "_Lightning Fighters"

#2506
add "Bishoujo Senshi Sailor Moon (Version 95-03-22B, Japan).mra" "_Pretty Soldier Sailor Moon"

#2006
add "Desert Breaker (World) (FD1094 317-0196).mra" "_Desert Breaker"
add "Thunder Fox (World, rev 1).mra" "_Thunder Fox"

#1306
add "Laser Ghost (World) (FD1094 317-0166).mra" "_Laser Ghost"

#0606
add "Alien Sector.mra" "_Alien Sector" "" "RNG"
add "Metro-Cross (set 1).mra" "_Metro-Cross" "" "ACT"

#3105
add "Genpei ToumaDen.mra" "_Genpei ToumaDen"
add "The Return of Ishtar.mra" "_The Return of Ishtar"

#2805
add "Gun & Frontier (World).mra" "_Gun Frontier"
add "Super Space Invaders '91 (World, revised code, Rev 1).mra" "_Super Space Invaders '91"
add "Cameltry (World, YM2610).mra" "_Cameltry"
add "Dino Rex (World).mra" "_Dino Rex"
add "Don Doko Don (World, rev 1).mra" "_Don Doko Don"
add "Final Blow (World).mra" "_Final Blow"
add "Growl (World, Rev 1).mra" "_Growl"
add "Liquid Kids (World).mra" "_Liquid Kids"
add "Mega Blast (World).mra" "_Mega Blast"
add "Solitary Fighter (World).mra" "_Solitary Fighter"
add "The Ninja Kids (World).mra" "_The Ninja Kids"
add "PuLiRuLa (World, dual PCB).mra" "_PuLiRuLa"

#2305
   add "Pac-Land (World).mra" "_Pac-Land" 

#1605
   add "Hopping Mappy.mra" "_Hopping Mappy" 
   add "Wonder Momo.mra" "_Wonder Momo"

#1005
   add "Sky Kid Deluxe (set 1).mra" "_Sky Kid Deluxe"

#2504
   add "Rolling Thunder (rev 3).mra" "_Rolling Thunder" 

#1804

   add "Teenage Mutant Ninja Turtles - Turtles in Time (4 Players ver UAA).mra" "_Teenage Mutant Ninja Turtles - Turtles in Time"

#0404
   add "Bronx.mra" "_Bronx"

#2203
   add "Mazinger Z (Japan).mra" "_Mazinger Z"

#1403
   add "Raiga - Strato Fighter (US).mra" "_Raiga"
#0703
   add "Wild Fang - Tecmo Knight.mra" "_Wild Fang"

#0302
   add "N.Y. Captor.mra" "_N.Y. Captor"

#0222
   add "Victorious Nine.mra" "_Victorious Nine"

#0208
   add "Onna Sanshirou - Typhoon Gal.mra" "_Onna Sanshirou"

#0124
   add "The Combatribes (US, Rev 2, Set 1).mra" "_The Combatribes"
   add "Double Dragon 3 The Rosetta Stone (US).mra" "_Double Dragon 3 The Rosetta Stone"
   add "WWF WrestleFest (World).mra" "_WWF WrestleFest"
   add "" "_Cuebrick"

#0117
   add "Vulcan Venture (New).mra" "_Vulcan Venture"

#0103
   add "Shadow Warriors (World, set 1).mra" "_Shadow Warriors"

#1231
   add "Devil World.mra" "_Devil World" 

#1214
   add "The FairyLand Story.mra" "_The FairyLand Story"

#1108
   add "Tehkan World Cup (set 1).mra" "_Tehkan World Cup"
   add "Gradius.mra" "_Gradius"
   add "TwinBee.mra" "_TwinBee"
   add "Galactic Warriors.mra" "_Galactic Warriors"

#1106
   add "Bomber Man - Dyna Blaster.mra" "_Bomber Man"
   add "Bomber Man World - New Dyna Blaster - Global Quest.mra" "_Bomber Man World"
   add "Risky Challenge.mra" "_Risky Challenge"
   
#1024
   add "Lifeforce (US).mra" "_Lifeforce"
#1011
   add "X-Men (4 Players ver EBA).mra" "_X-Men"
#0920
   add "Avengers (US, revision C).mra" "_Avengers"
#0830
   add "Circus Charlie (level select, set 1).mra" "_Circus Charlie"
#0818
   add "Salamander (version D).mra" "_Salamander"
#   add "Kyukyoku Tiger (Japan, 2P Co-op).mra" "_Twin Cobra"
#0728
   add "Sunset Riders (4 Players ver EAC).mra" "_Sunset Riders"
#0712
   add "Michael Jackson's Moonwalker (World) (FD1094-8751 317-0159).mra" "_Michael Jackson's Moonwalker"
#0628
   add "Bakutotsu Kijuutei.mra" "_Bakutotsu Kijuutei"
   add "Rompers (Japan, new version (Rev B)).mra" "_Rompers"
#0622
   add "Super Locomotive.mra" "_Super Locomotive"
#0614
   add "Clutch Hitter (US) (FD1094 317-0176).mra" "_Clutch Hitter"
   add "Tank Force (US, 2 Players).mra" "_Tank Force"
#0531
   add "Alien Storm (World, 2 Players) (FD1094 317-0154).mra" "_Alien Storm"
#0525
   add "Shadow Dancer (World).mra" "_Shadow Dancer"
   add "Bloxeed (Japan) (FD1094 317-0139).mra" "_Bloxeed"
   add "Quester (Japan).mra" "_Quester"
   add "Chou Zetsurinjin Berabowman (Japan, Rev C).mra" "_Chou Zetsurinjin Berabowman"
#0514
   add "Air Assault (World).mra" "_Air Assault"
#0512
   add "Teki Paki.mra" "_Teki Paki"
#0503
   add "Boxy Boy (World, SB2).mra" "_Boxy Boy"
   add "Marchen Maze (Japan).mra" "_Marchen Maze"
   add "Shadowland (YD3).mra" "_Shadowland"
#0419
   add "Blast Off (Japan).mra" "_Blast Off"
   add "Dangerous Seed (Japan).mra" "_Dangerous Seed" 
   add "Dragon Spirit (new version (DS3)).mra" "_Dragon Spirit"
   add "Pistol Daimyo no Bouken (Japan).mra" "_Pistol Daimyo no Bouken" 
#0406
   add "Pac-Mania.mra" "_Pac-Mania"
#0329
   add "Galaga '88.mra" "_Galaga '88"
   add "Toki (World, set 1).mra" "_Toki"
#0216
   add "Vendetta (World, 4 Players, ver. T).mra" "_Vendetta"
#0209
   add "Parodius Da! Shinwa kara Owarai e (World, set 1).mra" "_Parodius Da! Shinwa kara Owarai e"
#0121
   add "Carnival.mra" "_Carnival"
   add "Pulsar.mra" "_Pulsar"
#0107
   add "Jitsuryoku!! Pro Yakyuu (Japan).mra" "_Jitsuryoku!! Pro Yakyuu"
   add "Plus Alpha.mra" "_Plus Alpha"
#0102
add "Hachoo.mra" "_Hachoo"
add "In Your Face (US, Prototype).mra" "_In Your Face"
add "" "_E.D.F. - Earth Defense Force"

#1219
add "Polaris.mra" "_Polaris"
#1208
add "Renegade (US).mra" "_Renegade"
add "Tokio - Scramble Formation (newer).mra" "_Tokio"
#1124
add "Thunder Cross (set 1).mra" "_Thunder Cross"
#1117
add "Gang Busters (set 1).mra" "_Gang Busters"
#1031
add  "Splatter House (World, new version (SH3)).mra" "_Splatter House"
#0924
add "Iga Ninjyutsuden (Japan).mra" "_Ninja Kazan"
#0901
add "The Final Round (version M).mra" "_The Final Round"
#0824
add "Punk Shot (US 4 Players).mra" "_Punk Shot"
add "M.I.A. - Missing in Action (version T).mra" "_M.I.A. - Missing in Action"
#0818
add "Teenage Mutant Ninja Turtles (World 4 Players, version X).mra" "_Teenage Mutant Ninja Turtles"
#0811
add "The Simpsons (4 Players World, set 1).mra" "_The Simpsons"
#0716
add "Saint Dragon (Set 1).mra" "_Saint Dragon"
#0709
add "" "_Avenging Spirit"
#0702
add "P-47 - The Freedom Fighter (Japan).mra" "_P-47 - The Freedom Fighter"
add "The Lord of King (Japan).mra" "_The Astyanax"
#0630
add "Crime Fighters (World 2 players).mra" "_Crime Fighters"
#0617
add  "Alpine Ski.mra" "_Alpine Ski"
add  "Bio Attack.mra" "_Bio Attack"
add  "Front Line.mra" "_Front Line"
add  "High Way Race.mra" "_High Way Race"
add  "Space Cruiser.mra" "_Space Cruiser"
add  "Water Ski.mra" "_Water Ski"
add  "Wild Western.mra" "_Wild Western"
add  "Jungle Hunt.mra" "_Jungle Hunt"
#add  "Elevator Action.mra" "_Elevator Action"
add  "Elevator Action Bootleg.mra" "_Elevator Action"
add  "Jungle King.mra" "_Jungle King"
add  "Kick Start Wheelie King.mra" "_Kick Start Wheelie King"
add  "Pirate Pete.mra" "_Pirate Pete"
add  "Sea Fighter Poseidon.mra" "_Sea Fighter Poseidon"
add  "Space Seeker.mra" "_Space Seeker"
add  "The Tin Star.mra" "_The Tin Star"
add  "Time Tunnel.mra" "_Time Tunnel"
#0609
add "Demons World - Horror Story (Set 3).mra" "_Demon's World"
add "Super Contra (set 1).mra" "_Super Contra"
#0602
add "Rally Bike - Dash Yarou.mra" "_Rally Bike"
add "Kick And Run.mra" "_Kick And Run"
#0527
add "Vimana (Japan).mra" "_Vimana"
add "Same! Same! Same! (2P Set).mra" "_Fire Shark"
#0520
add "Soldam.mra" "_Soldam"
#0513
add "Rod-Land (World, set 1).mra" "_Rod-Land"
#0512
add "Aliens (World set 1).mra" "_Aliens"
add "Arkanoid - Revenge of DOH (World).mra" "_Arkanoid II"
add "Chuka Taisen (World) (P0-028-A PCB).mra" "_Chuka Taisen"
add "Dr. Toppel's Adventure (World).mra" "_Dr. Toppel's Adventure"
add "Extermination (World).mra" "_Extermination"
add "Kageki (World).mra" "_Kageki"
add "Insector X (World).mra" "_Insector X"
add "#sh (World, new version) (P0-043A PCB).mra" "_The NewZealand Story"
#0428
#add "Arkanoid - Revenge of DOH (World).mra" "_Arkanoid II"
#add "M.I.A. - Missing in Action (rev T).mra" "_M.I.A. - Missing in Action"
#add "Teenage Mutant Ninja Turtles (World 4 Players, version X).mra" "_Teenage Mutant Ninja Turtles"
#0416
add "Battletoads.mgl" "_Battletoads"
#0414
add "Haunted Castle (version M).mra" "_Haunted Castle"
#0331
add "Paddle Mania.mra" "_Paddle Mania"
add "The Next Space (Japan).mra" "_The Next Space"
#0330
add "Lethal Thunder (World).mra" "_Lethal Thunder"
add "Blade Master (World).mra" "_Blade Master"
add "Gun Force II (US).mra" "_Gun Force II"
add "Gunforce - Battle Fire Engulfed Terror Island (World).mra" "_Gunforce - Battle Fire Engulfed Terror Island"
add "Hook (World).mra" "_Hook"
add "In The Hunt (World).mra" "_In The Hunt"
add "Mystic Riders (World).mra" "_Mystic Riders"
add "Ninja Baseball Bat Man (World).mra" "_Ninja Baseball Bat Man"
add "R-Type Leo (World).mra" "_R-Type Leo"
add "Undercover Cops (World).mra" "_Undercover Cops"
#0324
add "Out Run (sitdown-upright, Rev B).mra" "_Out Run"
#0224
add "The NewZealand Story (World, new version) (P0-043A PCB).mra" "_The NewZealand Story"
add "Chuka Taisen (World) (P0-028-A PCB).mra" "_Chuka Taisen"
add "Dr. Toppel's Adventure (World).mra" "_Dr. Toppel's Adventure"
add "Plump Pop (Japan).mra" "_Plump Pop"
#0120
add "Wonder Planet (Japan).mra" "_Wonder Planet"
#0118
add "Performan (Japan).mra" "_Performan"
#0113
add "Karnov (US, rev 6).mra" "_Karnov"
#0106
add "Extermination (World).mra" "_Extermination"
#1228
add "Tiger Heli Bootleg.mra" "_Tiger Heli"
#1227
add "SlapFight Bootleg.mra" "_SlapFight"
#1225
add "Pipi & Bibis - Whoopee!! (Z80 sound cpu, set 1).mra" "_Pipi & Bibis"
#1223
add "Chelnov - Atomic Runner (World).mra" "_Chelnov"
add "Karnov (US, rev 6).mra" "_Karnov"
add "Sky Soldiers (US).mra" "_Sky Soldiers"
add "Time Soldiers (US Rev 3).mra" "_Time Soldiers"
#1216
add "Kageki (World).mra" "_Kageki"
#1209
add "Insector X (World).mra" "_Insector X"
#1201
add "Peter Pack Rat.mra" "_Peter Pack Rat"
#1124
add "XSleenaBA.mra" "_Xain'd Sleena"
#1119
add "Crystal Castles.mra" "_Crystal Castles"
#1118
add "Turbo Out Run (Out Run upgrade) (FD1094 317-0118).mra" "_Turbo Out Run"
add "Gang Wars.mra" "_Gang Wars"
#1118
add "Sky Adventure (World).mra" "_Sky Adventure"
#1117
add "Express Raider.mra" "_Express Raider"
#1114
add "Congo Bongo.mra" "_Congo Bongo"
#1113
add "Bosconian - Star Destroyer (new version).mra" "_Bosconian"
add "Tropical Angel.mra" "_Tropical Angel"
#1111
add "Exerion (Jaleco).mra" "_Exerion"
#1109
add "SonSon.mra" "_SonSon"
#1105
add "Out Run (sitdown-upright, Rev B).mra" "_Out Run"
#1010
add "Nova 2001.mra" "_Nova 2001"
#0810
add "Raiders5.mra" "_Raiders5"
#0510
add "BankPanic.mra" "_BankPanic"
#0110
add "Super Hang-On (sitdown-upright) (unprotected).mra" "_Super Hang-On"
#2909
add "P.O.W. - Prisoners of War (US Version 1).mra" "_P.O.W. - Prisoners of War"
#2909
add "Ikari III - The Rescue (World Version 1, 8-Way Joystick).mra" "_Ikari III - The Rescue"
#2509
add "Street Smart (US Version 2).mra" "_Street Smart"
#2509
add "SAR - Search And Rescue (World).mra" "_S.A.R. - Search and Rescue"
#1409
add "Cosmo Police Galivan (12-26-1985).mra" "_Galivan"
#1009
add "Ufo Robo Dangar (4-07-1987).mra" "_Ufo Robo Dangar"
#1009
add "Karate Champ (US).mra" "_Karate Champ"
#1009
add "" "_R-Type II"
#0509
add "" "_Snow Bros. 2"
#0109
add "" "_Hammerin' Harry"
#0109
add "" "_Final Fight AE"
#3008
add "" "_Air Duel"
#3008
add "" "_X Multiply"
#2708
add "Prehistoric Isle in 1930 (World).mra" "_Prehistoric Isle in 1930"
#2508
add "" "_Mr. HELI no Daibouken"
#2508
add "" "_Legend of Hero Tonma"
#2508
add "" "_Dragon Breed"
#2208
add "$RegSourceRoot/chameleon.mra" "_Chameleon"
#1608
add "" "_Gallop"
#1608
add "" "_Image Fight"
#1608
add "" "_Ninja Spirit"
#2407
add "" "_R-Type"
#0207
add "Psychic 5 (World).mra" "_Psychic 5"

dot
