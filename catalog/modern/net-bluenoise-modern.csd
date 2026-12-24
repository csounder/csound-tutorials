<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-bluenoise-modern.csd: Bands of Blue Noise
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)  // SINE LO-RES
Tab11@global:i = ftgen(11, 0, 2048, 10, 1)  // SINE WAVE hi-res

// reverb initialization

grvbsig@global:a init 0

// instrument 2 --- a noise band glissando

instr 2

  panfrq:i = p6
  freq:k = p5
  randfrq:i = p7
  randamp:i = p8
  ramp:k = linseg:k(0, p3 * 0.8, p4, p3 * 0.2, 0)  // this controls the amp of randi
  env1:k = linen:k(p4, 0, p3, 10)                  // this controls the frq of randi
  rndmod:k = randh:k(randamp, randfrq)
  an:a = randi:a(ramp, env1)
  ao:a = oscil:a(an, freq, 11)                     // anoise is fed to the a input of aosc
  kpan:k = oscil:k(1, 0.09 * panfrq, 1)
  osc2:a = reson(ao, kpan + 100 + rndmod, 100, 2)  // kpan+100 is offset for filter sweep input
  outs (osc2 * kpan) / 41478, (osc2 * (1 - kpan)) / 41478
  grvbsig = grvbsig + (osc2 * 0.2)
endin

// global reverb

instr 99

  a1:a = reverb2(grvbsig, p4, p5)
  outs a1 / 41478, a1 / 41478

  grvbsig = 0

endin
</CsInstruments>
<CsScore>
// THIS IS FOR REVERB SETTINGS
// p1   p2  p3  p4   p5
//instr strt dur rvbtime hfdif
i 99    0    33  6       .2

// p1  p2  p3 p4  p5   p6   p7   p8
//instr strt  dur envamp kfreq ipanfrq randfrq randamp
i 2     0.000 10  4000   1000  10      15      20000

i 2 8.000 10 8000 1000 0 0 0
</CsScore>
</CsoundSynthesizer>
