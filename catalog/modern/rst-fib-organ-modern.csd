<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-organ-modern.csd: Fibonacci Organ
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Fibonacci Organ
// made for this library by Dr.B & Dr.C, December 2026
// An organ whose pipes sound at 1, 2, 3, 5, 8 and 13 times the pitch. A slow spotlight goes over them.

opcode Pipes(cps:k, spot:k, wide:k, ia:i, ib:i):(a, a)
  pos:i = log(ia) / log(13) // its place between the lowest and the highest pipe
  kd:k = (pos - spot) / wide
  lev:k = exp(-kd * kd)
  drift:k = rspline:k(-0.0015, 0.0015, 0.1, 0.4)
  kfr:k = cps * ia * (1 + drift)
  lev = (kfr < 15000 ? lev : 0)
  sig:a = poscil:a(port(lev, 0.05) / sqrt(ia), kfr)
  aL:a, aR:a pan2 sig, 0.5 + 0.4 * sin(ia * 3.3)
  if ia < 13 then
  aL2:a, aR2:a Pipes cps, spot, wide, ib, ia + ib
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4         // Pitch
  amp:i = p5         // Loudness
  spot:k init 0.3    // Where the light is, 0 to 1
  wide:k init 0.45   // How wide it is, .1 to 2
  move:k init 0.35   // It moves by itself, 0 to 1
  speed:k init 0.13  // How fast, .02 to 3
  klfo:k = poscil:k(move * 0.5, speed)
  aL:a, aR:a Pipes cps, spot + klfo, wide, 1, 2
  env:a = linsegr:a(0, 0.05, 1, 0.25, 0)
  outs (aL * env * amp * 0.5) * 0.81, (aR * env * amp * 0.5) * 0.81
endin
</CsInstruments>
<CsScore>
i 1 0 6 110    .7
i 1 0 6 164.81 .6
i 1 0 6 246.94 .5
i 1 6 7 87.31  .7
i 1 6 7 174.61 .6
i 1 6 7 261.63 .5
e
</CsScore>
</CsoundSynthesizer>
