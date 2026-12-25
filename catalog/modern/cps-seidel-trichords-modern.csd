<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-seidel-trichords-modern.csd: Trichords
// Dave Seidel. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sine
gSin@global:i = ftgen(1, 0, 2^19, 10, 1)

// array of transposition values
gktrans@global:k[] init 3
instr 1999      // the end
  event_i "e", 0, 180
endin

instr Player
  dur:i = p3    // duration
  amp:i = ampdb(p4) // amplitude
  ifn:i = p5    // function table number
  freq:k = p6   // frequency
  ipan:i = p7   // pan (0 to 1)
  rise:i = p8   // env rise
  fall:i = p9   // env fall
  range:i = p10 // range (+/-)
  rate:i = p11  // rate
  idx:i = p12   // transposition index

  seed (0)
  env:k = linen(amp, rise, dur, fall)
  krnd:k = trandom(metro:k(rnd(rate)), 0 - range, range)
  aout:a = poscil3(env, (freq * gktrans[idx]) + krnd, ifn)
  Left:a, Right:a pan2 aout, ipan
  outs Left, Right
endin

instr Transposer
  idx:i = p4    // transposition index
  rate:k = p5   // rate
  ilo:i = p6    // lower limit of transposition range
  ihi:i = p7    // upper limit of transposition range

  seed (0)
  freq:k = trandom(metro(rate), ilo, ihi)
  gktrans[idx] = freq
endin
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
// middle pitch
//                                           pan  rise fall rng  rate
i "Player" 0 86400 -17 1 240 0.5 4 4 0.5 0.15 0
i "Player" 0 .     .   . .   .   . . .   .    .
i "Player" 0 .     .   . .   .   . . .   .    .

// high pitch
i "Player" 0 . -22 1 462.857143 0.3 . . 1.5 0.2 1
i "Player" 0 . .   . .          .   . . .   .   .
i "Player" 0 . .   . .          .   . . .   .   .

// low pitch
i "Player" 0 . -15 1 124.444444 0.7 . . 0.2 0.1 2
i "Player" 0 . .   . .          .   . . .   .   .
i "Player" 0 . .   . .          .   . . .   .   .

// middle
i "Transposer" 0 86400 0 0.05 0.935484 1.068966

// high
i "Transposer" 0 . 1 0.07 . .

// low
i "Transposer" 0 . 2 0.03 . .
</CsScore>
</CsoundSynthesizer>
