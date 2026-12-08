#!/bin/bash
source ./folders/functions.sh

if [ "$show_system" == "1" ]; then
   dir=$konamim2
else
   dir=$konami
fi

resh=$(exist "Tobe! Polystars (ver JAA).mra")
if  [ "$resh" == "1" ] || [ "$resv" == "1" ]; then

   add "$dir" "H"  "Battle Tryst (ver JAC).mra" "_Battle Tryst"
   add "$dir" "H"  "Evil Night (ver UBA).mra" "_Evil Night"
   add "$dir" "H"  "Heat of Eleven '98 (ver EAA).mra" "_Heat of Eleven '98"
   add "$dir" "H"  "Hell Night (ver EAA).mra" "_Evil Night"
   add "$dir" "H"  "Tobe! Polystars (ver JAA).mra" "_Tobe! Polystars"
   add "$dir" "H"  "Total Vice (ver EBA).mra" "_Total Vice"

   dot
fi
