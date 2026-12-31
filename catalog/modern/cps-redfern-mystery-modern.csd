<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-redfern-mystery-modern.csd: Mystery
// Brian Redfern. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

seed 0
gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gSend@global:a init 0

instr 1
  sig:a = vco(0.1, p4 + rnd(280), 1)
  cutoff:k = line:k(10, p3, 500)
  resonance:k = rnd(10)
  amp:k = 10
  cps:k = 5
  type:i = 4

  k1:k = lfo:k(amp, cps + rnd(640), type)
  a1:a = lowres(sig, cutoff + k1, resonance)
  aL:a, aR:a freeverb a1, a1, rnd(0.9), 0.35, sr, 0
  outs ((a1 + aL) * 0.85)*0.61, ((a1 + aR) * 0.85)*0.61
endin

// Instrument #2
instr 2
  amp:k = 0.2
  freq:k = rnd(480) + 10
  kc1:k = rnd(5)
  kc2:k = 5
  vdepth:k = rnd(0.009)
  vrate:k = rnd(6)
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 1
  vfn:i = 1

  a1:a = fmbell(amp, freq, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  aL:a, aR:a freeverb a1, a1, rnd(0.9), 0.35, sr, 0
  outs ((a1 + aL) * 0.85)*0.61, ((a1 + aR) * 0.85)*0.61
endin

instr 3
  a1:a = sleighbells(0.1, 0.01)
  outs (a1 * 0.85)*0.61, (a1 * 0.85)*0.61
endin

instr 4
  // Generate some noise.
  sig:a = noise(0.2, 0.5)

  // Run it through a wave-guide model.
  freq:k init rnd(2200)
  cutoff:k init 3000
  feedback:k init 0.8
  wg1:a = wguide1(sig, freq, cutoff, feedback)

  outall (wg1 * 0.85)*0.61
endin

instr 5  // wgbow instrument
  amp:k = 0.3
  freq:k = rnd(200)
  pres:k = 0.2
  rat:k = rspline:k(0.006, 0.988, 0.1, 0.4)
  vibf:k = 4.5
  vibamp:k = 0
  minfreq:i = 20
  Sig:a = wgbow(amp, freq, pres, rat, vibf, vibamp, gsine, minfreq)
  Sig = butlp(Sig, 2000)
  Sig = pareq(Sig, 80, 6, 0.707)
  outs (Sig * 0.85)*0.61, (Sig * 0.85)*0.61
  gSend = gSend + Sig / 3
endin

instr 6  // reverb
  RvbL:a, RvbR:a reverbsc gSend, gSend, 0.9, 7000
  outs (RvbL * 0.85)*0.61, (RvbR * 0.85)*0.61
  clear gSend
endin
</CsInstruments>
<CsScore>
// Table
t 0 60

i 1 0   2  140
i 1 2   1  120
i 1 3   -1 130
i 1 4   .  150
i 1 5   -1 160
i 1 5.5 .  190
i 1 6   .  180
i 1 6.5 1  130
i 1 7   .  140
i 1 7.5 .  180
i 1 8   4  140

i 2 0 4
i 2 4 -1
i 2 5 .
i 2 6 .
i 2 7 .
i 2 8 4

i 3 0 0.25
i 3 + .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .
i 3 . .

i 4 0.30 0.25
i 4 0.60 0.25
i 4 0.90 0.25
i 4 1.20 0.25
i 4 1.50 0.10
i 4 1.60 .
i 4 1.70 .
i 4 1.80 .
i 4 1.90 .
i 4 3.00 0.25
i 4 3.30 .
i 4 3.60 .
i 4 3.90 .
i 4 4.20 0.10
i 4 4.30 .
i 4 4.40 .
i 4 5.50 .
i 4 5.60 .
i 4 5.70 .
i 4 6.00 0.25
i 4 6.30 .
i 4 6.60 .
i 4 6.90 .
i 4 7.10 .
i 4 7.40 .
i 4 7.70 .
i 4 8.00 .

i 5 0 8

i 6 0 8

e
</CsScore>
</CsoundSynthesizer>
