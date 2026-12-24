<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-kseniia-modern.csd: Creepy Chords and Low Voices
// Kseniia Vasileva. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gi1@global:i = ftgen(1, 0, 513, 5, 1, 512, 0.00195)
gi2@global:i = ftgen(2, 0, 513, 10, 0, 0.2, 0, 0.4, 0, 0.6, 0, 0.8, 0, 1, 0)
gi3@global:i = ftgen(2, 0, 514, 10, 0, 0.2, 0, 0.4, 0, 0.3)

grvb@global:a init 0

instr 1                         // noise

  seed 0
  krand:k = rnd31:k(1, -0.5)
  randamp:k = random:k(0, 10)
  randfilt:k = random:k(0, 300)

  lfoamp:k = lfo:k(randfilt, randamp / 10)
  lfofreq:k = lfo:k(randamp / 10, randamp / 100)
  filt:k = lfo:k(lfoamp, lfofreq)

  // klfopan lfo .2, krandamp/50, 2
  a1:a = noise(randamp / 10, krand)
  a2:a = moogladder2(a1, 400 + filt, 0.01)
  klfo:k = oscil:k(0.1, 0.1)

  a11:a, a22:a pan2 a2, 0.5 + klfo
  outs a11 * 2.3, a22 * 2.3

endin

instr 2                         // triggers creepy chords in instr 3

  seed 0
  kct:k = lfo:k(0.25, 0.1)
  ct2:k = lfo:k(0.25, 0.1)
  clock:k = lfo:k(0.5 + kct, 0.1 + ct2, 3)
  tirg:k = trigger(clock, 0.5, 0)

  krand:k = random:k(3, 6)      // random duration

  schedkwhen tirg, 0, 0, 3, 0, krand

endin

instr 3                         // creepy chords

  seed 0
  rand1:i = random:i(20, 50)    // rand low voice
  rand2:i = random:i(101, 600)  // rand 1 voice
  rand3:i = random:i(101, 600)  // rand 2 voice
  amp:i = 0.02
  kf:k = rand2 * 8

  klfo:k = lfo:k(1, 0.5)
  line2:k = adsr:k(1, 0.5, 0.5, 1)
  a1:a = poscil:a(line2, rand2 + klfo, gi1)
  a2:a = poscil:a(line2, rand3 + klfo, gi2)
  a3:a = poscil:a(line2, rand1, gi3)
  a1F:a = moogladder2(a1, line2 * kf + (klfo * 2), 0.1)
  a2F:a = moogladder2(a2, line2 * kf * 0.9, 0.1)
  a3F:a = mvchpf(a3, 20)

  aL1:a, aR1:a pan2 a3F, 0.5
  aL2:a, aR2:a pan2 a1F, 0
  aL3:a, aR3:a pan2 a2F, 1
  aL:a = aL1 + aL2 + aL3
  aR:a = aR1 + aR2 + aR3
  outs (aL * amp) * 2.3, (aR * amp) * 2.3
  grvb = grvb + (aL + aR) * amp

endin

instr 6                         // reverb

  sig:a = reverb(grvb, 7.5)
  outs sig * 2.3, sig * 2.3
  grvb = 0
endin

instr 4                         // triggers bells in instr 5

  ran:k = randh:k(0.1, 1, 10)
  trig:k = metro(0.1 + ran)

  if (trig=1) then
  event "i", 5, 0, 5
  endif
endin

instr 5                         // bells

  seed 0
  krand:k = randh:k(200, 0.2, 10)
  krp:k = randh:k(1, 0.2, 10)
  a1:a = fmbell(0.5, 900 + krand, krp + 2, 1, 0.05, 6)
  al:a, ar:a pan2 a1, krp
  amp:i = 0.1
  ad:a delayr 1
  adm:a = deltap(krp)

  delayw al + ar + (adm * 0.01)

  outs ((al + ad + adm) * amp) * 2.3, ((ar + ad + adm) * amp) * 2.3

endin
</CsInstruments>
<CsScore>
i 1 0  36
i 2 6  36
i 6 0  36
i 4 20 36
</CsScore>
</CsoundSynthesizer>
