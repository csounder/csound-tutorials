<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-fltsynth-modern.csd: Filtered Sawtooth Sweep
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 0, 1024, 1)  // SAWTOOTH

// funda-freq amp HZ-detune bandwidth
instr 1
  freq:i = p4
  amp:i = 0.305
  idetune:i = freq * p6  // specify detune as percentage of freq
  ibw:i = freq * p7      // specify bandwidth as percentage of freq

  mpenv:a = linen:a(amp, 0.01, p3, 0.02)
  k2:k = line:k(p4 * 8, p3, freq)
  k4:k = port(freq, p3 / 4)
  a1:a = oscili:a(1.0, k4, 1)
  adetune:a = oscili:a(1.0, k4 + idetune, 1)
  a2:a = reson((a1 + adetune) / 2, k2, ibw, 0)

  // added statement for sharper resonant peak
  a2 = reson(a2, k2, ibw, 0)

  just:a = balance(a2, a1 * 0.7)

  // NOTE: APPLY ENVELOPE AFTER balance TO AVOID CLICK
  outall just * mpenv

endin
</CsInstruments>
<CsScore>
// notelist1:

i 1 0  .15 27.5 .7 .02 .05
i 1 .3 .45 100  .7 .02 .05
i 1 .6 .45 200  .7 .02 .05
i 1 .9 .45 100  .7 .02 .05
</CsScore>
</CsoundSynthesizer>
