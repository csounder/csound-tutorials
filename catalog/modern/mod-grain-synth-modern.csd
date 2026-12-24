<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-grain-synth-modern.csd: Grains with an Envelope
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, .8, .3)  // SINE ish
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 1024, -1)  // SAW
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)  // SQUARE
Tab4@global:i = ftgen(4, 0, 16384, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111)  // Sawtooth ish
Tab5@global:i = ftgen(5, 0, 16384, 10, 1, 0, 0.3, 0, 0.2, 0, 0.14, 0, .111)  // Square ish
Tab6@global:i = ftgen(6, 0, 16384, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1)  // Pulse ish
Tab10@global:i = ftgen(10, 0, 1024, -20, 1)
Tab11@global:i = ftgen(11, 0, 1024, -20, 2)

gOutL@global:a init 0
gOutR@global:a init 0

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127

  iA:i = 1.505         // controller 71, 0.01 to 3
  iD:i = 3.005         // controller 72, 0.01 to 6
  iS:i = 0.55          // controller 73, 0.1 to 1
  iR:i = 2.55          // controller 74, 0.1 to 5
  Freq:k init 101.6    // controller 7, 0 to 127
  dtCC:k init 0.8      // controller 7, 0 to 1

  pitchoff:k init 160  // controller 7, 0 to 200

  maxdur:k init 0.6    // controller 75, 0.2 to 1

  kcf:k init 63.5      // controller 76, 0 to 127

  ifn:i = 1            // WAVE: 1=Sineish 2=SAW 3=SQUARE
  rndphs1:i = random:i(0, 1)
  rndphs2:i = random:i(0, 1)
  rndphs3:i = random:i(0, 1)

  JitAmt:k = 1.5
  cpsMin:k = 0.3
  cpsMax:k = 1
  Jit1:k = jitter(JitAmt, cpsMin, cpsMax)
  Jit2:k = jitter(JitAmt, cpsMin, cpsMax)
  Jit3:k = jitter(JitAmt, cpsMin, cpsMax)

  // kdetune = 0.01
  detune:k = dtCC

  rvbgain:i = 0.1

  // oscillators

  iSL:i = 0.5
  Env:a = linsegr:a(0, iA, amp, iD, amp * iS, iR, 0.01)
  // aEnv = 0.5

  dens:k = rspline:k(1, 20, 0.01, 0.5)
  gdur:k = rspline:k(0.01, maxdur, 0.01, 2)
  // kpitchoff

  EnvAmp:i = 0.05
  aC:a = grain(Env * EnvAmp, cps + Jit1, dens, 0.2, pitchoff, gdur, 1, 11, 2, 1) // , irndphs1
  aL:a = oscili:a(Env / 8, cps * (1 - detune) - Jit2, ifn, rndphs2)
  aR:a = oscili:a(Env / 8, cps * (1 + detune) + Jit3, ifn, rndphs3)

  // tabmorphak

  // filter

  icf:i = 15000 * amp
  att:i = iA
  dec:i = iD
  slev:i = icf * iS
  rel:i = iR
  res:k = 0.1
  cfenv:k = linsegr:k(0.01, att, icf, dec, slev, rel, 0.001)

  kgainslider:k = gainslider(kcf)
  kcf = scale2:k(kgainslider, 150, 20000, 0, 1, 0.01)

  FiltC:a = moogladder(aC, kcf, res)
  FiltL:a = moogladder(aL, kcf, res)
  FiltR:a = moogladder(aR, kcf, res)

  // aL1, aL2 pan2 aL, 0
  // aR1, aR2 pan2 aR, 1

  aL1:a, aL2:a pan2 FiltL, 0
  aR1:a, aR2:a pan2 FiltR, 1

  // outs aC, aC
  outs FiltC, FiltC
  // outs aL1, aL2
  // outs aR1, aR2

  gOutL = gOutL + (FiltC * rvbgain) + (aL1 * rvbgain) + (aR1 * rvbgain)
  gOutR = gOutR + (FiltC * rvbgain) + (aL2 * rvbgain) + (aR2 * rvbgain)

  // chnmix

endin

instr 2

  // reverb

  rvbtime:i = 0.95

  aL:a, aR:a reverbsc gOutL, gOutR, rvbtime, 5000

  // aCL compress2 aL,

  outs aL, aR

  gOutL = 0
  gOutR = 0

endin
</CsInstruments>
<CsScore>
i 2 0 36  // start reverb
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
