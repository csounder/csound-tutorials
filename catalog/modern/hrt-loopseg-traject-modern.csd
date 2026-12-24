<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-loopseg-traject-modern.csd: From One Note Value to Another
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1)

instr 1                         // use macros for rates
  dclick:k = linen:k(1, 0.01, p3, 0.1)
  freq:k = expon:k(p6, p3, p7)
  klp:k = loopseg(freq, 0, 0, 0, 0.01, p4, 1, 0)
  a1:a = oscil:a(klp, p5, 1)
  outall (a1 * dclick) / 5851
endin

instr 2                         // use frequencies for rates
  dclick:k = linen:k(1, 0.01, p3, 0.1)
  freq:k = expon:k(p6, p3, p7)  // p6 = start rate - p7 = end rate
  klp:k = loopseg(freq, 0, 0, 0, 0.01, p4, 1, 0)
  a1:a = oscil:a(klp, p5, 1)
  outall (a1 * dclick) / 5851
endin
</CsInstruments>
<CsScore>
// ENTER BPM HERE!

// ENTER BEATS PER MEASURE HERE!

i 1 0 4 5000 440 3  6  // 1 bar of eighthNote trips morphing to sixteenth trips
i 2 4 4 5000 440 56 4
i 2 8 4 5000 440 1  100
e
</CsScore>
</CsoundSynthesizer>
