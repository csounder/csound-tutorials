<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-with-reinit-modern.csd: Sliders with a Reinit
// Unknown author. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// This table maps menu values to vco2 oscillator modes
gwavemodes@global:i = ftgen(0, 0, 8, -2, 0, 10, 12)

instr 1                             // read widgets
  // When values from sliders are to be used on the init pass,
  // they must be read outside the instrument, because
  // they are not read during the init pass
  gwave@global:k init 1             // Select waveform from this menu, 0 to 2: saw | square | triangle
  gfreq@global:k = 520              // Frequency, 200 to 800
  gfreq = portk(gfreq, 0.05)        // smooth frequency values
endin

instr 10
  trig:k = changed(gwave)
  if trig=1 then
  // forces a new init pass from label newwaveform
  // this makes waveform change even if a note is already on
  reinit newwaveform
  endif

  // The envelope is outside the reinit loop, otherwise it is reinitialized
  env:k = adsr:k(p3 / 5, p3 / 5, 0.6, p3 / 2)

newwaveform:
  imode:i = tab_i(i(gwave), gwavemodes) // This line is only run every init pass
  aout:a = vco2(0.2, gfreq, imode)  // This line must be within the reinit section
  rireturn                          // End of reinit section

  outs (aout * env) * 3.6, (aout * env) * 3.6
endin
</CsInstruments>
<CsScore>
i 1 0 36

i 10 0 5
</CsScore>
</CsoundSynthesizer>
