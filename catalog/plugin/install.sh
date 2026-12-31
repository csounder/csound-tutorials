#!/bin/bash
# Dr.B's Csound Instrument Library: makes a Mac plugin or app from an instrument that you exported in the Studio.
# curl -fsSL SITE/catalog/plugin/install.sh | bash -s SITE/catalog/plugin [FILE.zip or folder]
# With the word library in place of the file, it installs the one plugin with the whole Library in it, and with the word effects the one with all the effects.
# It gets the shell (Csound in an Audio Unit, a VST3 and an app), puts the instrument into it, signs it on this Mac (ad hoc) and installs it.
# An older version of the same plugin is moved into the temporary folder of this script, never deleted by its own name.
main(){
  local base="${1:-https://csound-tutorials.netlify.app/catalog/plugin}" src="$2" keep="$HOME/Library/Application Support/DrB Csound" S P k d t
  [ "$(uname)" = Darwin ] || { echo "This is for a Mac."; return 1; }
  W=$(mktemp -d /tmp/drb-csound.XXXXXXXX) || return 1
  trap 'rm -rf "${W:?}"' EXIT
  case "$src" in library|effects) k="$src"; src="$W/DrB $k.zip"; curl -fsSL "$base/$k.zip" -o "$src" || { echo "The plugin could not be loaded. Check your internet connection."; return 1; };; esac
  if [ -z "$src" ]; then
    ls "$HOME/Downloads" >/dev/null 2>&1 || { echo "Terminal may not open your Downloads folder. Allow it in System Settings, Privacy & Security, Files and Folders, and paste the line again."; return 1; }
    src=$(ls -td "$HOME/Downloads/"*" DrB plugin"* "$HOME/Downloads/"*" DrB app"* 2>/dev/null | grep -v crdownload | head -1)
  fi
  [ -n "$src" ] || { echo "There is no exported instrument in your Downloads folder. Press Export in the Studio first."; return 1; }
  echo; echo "$(basename "$src")"
  if [ -d "$src" ]; then S="$src"; else ditto -xk "$src" "$W/in" || { echo "The file could not be opened. Export it again."; return 1; }; S=$(find "$W/in" -maxdepth 3 -name drb.txt | head -1); S=$(dirname "$S"); fi
  [ -f "$S/drb.txt" ] && [ -f "$S/Instrument/instrument.csd" ] || { echo "This is not an instrument from the Studio. Export it again."; return 1; }
  val(){ awk -F'\t' -v k="$1" '$1==k{print $2}' "$S/drb.txt"; }
  local name id sub about
  name=$(val name | head -1 | tr -d '/:' | sed 's/^[. ]*//'); id=$(val id | head -1); sub=$(val subtype | head -1); about=$(val about | head -1)
  [ -n "$name" ] && [ -n "$id" ] || { echo "The instrument has no name. Export it again."; return 1; }
  echo "Getting the shell with Csound (13 MB)."; mkdir -p "$keep"
  if curl -fsSL "$base/shell.zip" -o "$W/shell.zip"; then cp "$W/shell.zip" "$keep/shell.zip"
  elif [ -f "$keep/shell.zip" ]; then echo "No internet: using the shell from last time."; cp "$keep/shell.zip" "$W/shell.zip"
  else echo "The shell could not be loaded. Check your internet connection."; return 1; fi
  mkdir "$W/old" "$W/shell"; ditto -xk "$W/shell.zip" "$W/shell" || return 1
  local ok=1 app="" n=0 o
  while read -r k; do
    case "$k" in component) d="$HOME/Library/Audio/Plug-Ins/Components";; vst3) d="$HOME/Library/Audio/Plug-Ins/VST3/Csound";; app) d="/Applications"; [ -w "$d" ] || d="$HOME/Applications";; *) continue;; esac
    P=$(find "$W/shell" -maxdepth 1 -name "*.$k" | head -1); [ -n "$P" ] || { echo "The shell has no $k."; ok=0; continue; }
    t="$W/$name.$k"; mv "$P" "$t"; [ -d "$t/Contents/_CodeSignature" ] && mv "$t/Contents/_CodeSignature" "$W/old/sign-$k"
    mkdir -p "$t/Contents/Resources/Instrument"; cp "$S/Instrument/"* "$t/Contents/Resources/Instrument/"
    put(){ plutil -replace "$1" -string "$2" "$t/Contents/Info.plist" || ok=0; }
    put CFBundleIdentifier "$id.$k"; put CFBundleName "$name"
    [ -f "$S/icon.icns" ] && cp "$S/icon.icns" "$t/Contents/Resources/Instrument.icns" && put CFBundleIconFile Instrument
    if [ "$k" = component ]; then put AudioComponents.0.name "Csound: $name"; put AudioComponents.0.description "$about"; put AudioComponents.0.subtype "$sub"; [ "$(val kind | head -1)" = fx ] && put AudioComponents.0.type aufx; fi
    xattr -cr "$t"
    if codesign --force --deep --sign - "$t" 2>"$W/sign.txt"; then
      mkdir -p "$d"; [ "$k" = vst3 ] && [ -d "$HOME/Library/Audio/Plug-Ins/VST3/$name.vst3/Contents/Resources/Instrument" ] && mv "$HOME/Library/Audio/Plug-Ins/VST3/$name.vst3" "$W/old/vst3-2" # an older one outside the folder Csound
      [ -e "$d/$name.$k" ] && mv "$d/$name.$k" "$W/old/$k"
      # the same instrument under its earlier name: two of them would be in each other's way
      for o in "$d"/*."$k" "$HOME/Library/Audio/Plug-Ins/VST3"/*.vst3; do case "$o" in *."$k") ;; *) continue;; esac
        [ -f "$o/Contents/Info.plist" ] && [ "$(plutil -extract CFBundleIdentifier raw -o - "$o/Contents/Info.plist" 2>/dev/null)" = "$id.$k" ] && { n=$((n+1)); mv "$o" "$W/old/earlier-$n" && echo "Its earlier version, $(basename "$o"), is replaced."; }
      done
      [ "$k" = app ] && [ "$d" = /Applications ] && [ -e "$HOME/Applications/$name.app" ] && mv "$HOME/Applications/$name.app" "$W/old/app2" # an earlier installer put it there
      if mv "$t" "$d/"; then echo "Signed and installed: $d/$name.$k"; touch "$d/$name.$k"; [ "$k" = app ] && { app="$d/$name.app"; /System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$app" 2>/dev/null; }; else ok=0; fi
    else cat "$W/sign.txt"; ok=0; fi
  done < <(val make)
  killall -9 AudioComponentRegistrar 2>/dev/null
  echo
  if [ $ok = 1 ]; then
    if [ -n "$app" ]; then echo "Done. $name is in your Applications folder. A Finder window shows it, and the app is opening."; [ -n "$DRB_NO_OPEN" ] || { open -R "$app"; sleep 1; open "$app"; }
    else echo "Done. Start your music program again. The plugin is called: $name"
      echo "Ableton Live: Plug-Ins, then Audio Units or VST3, then Csound. Logic: Csound in the list of the makers."
      echo "If it is not there: in Live, open Settings, Plug-Ins, and press Rescan."; fi
  else echo "Something went wrong. The lines above say what."; return 1; fi
}
main "$@"
