<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-strings-modern.csd: Golden Strings
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Golden Strings
// made for this library by Dr.B & Dr.C, December 2026
// You pluck one string, and five others answer. They are tuned to the fractions of the Fibonacci numbers:
// 1, 2/1, 3/2, 5/3, 8/5 and 13/8.

seed 0

opcode Answer(ain:a, cps:k, ring:k, ia:i, ib:i):(a, a)  // one string that rings when it hears the others
  kfr:k = cps * ib / ia
  kfb:k = pow(0.001, 1 / (kfr * ring))
  back:a delayr 0.06
  astr:a = deltap3(1 / kfr)
  astr = tone(astr, 7000)
  delayw ain + astr * kfb
  aL:a, aR:a pan2 astr, 0.5 + 0.4 * sin(ib * 3.3)
  if ib < 13 then
  aL2:a, aR2:a Answer ain, cps, ring, ib, ia + ib
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4                                            // Pitch
  amp:i = p5                                            // Loudness
  ring:k init 6                                         // How long the others ring, .5 to 20
  sym:k init 0.5                                        // How loud they are, 0 to 1.5
  touch:i = 3000 + amp * 7000
  noi:a = rand:a(linseg(1, 0.006, 0, 1, 0), 2)
  noi = butterlp(noi, touch)
  apl:a = pluck(1, cps, cps, 0, 1)
  apl = butterlp(apl * linseg(1, 6, 0, 1, 0), touch)
  abr:a = buthp(apl * 0.06 + noi * 0.4, 60)
  aL:a, aR:a Answer abr, cps, ring, 1, 1
  aL = dcblock2(aL)
  aR = dcblock2(aR)
  env:a = linsegr:a(1, 1, 1, 1.2, 0)
  outs (apl * 0.7 + aL * sym) * env * amp * 0.5, (apl * 0.7 + aR * sym) * env * amp * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0   3 146.83 .8
i 1 .8  3 220    .6
i 1 1.3 3 293.66 .6
i 1 2.6 4 110    .9
i 1 4.7 4 329.63 .5
i 1 5.5 4 261.63 .6
i 1 8.1 6 73.42  .9
e
</CsScore>
</CsoundSynthesizer>
