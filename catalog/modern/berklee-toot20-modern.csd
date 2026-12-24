<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-toot20-modern.csd: Toot 20: Pan and Waveform
// Haddad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // SINE WAVE
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 1, .25, .3, .125, 1)  // SAW

instr 20
  func:i = p8                              // p8=waveform
  ibalance:i = p9                          // panning= 1=left .5=mid 0=right
  amp:i = ampdbfs(p4)                      // p4=amp in db
  note:i = cpspch(p5)                      // p5=freq.
  iscale:i = amp * 0.345
  k1:k = linen:k(iscale, p6, p3, p7)       // p6=attack time
  a3:a = oscili:a(k1, note * 0.996, func)  // p7=release time
  a2:a = oscili:a(k1, note * 1.004, func)
  a1:a = oscili:a(k1, note, func)
  a1 = a1 + a2 + a3
  outall a1
endin
</CsInstruments>
<CsScore>
f 3 1 1024 10 1 0 1 0 0 1 0 1  // SQUARE

t 0 60 5 85 8 100
//instr start dur. amp. freq. atck. rel. wave balance
i 20    0     3    -25  7.05  .7    .5   1    1
i 20    2.7   3    -20  7.03  .6    .7   2    .5
i 20    6     1    -15  7.10  .2    .3   3    0
i 20    6.5   3    -10  8.00  .1    .4   2    .5

i 20 0   3.5 -24 7.10 .7 .5 2 1
i 20 2.7 3.5 -15 7.08 .6 .7 1 .5
i 20 6   1.5 -20 7.05 .2 .3 3 0
i 20 6.5 3.5 -15 7.07 .1 .4 1 .5
e
</CsScore>
</CsoundSynthesizer>
