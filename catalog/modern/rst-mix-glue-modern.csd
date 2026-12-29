<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-glue-modern.csd: Glue for the Whole Mix
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Glue for the Whole Mix
// made for this library by Dr.B & Dr.C, December 2026
// A compressor for the sum of everything. It takes only two or three decibels, slowly, and it does not listen to the bass.
// So all the instruments breathe together, and the kick does not make the singer softer.

opcode Level(a1:a, a2:a, att:k, rel:k):k // how loud is it, in decibels? attack and release in milliseconds
  kpeak:k = max_k(max(abs(a1), abs(a2)), 1, 1)
  env:k init 0
  time:k = (kpeak > env ? att : rel)
  env = kpeak + (env - kpeak) * exp(-ksmps * 1000 / (sr * max(time, 0.1)))
  xout dbamp(env + 0.000001)
endop

instr 1
  kline:k init -20               // The line, -45 to 0
  ratio:k init 3                 // Ratio, 1.1 to 10
  knee:k init 8                  // How soft the bend is, 0 to 24
  att:k init 20                  // Times: Attack, .5 to 100
  rel:k init 180                 // Times: Release, 30 to 1200
  bass:k init 130                // It does not hear what is below, 20 to 400
  warm:k init 0.3                // Warmth, 0 to 1
  par:k init 1                   // Dry or pressed, 0 to 1
  kup:k init 5                   // Output, 0 to 18
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  aeL:a = butterhp(aL, bass)     // the ear, and not the sound, loses its bass
  aeR:a = butterhp(aR, bass)
  lev:k = Level(aeL, aeR, att, rel)
  over:k = lev - kline
  if 2 * abs(over) <= knee then  // inside the bend
  red:k = (1 / ratio - 1) * (over + knee / 2)^2 / (2 * max(knee, 0.01))
  elseif over > 0 then
  red = (1 / ratio - 1) * over
  else
  red = 0
  endif
  again:a = interp(ampdb(red + kup) * par + (1 - par))
  aoL:a = aL * again
  aoR:a = aR * again
  kd:k = 1 + warm * 2
  aoL = aoL * (1 - warm) + tanh(aoL * kd) / kd * warm * 1.3
  aoR = aoR * (1 - warm) + tanh(aoR * kd) / kd * warm * 1.3
  outs tanh(aoL), tanh(aoR)
endin

instr 2                          // the same music without the effect, to compare
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
