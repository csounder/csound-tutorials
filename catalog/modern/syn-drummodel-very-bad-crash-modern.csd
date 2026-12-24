<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-drummodel-very-bad-crash-modern.csd: A Very Bad Crash Cymbal
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab11@global:i = ftgen(11, 0, 2048, 7, 0, 10, 1, 300, 0)
Tab12@global:i = ftgen(12, 0, 2048, 7, 0, 40, 1, 1200, 0)
Tab32@global:i = ftgen(32, 0, 2, 2, 1, 1)
Tab111@global:i = ftgen(111, 0, 2048, 5, .01, 10, 1, 1448, .01)
Tab112@global:i = ftgen(112, 0, 2048, 5, .01, 10, 1, 1500, .01)
Tab113@global:i = ftgen(113, 0, 2048, 5, .01, 10, 1, 1900, .01)
Tab114@global:i = ftgen(114, 0, 2048, 5, .01, 10, 1, 1600, .01)
Tab115@global:i = ftgen(115, 0, 2048, 5, .01, 10, 1, 1400, .01)
Tab116@global:i = ftgen(116, 0, 2048, 5, .01, 10, 1, 1200, .01)
Tab117@global:i = ftgen(117, 0, 2048, 5, .01, 10, 1, 1000, .01)
Tab118@global:i = ftgen(118, 0, 2048, 5, .01, 1, 1, 200, .01)

instr 4

  // crash

  dur:i = p3
  amp:i = p4
  pulse:i = p5
  rhytable:i = p6
  ienv:i = p7
  ienv2:i = p8
  ipan:i = p9
  cps:i = p10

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

  outs aL / 8856, aR / 8856

endin
</CsInstruments>
<CsScore>
// envelopes

// rhythm

// in star  dur amp   pulse rhythm env1 env2 pan icps

i 4 0 32 2500 .25 32 12 11 .2 13.03
i 4 0 32 2500 .25 32 12 11 .2 13.10
</CsScore>
</CsoundSynthesizer>
