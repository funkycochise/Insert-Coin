#!/bin/bash
source /media/fat/Scripts/#insertcoin/folders/setup.sh

src="/media/fat/_Pinedra Collection/ Pinedra Collection.mgl"
trouve=0
for dest in "/media/fat/_#Insert-Coin" "/media/fat/_Arcade/_#Insert-Coin"; do
   [ -d "$dest" ] || continue
   trouve=1
   if cp -f "$src" "$dest/Pinedra Collection.mgl"; then
      echo "copied : $dest/Pinedra Collection.mgl"
   else
      echo "failed to  de la copy to $dest"
      exit 1
   fi
done

[ "$trouve" -eq 1 ] || echo "Insert-Coin folder not found"
exit 0