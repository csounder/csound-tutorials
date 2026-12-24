<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-tt5-modern.csd: The Fifth Toot, Delayed Vibrato
// Larry Shurtzor (Big Thunder). From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)  // SINE WAVE

// toot5.orc

instr 5
  rel:i = 0.01                              // set vibrato release time
  del1:i = p3 - (p10 * p3)                  // calculate initial delay (% of dur)
  sus:i = p3 - (del1 - rel)                 // calculate remaining duration

  amp:i = ampdbfs(p4)
  iscale:i = amp * 0.333                    // p4=amp
  note:i = cpspch(p5)                       // p5=freq

  k3:k = linseg:k(0, del1, p9, sus, p9, rel, 0) // p6=attack time
  k2:k = oscil:k(k3, p8, 1)                 // p7=release time
  k1:k = linen:k(iscale, p6, p3, p7)        // p8=vib rate
  a3:a = oscil:a(k1, note * 0.990 + k2, 1)  // p9=vib depth
  a2:a = oscil:a(k1, note * 1.010 + k2, 1)  // p10=vib delay (0-1)
  a1:a = oscil:a(k1, note + k2, 1)

  outall a1 + a2 + a3
endin
</CsInstruments>
<CsScore>
// toot5.sco

//ins strt dur  amp frq  atk rel vibrt vbdpt vbdel
i 5   0    17   0   4.00 .1  9   2     3     .2
i 5   4    11.5 -30 8.00 .2  .2  4     5     .5
i 5   5    9    -50 8.75 .2  5   4     5     .5
i 5   7    7.0  -20 7.00 3   ,1  6     8     1
e
</CsScore>
</CsoundSynthesizer>
