<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-centroid-modern.csd: Center of the Spectrum
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 16384, 10, 1)

instr 1

  trig:k init 1                    // calculate centroid
  a1:a = oscil3:a(0.5, p4, gSine)  // of the sine wave
  k1:k = centroid:k(a1, trig, 16384)
  sig:a = oscil3:a(0.5, k1, gSine)
  outs a1, sig                     // left = original, right = centroid signal

endin
</CsInstruments>
<CsScore>
i 1 0 2 20
i 1 + 2 200
i 1 + 2 2000
e
</CsScore>
</CsoundSynthesizer>
