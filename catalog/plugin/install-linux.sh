#!/bin/bash
# Dr.B's Csound Instrument Library: makes a VST3 plugin for Linux from an instrument that you exported.
# You need not call this file yourself: the line for the Mac, install.sh, comes here when it finds itself on Linux.
# curl -fsSL SITE/catalog/plugin/install.sh | bash -s SITE/catalog/plugin [FILE.zip or folder, or library, or effects]
# It puts the instrument together with a program that has Csound inside, and lays both into ~/.vst3/Csound. It changes nothing else.
main(){
  local base="${1:-https://csound-tutorials.netlify.app/catalog/plugin}" src="$2" keep="${XDG_DATA_HOME:-$HOME/.local/share}/drb-csound" S z k n=0 good=0 all=0 bad="" to="$HOME/.vst3/Csound" d name id t o G
  [ "$(uname -m)" = x86_64 ] || { echo "The plugins for Linux are made for computers with an Intel or AMD processor (x86_64). This one is $(uname -m)."; return 1; }
  for k in curl unzip; do command -v $k > /dev/null || { echo "Please install $k first, and paste the line again."; return 1; }; done
  W=$(mktemp -d /tmp/drb-csound.XXXXXXXX) || return 1; trap 'rm -rf "${W:?}"' EXIT
  case "$src" in library|effects) k="$src"; src="$W/DrB $k.zip"; curl -fsSL "$base/$k.zip" -o "$src" || { echo "The plugin could not be loaded. Check your internet connection."; return 1; };; esac
  if [ -z "$src" ]; then
    d=$(xdg-user-dir DOWNLOAD 2>/dev/null); [ -n "$d" ] && [ "$d" != "$HOME" ] || d="$HOME/Downloads"
    src=$(ls -td "$d/"*" DrB plugin"* "$d/"*" DrB app"* "$d/"*" DrB group"* 2>/dev/null | grep -v "crdownload\|\.part$" | head -1)
    [ -n "$src" ] || { echo "There is no exported instrument in $d. Export one in the Library first."; return 1; }
  fi
  echo; echo "$(basename "$src")"
  if [ -d "$src" ]; then S="$src"; else unzip -qo "$src" -d "$W/in" || { echo "The file could not be opened. Export it again."; return 1; }; S="$W/in"; fi
  mkdir -p "$W/many" "$W/shell" "$W/old" "$keep" "$to"; G=$(find "$S" -maxdepth 3 -name group.txt | head -1)
  if [ -n "$G" ]; then for z in "$(dirname "$G")"/*.zip; do [ -f "$z" ] && { all=$((all+1)); unzip -qo "$z" -d "$W/many/$(printf %03d $all)"; }; done
  else k=$(find "$S" -maxdepth 3 -name drb.txt | head -1); [ -n "$k" ] || { echo "This is not an instrument from the Library. Export it again."; return 1; }; all=1; mkdir "$W/many/001"; cp -R "$(dirname "$k")" "$W/many/001/"; fi
  echo "Getting the program with Csound for Linux (4 MB)."
  if curl -fsSL "$base/shell-linux.zip" -o "$W/shell.zip"; then cp "$W/shell.zip" "$keep/shell-linux.zip"; elif [ -f "$keep/shell-linux.zip" ]; then echo "No internet: using the one from last time."; cp "$keep/shell-linux.zip" "$W/shell.zip"; else echo "It could not be loaded. Check your internet connection."; return 1; fi
  unzip -qo "$W/shell.zip" -d "$W/shell" && [ -f "$W/shell/DrbShell.so" ] || { echo "The program with Csound is damaged. Try again."; return 1; }
  for z in "$W/many"/*; do n=$((n+1)); [ $all -gt 1 ] && { echo; echo "$n of $all"; }
    k=$(find "$z" -maxdepth 3 -name drb.txt | head -1); S=$(dirname "$k"); val(){ awk -F'\t' -v k="$1" '$1==k{sub(/\r$/,"",$2);print $2;exit}' "$S/drb.txt"; }
    name=$(val name | tr -d '/' | sed 's/^[. ]*//'); id=$(val id)
    if [ -z "$name" ] || [ -z "$id" ] || [ ! -f "$S/Instrument/instrument.csd" ]; then bad="$bad
  number $n"; continue; fi
    t="$W/new$n/$name.vst3"; mkdir -p "$t/Contents/x86_64-linux" "$t/Contents/Resources/Instrument"
    cp "$W/shell/DrbShell.so" "$t/Contents/x86_64-linux/$name.so" && cp "$W/shell/drb-panel" "$t/Contents/x86_64-linux/" && cp "$S/Instrument/"* "$t/Contents/Resources/Instrument/" && printf '%s\n' "$id" > "$t/Contents/Resources/drb-id.txt" && chmod 755 "$t/Contents/x86_64-linux/"* || { bad="$bad
  $name"; continue; }
    # an earlier version of the same instrument makes room
    for o in "$to"/*.vst3; do [ -f "$o/Contents/Resources/drb-id.txt" ] && [ "$(cat "$o/Contents/Resources/drb-id.txt")" = "$id" ] && mv "$o" "$W/old/$n-$(basename "$o")"; done
    if [ -e "$to/$name.vst3" ]; then mv "$to/$name.vst3" "$W/old/x$n"; fi
    if mv "$t" "$to/"; then echo "Installed: $to/$name.vst3"; good=$((good+1)); else bad="$bad
  $name"; fi
  done
  echo
  [ $good -gt 0 ] || { echo "Something went wrong. The lines above say what."; return 1; }
  if [ $all = 1 ]; then echo "Done. $name"; else echo "Done. $good of $all are installed."; fi
  echo "Start your music program again, or let it look for new plugins. They all begin with the word Csound. In Reaper, Bitwig or Ardour, you find them among the VST3 plugins."
  if ldd "$W/shell/drb-panel" 2>/dev/null | grep -q "not found"; then
    echo; echo "One thing is missing: the window of the plugin needs WebKitGTK 4.1. Without it, the plugin plays, but shows no panel. Install it with"
    if command -v apt > /dev/null; then echo "  sudo apt install libwebkit2gtk-4.1-0"; elif command -v dnf > /dev/null; then echo "  sudo dnf install webkit2gtk4.1"; elif command -v pacman > /dev/null; then echo "  sudo pacman -S webkit2gtk-4.1"; else echo "  the package manager of your Linux: look for webkit2gtk 4.1"; fi; fi
  [ -z "$bad" ] || { echo "These did not work. Export them again:$bad"; return 1; }
}
main "$@"
