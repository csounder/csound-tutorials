#!/bin/bash
# Dr.B's Csound Instrument Library: makes a Mac plugin or app from an instrument that you exported in the Studio.
# curl -fsSL SITE/catalog/plugin/install.sh | bash -s SITE/catalog/plugin [FILE.zip or folder]
# With the word library in place of the file, it installs the one plugin with the whole Library in it, and with the word effects the one with all the effects.
# A download with the name "... DrB group" holds many of them, and they are all installed one after the other.
# It gets the shell (Csound in an Audio Unit, a VST3 and an app), puts the instrument into it, signs it on this Mac (ad hoc) and installs it.
# An older version of the same plugin is moved into the temporary folder of this script, never deleted by its own name.
# one instrument: the folder with drb.txt in it. Adds its names to DONE, or to BAD
one(){
  local S="$1" name id sub about ok=1 o k d t P; T=$((T+1))
  [ -f "$S/drb.txt" ] && [ -f "$S/Instrument/instrument.csd" ] || { echo "This is not an instrument from the Studio. Export it again."; return 1; }
  val(){ awk -F'\t' -v k="$1" '$1==k{print $2}' "$S/drb.txt"; }
  name=$(val name | head -1 | tr -d '/:' | sed 's/^[. ]*//'); id=$(val id | head -1); sub=$(val subtype | head -1); about=$(val about | head -1)
  [ -n "$name" ] && [ -n "$id" ] || { echo "The instrument has no name. Export it again."; return 1; }
  LAST="$name"
  while read -r k; do
    case "$k" in component) d="$HOME/Library/Audio/Plug-Ins/Components";; vst3) d="$HOME/Library/Audio/Plug-Ins/VST3/Csound";; app) d="/Applications"; [ -w "$d" ] || d="$HOME/Applications";; *) continue;; esac
    P=$(find "$W/shell" -maxdepth 1 -name "*.$k" | head -1); [ -n "$P" ] || { echo "The shell has no $k."; ok=0; continue; }
    mkdir -p "$W/new$T"; t="$W/new$T/$name.$k"; cp -Rp "$P" "$t" || { ok=0; continue; }; [ -d "$t/Contents/_CodeSignature" ] && mv "$t/Contents/_CodeSignature" "$W/old/sign-$T-$k"
    mkdir -p "$t/Contents/Resources/Instrument"; cp "$S/Instrument/"* "$t/Contents/Resources/Instrument/"
    put(){ plutil -replace "$1" -string "$2" "$t/Contents/Info.plist" || ok=0; }
    put CFBundleIdentifier "$id.$k"; put CFBundleName "$name"; put NSMicrophoneUsageDescription "$name can record a sound of your own. It stays on this computer."
    [ -f "$S/icon.icns" ] && cp "$S/icon.icns" "$t/Contents/Resources/Instrument.icns" && put CFBundleIconFile Instrument
    if [ "$k" = component ]; then put AudioComponents.0.name "Csound: $name"; put AudioComponents.0.description "$about"; put AudioComponents.0.subtype "$sub"; [ "$(val kind | head -1)" = fx ] && put AudioComponents.0.type aufx; fi
    xattr -cr "$t"
    if codesign --force --deep --sign - "$t" 2>"$W/sign.txt"; then
      mkdir -p "$d"; [ "$k" = vst3 ] && [ -d "$HOME/Library/Audio/Plug-Ins/VST3/$name.vst3/Contents/Resources/Instrument" ] && mv "$HOME/Library/Audio/Plug-Ins/VST3/$name.vst3" "$W/old/vst3-2-$T" # an older one outside the folder Csound
      [ -e "$d/$name.$k" ] && mv "$d/$name.$k" "$W/old/$T-$k"
      # the same instrument under its earlier name: two of them would be in each other's way
      for o in "$d"/*."$k" "$HOME/Library/Audio/Plug-Ins/VST3"/*.vst3; do case "$o" in *."$k") ;; *) continue;; esac
        [ -f "$o/Contents/Info.plist" ] && [ "$(plutil -extract CFBundleIdentifier raw -o - "$o/Contents/Info.plist" 2>/dev/null)" = "$id.$k" ] && { N=$((N+1)); mv "$o" "$W/old/earlier-$N" && echo "Its earlier version, $(basename "$o"), is replaced."; }
      done
      [ "$k" = app ] && [ "$d" = /Applications ] && [ -e "$HOME/Applications/$name.app" ] && mv "$HOME/Applications/$name.app" "$W/old/app2-$T" # an earlier installer put it there
      if mv "$t" "$d/"; then echo "Signed and installed: $d/$name.$k"; touch "$d/$name.$k"; if [ "$k" = app ]; then APP="$d/$name.app"; /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$APP" 2>/dev/null; else PLUGS=1; fi; else ok=0; fi
    else cat "$W/sign.txt"; ok=0; fi
  done < <(val make)
  [ $ok = 1 ]
}
main(){
  local base="${1:-https://csound-tutorials.netlify.app/catalog/plugin}" src="$2" keep="$HOME/Library/Application Support/DrB Csound" S k z c=0 all=0 good=0 G="" BAD=""
  T=0; N=0; APP=""; PLUGS=""; LAST=""
  if [ "$(uname)" = Linux ]; then curl -fsSL "$base/install-linux.sh" | bash -s "$base" "$src"; return; fi
  [ "$(uname)" = Darwin ] || { echo "This is for a Mac."; return 1; }
  W=$(mktemp -d /tmp/drb-csound.XXXXXXXX) || return 1
  trap 'rm -rf "${W:?}"' EXIT
  case "$src" in library|effects) k="$src"; src="$W/DrB $k.zip"; curl -fsSL "$base/$k.zip" -o "$src" || { echo "The plugin could not be loaded. Check your internet connection."; return 1; };; esac
  if [ -z "$src" ]; then
    ls "$HOME/Downloads" >/dev/null 2>&1 || { echo "Terminal may not open your Downloads folder. Allow it in System Settings, Privacy & Security, Files and Folders, and paste the line again."; return 1; }
    src=$(ls -td "$HOME/Downloads/"*" DrB plugin"* "$HOME/Downloads/"*" DrB app"* "$HOME/Downloads/"*" DrB group"* 2>/dev/null | grep -v crdownload | head -1)
  fi
  [ -n "$src" ] || { echo "There is no exported instrument in your Downloads folder. Press Export in the Studio first."; return 1; }
  echo; echo "$(basename "$src")"
  if [ -d "$src" ]; then S="$src"; else ditto -xk "$src" "$W/in" || { echo "The file could not be opened. Export it again."; return 1; }; S="$W/in"; fi
  G=$(find "$S" -maxdepth 3 -name group.txt | head -1)
  mkdir "$W/many" "$W/old" "$W/shell"
  if [ -n "$G" ]; then # a group: every download inside gets a folder of its own
    for z in "$(dirname "$G")"/*.zip; do [ -f "$z" ] || continue; all=$((all+1)); ditto -xk "$z" "$W/many/$(printf %03d $all)"; done
  else k=$(find "$S" -maxdepth 3 -name drb.txt | head -1); [ -n "$k" ] || { echo "This is not an instrument from the Studio. Export it again."; return 1; }
    all=1; mkdir "$W/many/001"; cp -R "$(dirname "$k")" "$W/many/001/"; fi
  [ $all -gt 0 ] || { echo "There is nothing in this group. Export it again."; return 1; }
  [ $all -gt 1 ] && echo "$all instruments are in this group."
  echo "Getting the shell with Csound (13 MB)."; mkdir -p "$keep"
  if curl -fsSL "$base/shell.zip" -o "$W/shell.zip"; then cp "$W/shell.zip" "$keep/shell.zip"
  elif [ -f "$keep/shell.zip" ]; then echo "No internet: using the shell from last time."; cp "$keep/shell.zip" "$W/shell.zip"
  else echo "The shell could not be loaded. Check your internet connection."; return 1; fi
  ditto -xk "$W/shell.zip" "$W/shell" || return 1
  for z in "$W/many"/*; do c=$((c+1)); [ $all -gt 1 ] && { echo; echo "$c of $all"; }
    k=$(find "$z" -maxdepth 3 -name drb.txt | head -1); LAST=""
    if one "$(dirname "$k")"; then good=$((good+1)); else BAD="$BAD
  ${LAST:-number $c}"; fi
  done
  [ -n "$PLUGS" ] && killall -9 AudioComponentRegistrar 2>/dev/null
  echo
  [ $good -gt 0 ] || { echo "Something went wrong. The lines above say what."; return 1; }
  if [ $all = 1 ]; then echo "Done. $LAST"; else echo "Done. $good of $all are installed."; fi
  if [ -n "$APP" ]; then echo "The apps are in your folder $(dirname "$APP"). They all begin with the word Csound."
    [ -n "$DRB_NO_OPEN" ] || { open -R "$APP"; [ $all = 1 ] && { sleep 1; open "$APP"; }; }; fi
  if [ -n "$PLUGS" ]; then echo "Start your music program again. All plugins of the Library begin with the word Csound."
    echo "Ableton Live: Plug-Ins, then Audio Units or VST3, then Csound. Logic: Csound in the list of the makers."
    echo "If they are not there: in Live, open Settings, Plug-Ins, and press Rescan."; fi
  [ -z "$BAD" ] || { echo "These did not work. The lines above say why:$BAD"; return 1; }
}
main "$@"
