# The plugin shell

One Mac plugin with Csound 7 inside, as an Audio Unit, a VST3 and an app. It has no sound of its own: the Library puts an instrument into it (the folder `Contents/Resources/Instrument`) when somebody presses Export in the Studio.

- `src/plugin.cpp`: the plugin (CLAP). It runs the CSD of the instrument, passes the MIDI on, and makes every fader a parameter that the host can automate.
- `src/gui.mm`: the window, which shows the panel of the Studio in a web view.
- `test/host.cpp`: a small host that plays a chord, moves a controller, and saves and loads the settings.
- `test/Instrument`: Gbuzz Synth, by Iain McCurdy, for the tests.

GitHub builds it on a Mac (`.github/workflows/plugin-shell.yml`), tests it with Apple's `auval` and with pluginval, and puts the shell and the test reports into the branch `plugin-build`.

It uses Csound (LGPL 2.1), libsndfile (LGPL 2.1), CLAP and clap-wrapper (MIT) and the VST3 SDK (MIT). VST is a trademark of Steinberg Media Technologies GmbH. To use another version of Csound or libsndfile, change the versions in the workflow file and build the shell again.
