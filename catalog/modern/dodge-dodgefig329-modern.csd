<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-dodgefig329-modern.csd: Risset: Three Ways to Play Pitches
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, 7, 0, 10, 1, 44, 1, 20, -1, 44, -1, 10, 0)
Tab3@global:i = ftgen(3, 0, 128, 8, 0, .5, 0, 63.5, 1, 63.5, 0, .5, 0)

// ;; three ways of articulating pitches from risset's "mutations" ;;; figure 3.29 from dodge & jerse, p.97

instr 1  // A
  amp1:k = linen:k(p4, 0.01, p3, 0.07)
  freq1:k = p5
  sig1:a = oscil:a(amp1, freq1, 1)
  amp2:k = p6
  freq2:k = p7
  sig2:a = oscil:a(amp2, freq2, 2)
  aout:a = sig1 * sig2
  outall aout / 32768
endin

instr 2  // B
  amp1:k = linseg:k(0, p3 / 2, p4, p3 / 2, 0)
  freq1:k = p5
  sig1:a = oscil:a(amp1, freq1, 1)
  amp2:k = p6
  freq2:k = p7
  sig2:a = oscil:a(amp2, freq2, 2)
  aout:a = sig1 * sig2
  outall aout / 32768
endin

instr 3  // C
  phsoff:i = (65 / 5) * 0.01

  ka1:k = p4
  kf1:k = 1 / p3
  ph1:i = 0
  amp1:k = oscil:k(ka1, kf1, 3, ph1)
  freq1:k = p5
  sig1:a = oscil:a(amp1, freq1, 1)

  ka2:k = p4
  kf2:k = 1 / p3
  ph2:i = ph1 + phsoff
  amp2:k = oscil:k(ka2, kf2, 3, ph2)
  freq2:k = p5 * 2
  sig2:a = oscil:a(amp2, freq2, 1)

  ka3:k = p4
  kf3:k = 1 / p3
  ph3:i = ph2 + phsoff
  amp3:k = oscil:k(ka3, kf3, 3, ph3)
  freq3:k = p5 * 3
  sig3:a = oscil:a(amp3, freq3, 1)

  ka4:k = p4
  kf4:k = 1 / p3
  ph4:i = ph3 + phsoff
  amp4:k = oscil:k(ka4, kf4, 3, ph4)
  freq4:k = p5 * 4
  sig4:a = oscil:a(amp4, freq4, 1)

  ka5:k = p4
  kf5:k = 1 / p3
  ph5:i = ph4 + phsoff
  amp5:k = oscil:k(ka5, kf5, 3, ph5)
  freq5:k = p5 * 5
  sig5:a = oscil:a(amp5, freq5, 1)

  ka6:k = p4
  kf6:k = 1 / p3
  ph6:i = ph5 + phsoff
  amp6:k = oscil:k(ka6, kf6, 3, ph6)
  freq6:k = p5 * 6
  sig6:a = oscil:a(amp6, freq6, 1)

  ka7:k = p4
  kf7:k = 1 / p3
  ph7:i = ph6 + phsoff
  amp7:k = oscil:k(ka7, kf7, 3, ph7)
  freq7:k = p5 * 7
  sig7:a = oscil:a(amp7, freq7, 1)

  ka8:k = p4
  kf8:k = 1 / p3
  ph8:i = ph7 + phsoff
  amp8:k = oscil:k(ka8, kf8, 3, ph8)
  freq8:k = p5 * 8
  sig8:a = oscil:a(amp8, freq8, 1)

  ka9:k = p4
  kf9:k = 1 / p3
  ph9:i = ph8 + phsoff
  amp9:k = oscil:k(ka9, kf9, 3, ph9)
  freq9:k = p5 * 9
  sig9:a = oscil:a(amp9, freq9, 1)

  a10:k = p4
  f10:k = 1 / p3
  ph10:i = ph9 + phsoff
  amp10:k = oscil:k(a10, f10, 3, ph10)
  freq10:k = p5 * 10
  sig10:a = oscil:a(amp10, freq10, 1)

  dd1:a = sig1 + sig2 + sig3 + sig4 + sig5
  dd2:a = sig6 + sig7 + sig8 + sig9 + sig10
  add:a = dd1 + dd2
  env:k = linseg:k(0, p3 / 2, 2, p3 / 2, 0)
  aout:a = add * env
  outall aout / 32768
endin
</CsInstruments>
<CsScore>
// SCORE FOR 3.29

// p1 p2 p3 p4 p5 p6 p7
//inst start length amp1 freq1 amp2 kfreq2
i 1    0.5   0.1    125  587.3 120  590
i .    0.6   0.3    .    277.2 .    280
i .    0.9   0.2    .    466.2 .    470
i .    1.1   0.3    .    932.3 .    930
i .    1.4   0.2    .    659.3 .    660

i 2 0.9 3.4 50 587.3 55 590
i . 1.0 3.3 .  277.2 .  280
i . 1.3 3.1 .  466.2 .  470
i . 1.5 2.9 .  932.3 .  930
i . 1.8 2.6 .  659.3 .  660

i 3 1.0 4.0  370 587.3
i . .   4.5  .   277.2
i . .   6.5  .   466.2
i . .   7.5  .   932.3
i . .   10.0 .   659.3

e
</CsScore>
</CsoundSynthesizer>
