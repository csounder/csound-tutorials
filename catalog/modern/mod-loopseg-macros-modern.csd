<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-loopseg-macros-modern.csd: Grains That Speed Up by the Beat
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1)  // GEN10

instr 1  // Loop Morphing Macros

  dclick:k = linen:k(1, 0.01, p3, 0.1)
  freq:k = expon:k(1, p3, 440)
  klp:k = loopseg(freq, 0, 0, 0, 0.01, p4, 1, 0)
  a1:a = oscil:a(klp, p5, 1)
  outall (a1 * dclick) / 5851

endin
</CsInstruments>
<CsScore>
// ENTER BPM HERE!

// ENTER BEATS PER MEASURE HERE!

i 1 0 4 5000 440 3 3  // 1 bar of eighth note triplets
i 1 4 4 5000 440 6 798  // 1 bar of eighth note triplets morphing to sixteenth trips
</CsScore>
</CsoundSynthesizer>
