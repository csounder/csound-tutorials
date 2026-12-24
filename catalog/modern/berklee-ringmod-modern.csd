<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-ringmod-modern.csd: Ring Modulation
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// ring modulation
// flow chart on page 82 of "computer music"
// figure 3.15

instr 1
  mod:a = oscili:a(0.854, 440, 1)
  car:a = oscili:a(mod, 440, 1)
  outall car
endin
</CsInstruments>
<CsScore>
// RING MODULATION
// Flow chart on page 82 of "computer music"
// FIGURE 3.15

i 1 0 4
e
</CsScore>
</CsoundSynthesizer>
