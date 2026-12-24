<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-tt4-modern.csd: The Fourth Toot, Chorus
// Larry Shurtzor (Big Thunder). From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)  // SINE WAVE

// toot4.orc

instr 4
  amp:i = ampdbfs(p4)                  // convert decibels to linear amp
  iscale:i = amp * 0.333               // scale the amp at initialization
  note:i = cpspch(p5)                  // convert octave.pitch to CPS

  k1:k = linen:k(iscale, p6, p3, p7)   // p4=amp
  a3:a = oscil:a(k1, note * 0.940, 1)  // p5=freq
  a2:a = oscil:a(k1, note * 1.060, 1)  // p6=attack time
  a1:a = oscil:a(k1, note, 1)          // p7=release time
  a1 = a1 + a2 + a3
  outall a1
endin
</CsInstruments>
<CsScore>
// toot4.sco

//ins strt dur  amp   freq  attack release
i 4   0    16   -18.9 8.07  .1     5
i 4   0    18   -13.9 8.065 .1     5
i 4   0    20   -8.9  8.06  .1     5
i 4   8    12.5 -8.9  8.01  .05    1
i 4   10   11   -13.9 8.02  .05    .5
i 4   12   9.5  -18.9 8.03  .05    .5
i 4   14   8    -23.9 8.025 .05    1
e
</CsScore>
</CsoundSynthesizer>
