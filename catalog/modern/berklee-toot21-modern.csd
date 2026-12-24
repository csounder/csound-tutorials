<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-toot21-modern.csd: Toot 21: Vibrato on a Plucked String
// Haddad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 1, 1, 1, .7, .54, .3)  // PULSE

instr 21
  func:i = p8                   // p8=wavetable
  parm1:i = 0.7                 // pluck streched
  amp:i = ampdb(p4)             // p4=amp in db
  note:i = cpspch(p5)
  attack:i = p6                 // p5=freq.
  iscale:i = amp * 0.333        // scale amp at init.
  istart:i = attack * 0.333     // vib. start
  sus:i = istart * 0.555        // vib.sus
  rel:i = 0.07                  // vib.rel
  sig1:a = pluck(ampdb(p4), p5, p5, 0, 2, 1)
  k3:k = linseg:k(0, istart, sus, rel, p4) // p6=attack for note
  k2:k = oscil:k(k3, p7, func)  // p7=vib rate
  k1:k = linen:k(iscale, p6, p3, p9)
  a2:a = oscili:a(k1, note * 1.004 + k2, func)
  a1:a = oscili:a(k1, note + k2, func)
  a1 = a1 + a2
  outall (a1 + (sig1 * 0.5)) / 11299
endin
</CsInstruments>
<CsScore>
t 0 60 5 100
//inst start dur. amp. freq. attack vib.rt wavetable rel
i 21   0     4    75   8.00  .9     7      1         .7
i 21   3.3   1.7  80   7.10  .7     7      1         .7
i 21   5     4    75   8.00  .9     7      1         .7
i 21   8.3   1.9  80   7.10  .7     7      1         .7
e
</CsScore>
</CsoundSynthesizer>
