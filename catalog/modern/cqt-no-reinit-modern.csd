<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-no-reinit-modern.csd: Sliders without a Reinit
// Unknown author. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// This table maps menu values to vco2 oscillator modes
gwavemodes@global:i = ftgen(0, 0, 8, -2, 0, 10, 12)

instr 1                       // read widgets
  // When values from sliders are to be used on the init pass,
  // they must be read outside the instrument, because
  // they are not read during the init pass
  gwave@global:k init 1       // Select waveform from this menu, 0 to 2: saw | square | triangle
  gfreq@global:k init 703.03  // Frequency, 200 to 800
endin

instr 10
  env:k = adsr:k(p3 / 5, p3 / 5, 0.6, p3 / 2)
  imode:i = tab_i(i(gwave), gwavemodes)
  aout:a = vco2(0.1, i(gfreq), imode)
  outs (aout * env) * 7.2, (aout * env) * 7.2
endin
</CsInstruments>
<CsScore>
i 1 0 36

i 10 0 5
</CsScore>
</CsoundSynthesizer>
