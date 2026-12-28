<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-pad-modern.csd: Seven Breaths
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Seven Breaths
// made for this library by Dr.B & Dr.C, December 2026
// Seven voices, each on another multiple of one low tone, breathe with periods of 1, 2, 3, 5, 8, 13 and 21 units.
// All seven meet again only after 10,920 units. At one second for each, this is three hours.

opcode Breath(cps:k, unit:k, bri:k, ia:i, ib:i):(a, a)
  klfo:k = poscil:k(0.5, 1 / (ib * unit), -1, frac(ib * 0.618034))
  lev:k = klfo + 0.5
  lev = lev * lev
  vib:k = rspline:k(-0.003, 0.003, 0.2, 0.7)
  kfr:k = cps * ib / (ib > 8 ? 4 : (ib > 3 ? 2 : 1))
  a1:a = vco2(0.5, kfr * (1 + vib), 0)
  a2:a = vco2(0.5, kfr * (1.004 - vib), 0)
  sig:a = butterlp(a1 + a2, 200 + bri * lev * 3500)
  aL:a, aR:a pan2 sig * a(port(lev, 0.05)) / sqrt(ib), 0.5 + 0.45 * cos(ib * 2.4)
  if ib < 21 then
  aL2:a, aR2:a Breath cps, unit, bri, ib, ia + ib
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4       // Pitch
  amp:i = p5       // Loudness
  unit:k init 0.8  // One unit in seconds, .1 to 4
  bri:k init 0.5   // Brightness, 0 to 1
  room:k init 0.4  // Room, 0 to 1
  aL:a, aR:a Breath cps, unit, bri, 1, 1
  arL:a, arR:a reverbsc aL, aR, 0.9, 7000
  env:a = linsegr:a(0, 1.5, 1, 3, 0)
  outs (aL + arL * room) * env * amp * 0.4, (aR + arR * room) * env * amp * 0.4
endin
</CsInstruments>
<CsScore>
i 1 0 24 73.42 .8
i 1 4 20 110   .5
e
</CsScore>
</CsoundSynthesizer>
