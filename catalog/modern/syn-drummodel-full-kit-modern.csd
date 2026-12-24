<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-drummodel-full-kit-modern.csd: A Full Kit in Six Lines
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1)
Tab10@global:i = ftgen(10, 0, 2048, 7, 0, 20, 1, 1000, 0)
Tab11@global:i = ftgen(11, 0, 2048, 7, 0, 10, 1, 500, 0)
Tab12@global:i = ftgen(12, 0, 2048, 7, 0, 40, 1, 1200, 0)
Tab13@global:i = ftgen(13, 0, 2048, 7, 0, 10, 1, 700, 0)
Tab14@global:i = ftgen(14, 0, 2048, 5, .01, 3, 1, 445, .01, 1400, .01)
Tab15@global:i = ftgen(15, 0, 2048, 5, .01, 10, 1, 848, .01)
Tab20@global:i = ftgen(20, 0, 1024, -5, 10, 650, 1, 724, 1)
Tab21@global:i = ftgen(21, 0, 1024, -5, 6, 350, 1, 724, 1)
Tab30@global:i = ftgen(30, 0, 16, -2, 1, 0, 0, .5, 1, 0, 1, 0, 1, 0, 0, .5, 1, 0, 1, .5)
Tab32@global:i = ftgen(32, 0, 16, 2, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1)
Tab31@global:i = ftgen(31, 0, 32, -2, 1, 0, 0, 0, 1, 0, 0, .5, 1, 0, 0, 0, 1, 0, 0, .5, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, .5)
Tab33@global:i = ftgen(33, 0, 16, 2, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 1, 0)
Tab34@global:i = ftgen(34, 0, 4, 2, 1, 0, 1, 0)  // 0 0 1 0
Tab35@global:i = ftgen(35, 0, 16, 2, 0, 1, 1, 0, 0, 1, 1, 1, 0, 1, 1, 0, 1, 1, 1, 1)
Tab36@global:i = ftgen(36, 0, 16, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Tab111@global:i = ftgen(111, 0, 2048, 5, .01, 10, 1, 1448, .01)
Tab112@global:i = ftgen(112, 0, 2048, 5, .01, 10, 1, 1500, .01)
Tab113@global:i = ftgen(113, 0, 2048, 5, .01, 10, 1, 1900, .01)
Tab114@global:i = ftgen(114, 0, 2048, 5, .01, 10, 1, 1600, .01)
Tab115@global:i = ftgen(115, 0, 2048, 5, .01, 10, 1, 1400, .01)
Tab116@global:i = ftgen(116, 0, 2048, 5, .01, 10, 1, 1200, .01)
Tab117@global:i = ftgen(117, 0, 2048, 5, .01, 10, 1, 1000, .01)
Tab118@global:i = ftgen(118, 0, 2048, 5, .01, 1, 1, 200, .01)

gaDL@global:a init 0
gaDR@global:a init 0

instr 1

  // Bass drum

  dur:i = p3
  amp:i = p4
  wave:i = p5
  pulse:i = p6
  ienv:i = p7
  rhytable:i = p8
  cps:i = cpspch(p9)
  igliss:i = p10
  send:i = p11

  // rhythms
  rhythm:k = phasor:k(pulse / ftlen(rhytable))
  rhythm = table:k(rhythm * ftlen(rhytable), rhytable)

  // envelope
  envindex:k = phasor:k(pulse)
  kenv:k = tablei:k(envindex * ftlen(ienv), ienv)

  // ADD GLISS, makes it sound more like a bass drum?

  kgliss:k = phasor:k(pulse)
  kgliss = tablei:k(kgliss * ftlen(igliss), igliss)

  // sound

  thump:a = oscili:a(1, cps * kgliss * 0.5, wave)

  // MIX signal

  thump = thump * kenv * rhythm * amp

  kpan:k = 0.5

  aL:a = thump * kpan
  aR:a = thump * (1 - kpan)

  outs aL / 37236, aR / 37236

  gaDL = aL * send + gaDL
  gaDR = aR * send + gaDR

endin

instr 2

  // hihat

  dur:i = p3
  amp:i = p4
  pulse:i = p5
  rhytable:i = p6
  ienv:i = p7
  ienv2:i = p8
  ipan:i = p9
  send:i = p10

  // rhythm
  rhythm:k = phasor:k(pulse / (ftlen(rhytable)))
  rhythm = table:k(rhythm * (ftlen(rhytable)), rhytable)

  // open (longer envelope)

  envindex:k = phasor:k(pulse)
  kenv:k = tablei:k(envindex * ftlen(ienv), ienv)

  // closed (shorter envelope)

  kenv2:k = tablei:k(envindex * ftlen(ienv2), ienv2)

  // randomly chose envelope

  whichenv:k = randh:k(5, pulse, 1)
  whichenv = abs(whichenv)
  whichenv = (whichenv < 2 ? 0 : 1)

  // mix envelopes
  kenv = kenv * whichenv + kenv2 * (1 - whichenv)

  // create sound

  sound:a = rand:a(1)
  sound = sound * kenv

  // filter sound

  sound = butterbp(sound, cpspch(5.08 + 8), cpspch(5.08 + 8) * 0.5)
  sound = moogvcf(sound, cpspch(5.08 + 8), 0.7)
  a1:a = comb(sound, 0.5, 1 / cpspch(8))
  sound = a1 * 0.05 + sound * 0.93

  // mix
  sound = sound * amp * rhythm

  // pan

  ipan = 0.7

  aL:a = sound * ipan
  aR:a = sound * (1 - ipan)

  outs aL / 37236, aR / 37236

  gaDL = aL * send + gaDL
  gaDR = aR * send + gaDR

endin

instr 3

  // snare

  dur:i = p3
  amp:i = p4
  pulse:i = p5
  ienv:i = p6
  ienv2:i = p7
  rhytable:i = p8
  ipan:i = p9
  send:i = p10

  // noise

  sound:a = rand:a(1)

  // filternoise

  as1:a = butterbp(sound, 210, 55)

  // one envelope (usually sharp for noise)

  kenv2:k = phasor:k(pulse)
  kenv2 = table:k(kenv2 * ftlen(ienv2), ienv2)

  // mix signals

  sound = as1 * 0.9 + sound * 0.8 * kenv2

  // another envelope

  kenv:k = phasor:k(pulse)
  kenv = tablei:k(kenv * ftlen(ienv), ienv)

  // get rhythms

  rhythm:k = phasor:k(pulse / ftlen(rhytable))
  rhythm = table:k(rhythm * ftlen(rhytable), rhytable)

  // mix signal

  sound = sound * kenv * rhythm * amp

  // panning

  aL:a = sound * ipan
  aR:a = sound * (1 - ipan)

  outs aL / 37236, aR / 37236

  gaDL = aL * send + gaDL
  gaDR = aR * send + gaDR

endin

instr 4

  // crash

  dur:i = p3
  amp:i = p4
  pulse:i = p5
  rhytable:i = p6
  ienv:i = p7
  ienv2:i = p8
  ipan:i = p9
  send:i = p10
  cps:i = p11

  // rhythm
  rhythm:k = phasor:k(pulse / (ftlen(rhytable)))
  rhythm = table:k(rhythm * (ftlen(rhytable)), rhytable)

  // open (longer envelope)

  envindex:k = phasor:k(pulse)
  kenv:k = tablei:k(envindex * ftlen(ienv), ienv)

  kenv2:k = tablei:k(envindex * ftlen(ienv2), ienv2)

  // create sound

  sound:a = rand:a(1)
  sound = sound

  // filter sound

  cps = cpspch(cps)
  env11:k = oscili:k(0.333, pulse, 111)
  env12:k = oscili:k(0.333, pulse, 112)
  env13:k = oscili:k(0.333, pulse, 113)
  env14:k = oscili:k(0.333, pulse, 114)
  env15:k = oscili:k(0.333, pulse, 115)
  env16:k = oscili:k(0.333, pulse, 116)
  env17:k = oscili:k(0.333, pulse, 117)
  env18:k = oscili:k(1, pulse, 118)

  a11:a = oscili:a(env11, cps, 1)
  a111:a = oscili:a(env11, cps * 0.89, 1)
  a112:a = oscili:a(env11, cps * 1.12341, 1)
  a11 = a11 + a111 + a112
  a12:a = oscili:a(env12, cps * 2.24, 1)
  a121:a = oscili:a(env12, cps * 2.4 * 0.98, 1)
  a122:a = oscili:a(env12, cps * 2.14 * 1.02, 1)
  a12 = a12 + a121 + a122
  a13:a = oscili:a(env13, cps * 3.3312, 1)
  a131:a = oscili:a(env13, cps * 3.513312 * 0.89, 1)
  a132:a = oscili:a(env13, cps * 3.123312 * 1.11, 1)
  a13 = a13 + a131 + a132

  a14:a = oscili:a(env14, cps * 4.89, 1)
  a141:a = oscili:a(env14, cps * 5.89 * 0.89, 1)
  a142:a = oscili:a(env14, cps * 6.89 * 1.03, 1)
  a14 = a14 + a141 + a142

  a15:a = oscili:a(env15, cps * 5.12, 1)
  a151:a = oscili:a(env15, cps * 5.5612 * 1.02, 1)
  a152:a = oscili:a(env15, cps * 5.7312 * 0.998, 1)
  a15 = a15 + a151 + a152

  a16:a = oscili:a(env16, cps * 6.97, 1)
  a161:a = oscili:a(env16, cps * 6.97 * 1.02, 1)
  a162:a = oscili:a(env16, cps * 6.97 * 0.98, 1)
  a16 = a16 + a161 + a162

  a17:a = oscili:a(env17, cps * 7.89, 1)
  a171:a = oscili:a(env17, cps * 7.89 * 1.02, 1)
  a172:a = oscili:a(env17, cps * 7.89 * 0.98, 1)
  a17 = a17 + a171 + a172

  a18:a = oscili:a(env13, cps * 1.25, 1)
  a181:a = oscili:a(env13, cps * 1.125 * 1.004, 1)
  a182:a = oscili:a(env13, cps * 1.134 * 0.996, 1)
  a18 = a18 + a181 + a182

  all:a = (a11 * 0.2 + a12 * 0.2 + a13 * 0.2 + a14 * 0.2 + a15 * 0.2 + a16 * 0.2 + a17 * 0.2 + a18 * 0.1) // + a18*.2
  sound = all + sound * kenv2
  a2:a = butterbp(sound, cps, cps * 0.5)
  a3:a = butterbp(sound, cps * 2.1, cps * 0.5)
  a4:a = butterbp(sound, cps * 2.8, cps * 0.5)
  sound = a2 + a3 + a4

  a1:a = comb(sound, 0.5, 1 / cps * 0.5)
  sound = all * 0.5 + sound * 0.7 + a1 * 0.6 * env18

  // mix
  sound = sound * amp * rhythm

  // pan

  aL:a = sound * ipan
  aR:a = sound * (1 - ipan)

  outs aL / 37236, aR / 37236

  gaDL = aL * send + gaDL
  gaDR = aR * send + gaDR

endin

instr 199

  time:i = 1 / p4
  env:k = linen:k(1, 0, p3, 2)
  aDL:a = gaDL
  aDR:a = gaDR

  aFL:a init 0
  aFR:a init 0

  aDL = multitap(aDL + aFL, time * 3, 0.7, time * 5, 0.5, time * 7, 0.3, time * 9, 0.2)
  aDR = multitap(aDR + aFR, time * 4, 0.7, time * 6, 0.5, time * 8, 0.3, time * 2, 0.4)

  aFL = aDL * 0.1 + aDR * 0.2
  aFR = aDR * 0.1 + aDL * 0.2

  outs (aDL * env) / 37236, (aDR * env) / 37236

  gaDL = 0
  gaDR = 0

endin
</CsInstruments>
<CsScore>
// wave tables
// low res works well!

// envelopes

// for gliss

// rhythm

i 199 0 32 8

// BASS
//  in star dur   amp wave pulse env rhyth cps gliss
i 1 0  16   30000 1   8    10    30  5.07  20  .1
i 1 16 8    30000 1   8    10    31  5.07  20  .1
i 1 24 8    30000 1   8    10    30  5.07  20  .1

// HIHAT
//  in star dur   amp pulse rhythm env1 env2 pan
i 2 0  16   20000 8   32    12     11   .7   .2
i 2 16 8    20000 8   36    12     11   .7   .2
i 2 24 8    20000 8   32    12     11   .7   .2

// SNARE
//  in star dur   amp pulse env1 env2 rhythm pan
i 3 0  16   30000 8   13    14   33   .3     .2
i 3 16 8    30000 8   13    14   32   .3     .2
i 3 24 8    30000 8   13    14   33   .3     .2

// in star  dur amp   pulse rhythm env1 env2 pan

i 4 0 32 2500 .25 34 12 15 .2 .2 13.03
i 4 0 32 2500 .25 34 12 15 .2 .2 13.10

// I4 4  32 2500  .25  34  12 15 .2 .2 13.03
// I4 4  32 2500  .25  34  12 15 .2 .2 13.10
</CsScore>
</CsoundSynthesizer>
