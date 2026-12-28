<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-phasor-chimes-modern.csd: Phasor Chimes
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Phasor Chimes: eight filters that ring, and one soft stroke
// made for this library by Dr.B & Dr.C, December 2026
// with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter

seed 0
giRat@global:i[] = fillarray:i(1, 2.76, 5.4, 8.93, 13.34, 2.01, 4.07, 0.5) // a bar of metal, and three guests
giLev@global:i[] = fillarray:i(1, 0.6, 0.35, 0.2, 0.1, 0.3, 0.15, 0.25)
giDec@global:i[] = fillarray:i(1, 0.7, 0.45, 0.28, 0.18, 0.8, 0.5, 1.3) // high ones die first

opcode Ring(ain:a, cps:k, dec:k, wide:k, irnd:i, ik:i):(a, a) // one filter, and then the next
  frq:k = cps * giRat[ik] * (1 + irnd * birnd(0.004))
  aout:a = mvmfilter(ain * giLev[ik], frq, dec * giDec[ik] / 6.91)
  aL:a, aR:a pan2 aout, 0.5 + wide * 0.45 * sin(ik * 2.4)
  if ik < 7 then
  aL2:a, aR2:a Ring ain, cps, dec, wide, irnd, ik + 1
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4                                              // Pitch
  amp:i = p5                                              // Loudness
  dec:k init 9                                            // Ringing time in seconds, .3 to 30
  hard:k init 2500                                        // Mallet, 200 to 12000
  wide:k init 0.8                                         // Width, 0 to 1
  bend:k init 0                                           // Bend in semitones, -12 to 12
  hit:a = mpulse(1, 0)
  hit += pinkish(0.25) * expseg:a(1, 0.012, 0.001, 1, 0.001)
  hit = butterlp(hit, port:k(hard * (0.3 + amp), 0.01, i(hard) * (0.3 + amp)))
  aL:a, aR:a Ring hit * amp, cps * semitone(port(bend, 0.1, i(bend))), dec, wide, 1, 0
  env:a = linsegr:a(1, 6, 0)
  outs (aL * env * 0.36) * 0.49, (aR * env * 0.36) * 0.49
endin
</CsInstruments>
<CsScore>
i 1 0   6 392    0.6
i 1 0.6 6 587.33 0.5
i 1 1.2 6 440    0.7
i 1 1.8 6 880    0.4
i 1 3   6 293.66 0.8
i 1 3.6 6 659.26 0.4
i 1 4.2 6 493.88 0.6
i 1 6   6 196    0.9
i 1 6.2 6 784    0.4
i 1 6.4 6 1174.7 0.3
i 1 9   6 146.83 1
e
</CsScore>
</CsoundSynthesizer>
