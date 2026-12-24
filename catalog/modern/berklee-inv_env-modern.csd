<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-inv_env-modern.csd: Envelope Turned Around
// Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE WAVE

// inv_env.orc

instr 3                           // p3=duration of note
  k1:k = linen:k(p4, p6, p3, p7)  // p4=amp
  a1:a = oscil:a(k1, p5, 1)       // p5=freq

  invatac:i = 1 / p6              // gives inverse of attack time
  inverelea:i = 1 / p7            // gives inverse of release time

  k2:k = linen:k(p4, invatac, p3, inverelea) // gives - envelope
  a2:a = oscil:a(k1, p5, 1)       // opposite sine

  mix:a = a1 + a2
  outall mix
endin
</CsInstruments>
<CsScore>
// toot3.sco

//  ins     strt dur  amp(p4)   freq(p5)  attack(p6)     release(p7)
i 3 0   1 .214 440 05  .7  .5
i 3 1.5 1 .214 440 .9  .1  .8
i 3 3   1 .107 880 .02 .99 .2
i 3 4.5 1 .107 880 .7  .01 .3
i 3 6   2 .427 220 .5  .5  .4
e
</CsScore>
</CsoundSynthesizer>
