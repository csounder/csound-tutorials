<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-tt6a-modern.csd: The Sixth Toot, Choose a Wave
// Larry Shurtzor (Big Thunder). From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)  // SAWTOOTH
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)  // SQUARE
Tab4@global:i = ftgen(4, 0, 2048, 10, 1, 1, 1, 1, .7, .5, .3, .1)  // PULSE

// toot6.orc

instr 6

  func:i = p11                                 // select the basic waveform
  rel:i = 0.01                                 // set vibrato release time
  del1:i = p3 - (p10 * p3)                     // calculate initial delay (% of dur)
  sus:i = p3 - (del1 - rel)                    // calculate remaining duration

  amp:i = ampdbfs(p4)
  iscale:i = amp * 0.333                       // p4=amp
  note:i = cpspch(p5)                          // p5=freq

  k3:k = linseg:k(0, del1, p9, sus, p9, rel, 0) // p6=attack time
  k2:k = oscil:k(k3, p8, 1)                    // p7=release time
  k1:k = linen:k(iscale, p6, p3, p7)           // p8=vib rate
  a3:a = oscil:a(k1, note * 0.999 + k2, func)  // p9=vib depth
  a2:a = oscil:a(k1, note * 1.001 + k2, func)  // p10=vib delay (0-1)
  a1:a = oscil:a(k1, note + k2, func)
  outall a1 + a2 + a3
endin
</CsInstruments>
<CsScore>
// toot6.sco

//ins str dur amp ptch atk rel vrt vdp vdel w
i 6   0   7   -10 5.00 .2  5   5   9   .2   1
i 6   4.5 10  -10 5.00 5   .7  5   9   .2   3
i 6   9   6   -10 5.11 5   .7  5   9   .2   2
i 6   12  5   -10 5.17 3   .7  5   9   .2   4
i 6   15  4.5 -10 5.25 2   .7  5   9   .2   1
i 6   19  4.3 -10 5.00 5   .7  5   9   .2   1
i 6   21  5   -10 5.00 5   .7  5   9   .2   2
i 6   25  5   -10 5.00 3   .7  5   9   .2   3
i 6   28  5   -10 6.00 4   .7  5   9   .2   4
i 6   29  6   -10 6.00 .2  .7  5   9   .2   1
i 6   33  10  -10 5.00 5   .7  5   6   .2   1
i 6   37  5   -40 7.00 3   5   8   6   .4   2
i 6   38  8   -40 7.25 4   5   8   6   .4   2
i 6   39  7   -40 7.50 5   5   8   8   .4   2
i 6   45  4   -30 5.00 .2  .7  5   9   .2   1
i 6   49  4   -30 5.00 .8  .7  5   5   .2   1
e
</CsScore>
</CsoundSynthesizer>
