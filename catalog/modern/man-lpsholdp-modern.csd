<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-lpsholdp-modern.csd: Three Steps against Three Steps
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 0, 1, 1, 1)

instr 1

  phase1:k = phasor:k(3)

  modulation:k = oscil:k(0.5, 0.01, 2)
  phase2:k = phasor:k(3 + modulation)

  amp:k = linseg:k(0, 0.2, 1, p3 - 0.4, 1, 0.2, 0)
  freq1:k = lpsholdp(phase1, cpspch(p4), 6, cpspch(p5), 10, cpspch(p6), 12)
  freq2:k = lpsholdp(phase2, cpspch(p4), 6, cpspch(p5), 10, cpspch(p6), 12)

  a1:a = poscil(amp, freq1, 1)
  a2:a = poscil(amp, freq2, 1)

  outch 1, a1
  outch 2, a2
endin
</CsInstruments>
<CsScore>
i 1 0 10 6.09 6.02 7.03

e
</CsScore>
</CsoundSynthesizer>
