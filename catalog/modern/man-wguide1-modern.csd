<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-wguide1-modern.csd: One Waveguide
// Kevin Conder. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Kevin Conder
// additions by Menno Knevel 2021

instr 1                         // Generate some noise.

  sig:a = noise(0.5, 0.5)
  outs sig, sig

endin

instr 2

  sig:a = noise(0.5, 0.5)       // Generate some noise.
  freq:k = line:k(p4, p3, 100)  // Run it through a wave-guide model.
  cutoff:k init 3000
  feedback:k init 0.8
  wg1:a = wguide1(sig, freq, cutoff, feedback)
  outs wg1, wg1

endin
</CsInstruments>
<CsScore>
i 1 0 2
// freq
i 2 2 5 2000  // falling frequency
i 2 8 3 100  // static
e
</CsScore>
</CsoundSynthesizer>
