<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-super-saw-modern.csd: Super Saw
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

gOutL@global:a init 0
gOutR@global:a init 0

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127

  iA:i = 1.505        // controller 70, 0.01 to 3
  iD:i = 5.05         // controller 71, 0.1 to 10
  iS:i = 0.55         // controller 72, 0.1 to 1
  iR:i = 1.55         // controller 73, 0.1 to 3

  FreqCC:k init 63.5  // controller 11, 0 to 127

  ifn:i = 2           // WAVE: 1=Sineish 2=SAW 3=SQUARE
  rndphs1:i = random:i(0, 1)
  rndphs2:i = random:i(0, 1)
  rndphs3:i = random:i(0, 1)

  JitAmt:k = 1.5
  cpsMin:k = 0.3
  cpsMax:k = 1
  Jit1:k = jitter(JitAmt, cpsMin, cpsMax)
  Jit2:k = jitter(JitAmt, cpsMin, cpsMax)
  Jit3:k = jitter(JitAmt, cpsMin, cpsMax)

  detune:k = 0.01

  rvbgain:i = 0.1

  // oscillators

  iSL:i = 0.5
  Env:a = linsegr:a(0, 0.1, amp, 4, amp * iSL, 0.1, 0)
  // aEnv = 0.5
  aC:a = poscil:a(Env / 8, cps + Jit1, ifn, rndphs1)
  aL:a = poscil:a(Env / 8, cps * (1 - detune) - Jit2, ifn, rndphs2)
  aR:a = poscil:a(Env / 8, cps * (1 + detune) + Jit3, ifn, rndphs3)

  // tabmorphak

  // filter

  icf:i = 15000 * amp
  att:i = 0.1
  dec:i = 4
  slev:i = icf * 0.3
  rel:i = 0.1
  res:k = 0.1
  kcf:k = linsegr:k(0.01, att, icf, dec, slev, rel, 0.001)

  // aFiltC   moogladder aC, kcf, kres
  // aFiltL  moogladder aL, kcf, kres
  // aFiltR  moogladder aR, kcf, kres

  kgainslider:k = gainslider(FreqCC)
  scaled:k = scale2:k(kgainslider, 20, 20000, 0, 1, 0.08)

  FiltC:a = moogvcf2(aC, scaled, 0.1)
  FiltL:a = moogvcf2(aL, scaled, 0.1)
  FiltR:a = moogvcf2(aR, scaled, 0.1)

  // aL1, aL2 pan2 aL, 0
  // aR1, aR2 pan2 aR, 1

  aL1:a, aL2:a pan2 FiltL, 0
  aR1:a, aR2:a pan2 FiltR, 1

  // outs aC, aC
  outs FiltC * 6.6, FiltC * 6.6
  outs aL1 * 6.6, aL2 * 6.6
  outs aR1 * 6.6, aR2 * 6.6

  gOutL = gOutL + (FiltC * rvbgain) + (aL1 * rvbgain) + (aR1 * rvbgain)
  gOutR = gOutR + (FiltC * rvbgain) + (aL2 * rvbgain) + (aR2 * rvbgain)

  // chnmix

endin

instr 2

  // reverb

  rvbtime:i = 0.95

  aL:a, aR:a reverbsc gOutL, gOutR, rvbtime, 5000

  // aCL compress2 aL,

  outs aL * 6.6, aR * 6.6

  gOutL = 0
  gOutR = 0

endin
</CsInstruments>
<CsScore>
i 2 0 14  // start reverb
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
</CsScore>
</CsoundSynthesizer>
