<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-phasor-drums-modern.csd: rst-phasor-drums
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Drums with a Chord Inside
// made for this library by Dr.B & Dr.C, December 2026
// with the phasor filters of Max Mathews and Julius O. Smith III (2003), in Csound: mvmfilter

seed 0
gDrum@global:i = ftgen(1, 0, 0, 1, "drumsMlp.wav", 0, 0, 1)
giStep@global:i[] = fillarray:i(0, 7, 12, 15, 19, 22, 24, 31)

opcode Tubes(ain:a, cps:k, dec:k, shift:k, ik:i):(a, a) // one tube, and then the next
  aout:a = mvmfilter(ain, cps * semitone(giStep[(ik + int(shift)) % 8]), dec * (1.3 - ik * 0.1))
  aout *= 1 - ik * 0.08
  aL:a, aR:a pan2 aout, 0.5 + (ik % 2 == 0 ? -1 : 1) * ik * 0.06
  if ik < 7 then
  aL2:a, aR2:a Tubes ain, cps, dec, shift, ik + 1
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4       // Pitch
  amp:i = p5       // Loudness
  dec:k init 0.16  // How long the tubes ring, .005 to 3
  beat:k init 1    // Speed of the loop, .25 to 2
  mix:k init 0.5   // The drums themselves, 0 to 1
  drive:k init 2   // Drive, .5 to 12
  aphs:a = phasor:a(beat * sr / ftlen(gDrum))
  drm:a = table3:a(aphs, gDrum, 1)
  aL:a, aR:a Tubes butterhp:a(drm, 90) * 0.03, cps, port(dec, 0.05, i(dec)), 0, 0
  aL = tanh:a(aL * drive)
  aR = tanh:a(aR * drive)
  env:a = linsegr:a(0, 0.005, 1, 0.6, 0)
  outs (aL * 0.4 + drm * mix * 0.5) * env * amp, (aR * 0.4 + drm * mix * 0.5) * env * amp
endin
</CsInstruments>
<CsScore>
i 1 0  4 110    .8
i 1 4  4 87.31  .8
i 1 8  4 130.81 .8
i 1 12 4 98     .8
e
</CsScore>
</CsoundSynthesizer>
