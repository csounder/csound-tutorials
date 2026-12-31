# The plugins of the Library for Windows and Linux

The same idea as `plugin-shell` (the Mac): a plugin with Csound 7 inside, and beside it a folder `Instrument` that makes it one instrument.
`src/plugin.cpp` is a copy of the one for the Mac with the few places that differ. The window is `gui_win.cpp` (Microsoft Edge WebView2) or
`gui_linux.cpp` with the small program `drb-panel` (WebKitGTK 4.1). `panel.cpp` holds what both have in common.

Built with CMake. Linux: `cmake -S . -B build -DCSOUND_DIR=... -DCLAP_WRAPPER_DIR=... -DCLAP_SDK_ROOT=... -DSNDFILE_DIR=... -DCMAKE_C_FLAGS="-include $PWD/src/older-linux.h" -DCMAKE_CXX_FLAGS="-include $PWD/src/older-linux.h" -DHAVE_STRLCAT=0 -DHAVE_STRLCPY=0`.
Windows, from Linux with mingw-w64: the same with `-DCMAKE_TOOLCHAIN_FILE=ci/mingw.cmake -DWEBVIEW_DIR=...` (github.com/webview/webview_go, MIT).
The versions of Csound, CLAP, clap-wrapper and libsndfile are those in `.github/workflows/plugin-shell.yml`.

`ci/windows-test.ps1` tests everything on a Windows machine of GitHub; the results go into the branch `windows-test`.

Dr.B & Dr.C, December 31, 2026
