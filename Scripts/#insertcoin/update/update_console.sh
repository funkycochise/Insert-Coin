#!/bin/bash
source /media/fat/Scripts/#insertcoin/folders/setup.sh

loadsetup
neogeocore=$(ini_get "$ini" neogeo)
mkdir -p /media/fat/Scripts/temp

function installPSX {
  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/PSX.zip -O -k -s --output /media/fat/Scripts/temp/PSX.zip
  if [ -f "/media/fat/Scripts/temp/PSX.zip" ];
  then
    unzip -qq /media/fat/Scripts/temp/PSX.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/PSX.zip
    cd /media/fat/Scripts/temp
    installed="0"
    for f in $(ls ./*.rbf)
    do
      if [ "${f:2:3}" == "PSX" ];  then
         if [ "$dualsdram" == "0" ] || [ "$dualsdram" == "2" ]; then
            target="${f:2:${#f}}"
            cp $f $CONSOLE/$target
            touch $CONSOLE/$target >/dev/null
            installed="1"
         fi
      elif [ "${f:2:4}" == "Dual" ];  then
         #echo "$dualsdram"
         if [ "$dualsdram" == "1" ] || [ "$dualsdram" == "2" ]; then
            target="PSX_Dual_${f:11:${#f}}"
            #echo "move to $CONSOLE/$target"
            cp $f $CONSOLE/$target
            touch $CONSOLE/$target >/dev/null
            installed="1"
         fi
      fi
      rm -r $f
    done
    if [ "$installed" == "1" ]; then
       #remove other core for the system
       #echo "find for PSX"
       find $CONSOLE -maxdepth 1 -type f -name "PSX*" ! -name "$target" -delete
       echo -e "${BLUE}${CHECK}${NC} PSX"
    fi
  fi
}

function installS32X {
  cd /media/fat/Scripts/temp || return
  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/S32X.zip -O -k -s --output /media/fat/Scripts/temp/S32X.zip
  if [ -f "/media/fat/Scripts/temp/S32X.zip" ];
  then
    unzip -qq S32X.zip
    rm -r S32X.zip

    for f in $(ls ./*.rbf)
    do
      target=${f:2:${#f}}
      #echo "source: $f"
      #echo "target: $target"
      mv $f $CONSOLE/$target --force
      touch $CONSOLE/$target >/dev/null
      #remove other core for the system
      #echo "find for S32X"
      find $CONSOLE -maxdepth 1 -type f -name "S32X*" ! -name "$target" -delete
      echo -e "${BLUE}${CHECK}${NC} S32X"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
  fi
}

function installSaturn {
  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/Saturn.zip -O -k -s --output /media/fat/Scripts/temp/Saturn.zip
  if [ -f "/media/fat/Scripts/temp/Saturn.zip" ];
  then
    unzip -qq /media/fat/Scripts/temp/Saturn.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/Saturn.zip

    cd /media/fat/Scripts/temp
    installed="0"
    find $CONSOLE -maxdepth 1 -type f -name "Saturn*.rbf" -delete
    for f in $(ls ./*.rbf)
    do
      #echo "found : $f"
      if [ "${f:2:3}" == "STV" ];  then
         target="ST-V${f:12:${#f}}"
         #echo "STV:$stv $target"
         #echo "cp $f to $CORE/$target"
         cp $f $CORE/$target
         touch $CORE/$target >/dev/null
         find $CORE -maxdepth 1 -type f -name "ST-V*.rbf" ! -name "$target" -delete
      elif [ "${f:2:6}" == "Saturn" ];  then
            if [ "$dualsdram" == "0" ] || [ "$dualsdram" == "2" ]; then
 
               sattarget="${f:2:${#f}}"
               #echo "cp $f to $CONSOLE/$sattarget"
               cp $f $CONSOLE/$sattarget
               touch $CONSOLE/$sattarget >/dev/null
               installed="1"
            fi
      elif [ "${f:2:4}" == "Dual" ];  then
         if [ "$dualsdram" == "1" ] || [ "$dualsdram" == "2" ]; then
            dualsat="Saturn_Dual${f:13:${#f}}"
            #echo "cp $f to $CONSOLE/$dualsat"
            cp $f $CONSOLE/$dualsat
            touch $CONSOLE/$dualsat >/dev/null
            installed="1"
         fi
      fi

      rm -r $f
    done
    if [ "$installed" == "1" ]; then
       #echo "sattarget=$sattarget"
       #echo "dualsat=$dualsat"
       #if [ "$dualsdram" == "0" ]; then
       #   find $CONSOLE -maxdepth 1 -type f -name "Saturn*.rbf" ! -name $sattarget -delete
       #else
       #   find $CONSOLE -maxdepth 1 -type f -name "Saturn*.rbf" ! -name $sattarget ! -name $dualsat -delete
       #fi 
       #find $CONSOLE -maxdepth 1 -type f -name "Saturn*.rbf"
     

      #echo "find for Saturn $sattarget"
      echo -e "${BLUE}${CHECK}${NC} Saturn"
    fi
  fi
  
}

function installSGB {
  cd /media/fat/Scripts/temp || return
  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/SGB.zip -O -k -s --output /media/fat/Scripts/temp/SGB.zip
  if [ -f "/media/fat/Scripts/temp/SGB.zip" ];
  then
    unzip -qq SGB.zip
    rm -r SGB.zip
    for f in $(ls ./*.rbf)
    do
      target=${f:2:${#f}}
      #echo "source: $f"
      #echo "target: $target"
      mv $f $CONSOLE/$target --force
      touch $CONSOLE/$target >/dev/null
      #remove other core for the system
      #echo "find for SGB"
      find $CONSOLE -maxdepth 1 -type f -name "SGB*" ! -name "$target" -delete
      echo -e "${BLUE}${CHECK}${NC} SGB"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
  fi
}

function installNeoGeo {
  cd /media/fat/Scripts/temp || return
  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/NeoGeo.zip -O -k -s --output /media/fat/Scripts/temp/NeoGeo.zip
  if [ -f "/media/fat/Scripts/temp/NeoGeo.zip" ];
  then
    unzip -qq NeoGeo.zip
    rm -r NeoGeo.zip
    for f in $(ls ./*.rbf)
    do
      target=${f:2:${#f}}
      #echo "source: $f"
      #echo "target: $target"
      mv $f $CONSOLE/$target --force
      touch $CONSOLE/$target >/dev/null
      #remove other core for the system
      #echo "find for Neogeo"
      find $CONSOLE -maxdepth 1 -type f -name "NeoGeo_*" ! -name "$target" -delete
      echo -e "${BLUE}${CHECK}${NC} Neogeo"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
  fi
}

function installN64 {
  cd /media/fat/Scripts/temp || return
  GAMES=/media/fat/games/N64
  CONSOLE=/media/fat/_Console
  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/N64.zip -O -k -s --output /media/fat/Scripts/temp/N64.zip
  if [ -f "/media/fat/Scripts/temp/N64.zip" ];
  then
    unzip -qq N64.zip
    rm -r N64.zip
    wget https://raw.githubusercontent.com/MiSTer-devel/N64_ROM_Database/main/N64-database.txt --quiet

    for f in $(ls ./*.*)
    do
      target=${f:2:${#f}}
      #echo "source: $f"
      #echo "target: $target"
      if [ "$target" == "boot.rom" ]; then
        #echo "boot.rom"
        if [ ! -d "$GAMES" ] 
        then
          mkdir $GAMES
        fi
        if [ ! -f "$GAMES/$target" ] 
        then
          cp $f $GAMES/$target
        fi
        rm -r ./$f
      elif [ "$target" == "boot1.rom" ]; then
        #echo "boot.rom"
        if [ ! -d "$GAMES" ] 
        then
          mkdir $GAMES
        fi
        if [ ! -f "$GAMES/$target" ] 
        then
          cp $f $GAMES/$target
        fi
        rm -r ./$f    
      elif [ "$target" == "N64-database.txt" ]; then
        #echo "N64-database.txt"
        #ls $f
        if [ -f "$GAMES/N64-database.txt" ] 
        then
          rm -r  $GAMES/N64-database.txt
        fi
        cp $f $GAMES/N64-database.txt
        touch $GAMES/N64-database.txt
        #if [ ! -f "$GAMES/$target" ] 
        #then
        #  cp $f $GAMES/$target
        #fi
        rm -r ./$f
      elif [ "${target:0:3}" == "N64" ]; then
        #echo "N64: $target"
        mv $f $CONSOLE/$target
        touch $CONSOLE/$target
        if [ "${#target}" -lt 22 ]; then
           if [ "${target:0:3}" == "N64" ]; then
              #remove other core for the system
              #echo "find for N64"
              find $CONSOLE -maxdepth 1 -type f -name "N64*" ! -name "$target" -delete
           fi
        else
          if [ "${target:0:9}" == "N64_Turbo" ]; then
            #remove other core for the system
            #echo "find for N64_Turbo"
            find $CONSOLE -maxdepth 1 -type f -name "N64_Turbo*" ! -name "$target" -delete
          fi
        fi
      fi
   
      #mv $f $CONSOLE/$target --force
      #touch $CONSOLE/$target >/dev/null

      #clean any file left
      #if test -f "./$f"; then
      #  rm -r ./$f
      #fi
    done
    echo -e "${BLUE}${CHECK}${NC} N64"
  fi
}

function installJaguar {
  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/Jaguar.zip -O -k -s --output /media/fat/Scripts/temp/Jaguar.zip
  if [ -f "/media/fat/Scripts/temp/Jaguar.zip" ];
  then
    unzip -qq /media/fat/Scripts/temp/Jaguar.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/Jaguar.zip 

    cd /media/fat/Scripts/temp
    installed="0"
    for f in $(ls ./*.rbf)
    do
      #echo "file: $f"
      if [ "${f:2:6}" == "Jaguar" ];  then
         if [ "$dualsdram" == "0" ] || [ "$dualsdram" == "2" ]; then
            target="${f:2:${#f}}"
            #echo "move to $CONSOLE/$target"
            cp $f $CONSOLE/$target
            touch $CONSOLE/$target >/dev/null
            installed="1"
         fi
      elif [ "${f:2:4}" == "Dual" ];  then
         #echo "$dualsdram"
         if [ "$dualsdram" == "1" ] || [ "$dualsdram" == "2" ]; then
            target="Jaguar_Dual${f:13:${#f}}"
            #echo "move to $CONSOLE/$target"
            cp $f $CONSOLE/$target
            touch $CONSOLE/$target >/dev/null
            installed="1"
         fi
      fi
      rm -r $f
    done
    if [ "$installed" == "1" ]; then
       #remove other core for the system
       #echo "find for Jaguar"
       find $CONSOLE -maxdepth 1 -type f -name "Jaguar*" ! -name "$target" -delete
       echo -e "${BLUE}${CHECK}${NC} Jaguar"
    fi
  fi
}


function installCDi {
  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/CDi.zip -O -k -s --output /media/fat/Scripts/temp/CDi.zip
  if [ -f "/media/fat/Scripts/temp/CDi.zip" ];
  then

    unzip -qq /media/fat/Scripts/temp/CDi.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/CDi.zip 

    cd /media/fat/Scripts/temp
    installed="0"
    for f in $(ls ./*.rbf)
    do
      #echo "file: $f"
      target="${f:2:${#f}}"
      #echo "target: $target"
      target="$f"
      mv $f $CONSOLE/$target
      touch $CONSOLE/$target >/dev/null
      installed="1"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
    if [ "$installed" == "1" ]; then
       #remove other core for the system
       #echo "find for CDi"
       target="${f:2:${#f}}"
       #echo "target: $target"
       find $CONSOLE -maxdepth 1 -type f -name "CDi*" ! -name "$target" -delete
       echo -e "${BLUE}${CHECK}${NC} CDi"
    fi
  fi
}


function installPCE {
  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/TurboGrafx16.zip -O -k -s --output /media/fat/Scripts/temp/TurboGrafx16.zip
  if [ -f "/media/fat/Scripts/temp/TurboGrafx16.zip" ];
  then
    unzip -qq /media/fat/Scripts/temp/TurboGrafx16.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/TurboGrafx16.zip 

    #echo "remove previous pce cores"
    #for f in $(ls /media/fat/_Console/TurboGrafx16*.rbf )
    #do
    #   #echo "file $f"
    #   rm -r $f
    #done

    cd /media/fat/Scripts/temp
    installed="0"
    for f in $(ls ./*.rbf)
    do
      #echo "file: $f"
      target="${f:2:${#f}}"
      #echo "TurboGrafx16 target: $target"
      target=$f
      mv $f $CONSOLE/$target
      touch $CONSOLE/$target >/dev/null
      installed="1"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
    if [ "$installed" == "1" ]; then
       #remove other core for the system
       #echo "find for TurboGrafx16"
       target="${f:2:${#f}}"
       #echo "target: $target"
       find $CONSOLE -maxdepth 1 -type f -name "TurboGrafx16*" ! -name "$target" -delete
       echo -e "${BLUE}${CHECK}${NC} TurboGrafx16"
    fi
  fi
}

function installNES {

  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/NES.zip -O -k -s --output /media/fat/Scripts/temp/NES.zip
  if [ -f "/media/fat/Scripts/temp/NES.zip" ];
  then
    unzip -qq /media/fat/Scripts/temp/NES.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/NES.zip 

    #echo "remove previous nes cores"
    #for f in $(ls /media/fat/_Console/NES*.rbf )
    #do
    #   #echo "file $f"
    #   rm -r $f
    #done

    cd /media/fat/Scripts/temp
    installed="0"
    for f in $(ls ./*.rbf)
    do
      #echo "file: $f"
      target="${f:2:${#f}}"
      #echo "NES target: $target"
      target=$f
      mv $f $CONSOLE/$target
      touch $CONSOLE/$target >/dev/null
      installed="1"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
    if [ "$installed" == "1" ]; then
       #remove other core for the system
       #echo "find for NES"
       target="${f:2:${#f}}"
       #echo "target: $target"
       find $CONSOLE -maxdepth 1 -type f -name "NES*" ! -name "$target" -delete
       echo -e "${BLUE}${CHECK}${NC} NES"
    fi
  fi
}

function installSNES {

  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/SNES.zip -O -k -s --output /media/fat/Scripts/temp/SNES.zip
  if [ -f "/media/fat/Scripts/temp/SNES.zip" ];
  then
    unzip -qq /media/fat/Scripts/temp/SNES.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/SNES.zip 

    #echo "remove previous snes cores"
    #for f in $(ls /media/fat/_Console/SNES*.rbf )
    #do
    #   #echo "file $f"
    #   rm -r $f
    #done

    cd /media/fat/Scripts/temp
    installed="0"
    for f in $(ls ./*.rbf)
    do
      #echo "file: $f"
      target="${f:2:${#f}}"
      #echo "SNES target: $target"
      target=$f
      mv $f $CONSOLE/$target
      touch $CONSOLE/$target >/dev/null
      installed="1"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
    if [ "$installed" == "1" ]; then
       #remove other core for the system
       #echo "find for SNES"
       target="${f:2:${#f}}"
       #echo "target: $target"
       find $CONSOLE -maxdepth 1 -type f -name "SNES*" ! -name "$target" -delete
       echo -e "${BLUE}${CHECK}${NC} SNES"
    fi
  fi
}

function installMegadrive {

  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/Megadrive.zip -O -k -s --output /media/fat/Scripts/temp/Megadrive.zip
  if [ -f "/media/fat/Scripts/temp/Megadrive.zip" ];
  then
    unzip -qq /media/fat/Scripts/temp/Megadrive.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/Megadrive.zip 

    #echo "remove previous Megadrive cores"
    #for f in $(ls /media/fat/_Console/Megadrive*.rbf )
    #do
    #   #echo "file $f"
    #   rm -r $f
    #done

    cd /media/fat/Scripts/temp
    installed="0"
    for f in $(ls ./*.rbf)
    do
      #echo "file: $f"
      target="${f:2:${#f}}"
      #echo "Megadrive target: $target"
      target=$f
      mv $f $CONSOLE/$target
      touch $CONSOLE/$target >/dev/null
      installed="1"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
    if [ "$installed" == "1" ]; then
       #remove other core for the system
       #echo "find for Megadrive"
       target="${f:2:${#f}}"
       #echo "target: $target"
       
       find $CONSOLE -maxdepth 1 -type f -name "MegaDrive*" ! -name "MegaDrive_Paprium*" ! -name "$target" -delete
       echo -e "${BLUE}${CHECK}${NC} MegaDrive"
    fi
  fi
}

function installVirtualBoy {

  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/VirtualBoy.zip -O -k -s --output /media/fat/Scripts/temp/VirtualBoy.zip
  if [ -f "/media/fat/Scripts/temp/VirtualBoy.zip" ];
  then
    unzip -qq /media/fat/Scripts/temp/VirtualBoy.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/VirtualBoy.zip 

    #echo "remove previous VirtualBoy cores"
    #for f in $(ls /media/fat/_Console/VirtualBoy*.rbf )
    #do
    #   #echo "file $f"
    #   rm -r $f
    #done

    cd /media/fat/Scripts/temp
    installed="0"
    for f in $(ls ./*.rbf)
    do
      #echo "file: $f"
      target="${f:2:${#f}}"
      #echo "VirtualBoy target: $target"
      target=$f
      mv $f $CONSOLE/$target
      touch $CONSOLE/$target >/dev/null
      installed="1"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
    if [ "$installed" == "1" ]; then
       #remove other core for the system
       #echo "find for VirtualBoy"
       target="${f:2:${#f}}"
       #echo "target: $target"
       
       find $CONSOLE -maxdepth 1 -type f -name "VirtualBoy*" ! -name "$target" -delete
       echo -e "${BLUE}${CHECK}${NC} VirtualBoy"
    fi
  fi
}

function installpana3DO {

  curl /media/fat/Scripts/temp https://raw.githubusercontent.com/funkycochise/Insert-Coin_Res/main/3DO.zip -O -k -s --output /media/fat/Scripts/temp/3DO.zip
  if [ -f "/media/fat/Scripts/temp/3DO.zip" ];
  then
    unzip -qq /media/fat/Scripts/temp/3DO.zip -d /media/fat/Scripts/temp
    rm -r /media/fat/Scripts/temp/3DO.zip 

    #echo "remove previous 3DO cores"
    #for f in $(ls /media/fat/_Console/3DO*.rbf )
    #do
    #   #echo "file $f"
    #   rm -r $f
    #done

    cd /media/fat/Scripts/temp
    installed="0"
    for f in $(ls ./*.rbf)
    do
      #echo "file: $f"
      target="${f:2:${#f}}"
      #echo "3DO target: $target"
      target=$f
      mv $f $CONSOLE/$target
      touch $CONSOLE/$target >/dev/null
      installed="1"
      #clean any file left
      if test -f "./$f"; then
        rm -r ./$f
      fi
    done
    if [ "$installed" == "1" ]; then
       #remove other core for the system
       #echo "find for VirtualBoy"
       target="${f:2:${#f}}"
       #echo "target: $target"
       
       find $CONSOLE -maxdepth 1 -type f -name "3DO*" ! -name "$target" -delete
       echo -e "${BLUE}${CHECK}${NC} 3DO"
    fi
  fi
}



echo -e "Getting latest console cores"

if [ "$psx" == "1" ]; then
  installPSX
fi
if [ "$s32x" == "1" ]; then
  installS32X
fi
if [ "$saturn" == "1" ]; then
  installSaturn
fi
if [ "$sgb" == "1" ]; then
  installSGB
fi
if [ "$neogeocore" == "1" ]; then
  installNeoGeo
fi
if [ "$n64" == "1" ]; then
  installN64
fi
if [ "$jaguar" == "1" ]; then
  installJaguar
fi
if [ "$cdi" == "1" ]; then
  installCDi
fi
if [ "$pce" == "1" ]; then
  installPCE
fi
if [ "$nes" == "1" ]; then
  installNES
fi
if [ "$snes" == "1" ]; then
  installSNES
fi
if [ "$megadrive" == "1" ]; then
  installMegadrive
fi
if [ "$virtualboy" == "1" ]; then
  installVirtualBoy
fi
if [ "$pana3do" == "1" ]; then
  installpana3DO
fi



echo -e "${GREEN}${CHECK}${NC} Completed"
