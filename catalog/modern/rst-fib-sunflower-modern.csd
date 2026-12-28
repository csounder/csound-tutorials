<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-sunflower-modern.csd: Grains on the Golden Angle
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Sunflower: Grains on the Golden Angle
// made for this library by Dr.B & Dr.C, December 2026
// A sunflower puts each seed 137.5 degrees further than the last one, so that no two of them stand in line.
// Here the seeds are grains of sound: the angle gives the pitch and the place, and the distance gives the time.

instr 1
  cps:i = p4                                         // Pitch
  amp:i = p5                                         // Loudness
  rate:k init 21                                     // Grains in a second, 1 to 89
  angle:k init 137.508                               // The angle in degrees, 90 to 180
  dur:k init 0.21                                    // Length of a grain, .01 to 1
  spread:k init 2                                    // How many octaves, .2 to 4
  kn:k init 0
  tick:k = metro(rate)
  if tick == 1 then
  turn:k = frac(kn * angle / 360)
  part:k = int(1 + turn * (pow(2, spread + 1) - 1))  // on the harmonics of the key
  place:k = 0.5 + 0.5 * sin(kn * angle / 57.29578)
  event "i", 11, 0, dur, amp / sqrt(1 + dur * rate), cps * part, place
  kn = kn + 1
  endif
endin

instr 11                                             // one seed
  env:a = linseg:a(0, p3 * 0.382, 1, p3 * 0.618, 0)  // even the envelope is cut at the golden section
  sig:a = poscil:a(p4 * env * env, p5)
  a2:a = poscil:a(p4 * env * env * 0.3, p5 * 2.618)
  aL:a, aR:a pan2 sig + a2, p6
  outs aL * 0.8, aR * 0.8
endin
</CsInstruments>
<CsScore>
i 1 0  7 110    .8
i 1 7  7 146.83 .8
i 1 14 6 82.41  .8
e
</CsScore>
</CsoundSynthesizer>
