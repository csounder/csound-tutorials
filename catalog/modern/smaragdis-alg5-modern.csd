<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-alg5-modern.csd: DX7 Algorithm 5 and Two More FM Voices
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 2048, 7, 0, 4, 1, 750, .7, 330, 0)
Tab3@global:i = ftgen(3, 0, 2048, 7, 0, 5, 1, 550, .7, 220, 0)
Tab4@global:i = ftgen(4, 0, 2048, 7, 0, 5, 1, 800, .9, 500, 0)
Tab5@global:i = ftgen(5, 0, 2048, 7, 0, 105, 1, 700, .9, 400, 0)
Tab6@global:i = ftgen(6, 0, 2048, 7, 0, 105, 1, 800, .9, 400, 0)
Tab7@global:i = ftgen(7, 0, 2048, 7, 0, 105, 1, 700, .9, 400, 0)
Tab8@global:i = ftgen(8, 0, 4096, 7, 0, 496, 1, 3600, 0)
Tab9@global:i = ftgen(9, 0, 4096, 7, 0, 1496, 1, 1600, 0, 1000, 5)
Tab10@global:i = ftgen(10, 0, 2048, 7, 0, 2048, 1)
Tab11@global:i = ftgen(11, 0, 256, 7, 1, 156, .3, 100, 0)
Tab12@global:i = ftgen(12, 0, 256, 7, 1, 56, .3, 200, 0)

instr 1                                          // instrument 1 / DX7 algorithm 5

  freq:i = cpspch(p4)                            // p4 = note
  freq1:i = freq * p5                            // p5, p6, p7 = carrier ratio
  freq2:i = freq * p6
  freq3:i = freq * p7
  isc:i = 15

  // carrier envelopes

  c1eg:k = oscil:k(isc * p11, 1 / p3, 2)         // p11-p16 = op amplitude
  c2eg:k = oscil:k(isc * p12, 1 / p3, 4)
  c3eg:k = oscil:k(isc * p13, 1 / p3, 6)

  // modulator envelopes

  m1eg:k = oscil:k(isc * p14, 1 / p3, 3)
  m2eg:k = oscil:k(isc * p15, 1 / p3, 5)
  m3eg:k = oscil:k(isc * p16, 1 / p3, 7)

  // modulator oscillators

  am1:a = oscil:a(m1eg, p8 * freq1, 1)           // p8,p9,p10 = c:m ratio
  am2:a = oscil:a(m2eg, p9 * freq2, 1)
  amf:a = oscil:a(m3eg, p10 * freq3, 1)
  am3:a = oscil:a(m3eg, p10 * freq3 + p17 * amf, 1) // p17 = feedback

  // carrier oscillators

  ac1:a = oscil:a(c1eg, freq1 + am1, 1)
  ac2:a = oscil:a(c2eg, freq2 + am2, 1)
  ac3:a = oscil:a(c3eg, freq3 + am3, 1)

  outall p18 * (ac1 + ac2 + ac3)
endin

instr 2                                          // instrument 2 / three operator chorused FM w/ peg,vib

  freq:i = cpspch(p4)
  modrat:i = freq * 100 / 88

  // envelopes (carrier, modulator, pitch)

  env:k = oscil:k(p5, 1 / p3, 8)                 // p5 = cvl
  men:k = oscil:k(p6, 1 / p3, 9)                 // p6 = mvl
  peg:k = oscil:k(p7, 1 / p3, 10)                // p7 = plvl

  // chorus and vibrato

  klfo:k = oscil:k(p10, p11, 1)                  // p10 = chdepth, p11 = chspeed
  vib:k = oscil:k(p8, p9 + men, 1)               // p8 = vibdep, p9 = vibfr

  // modulators

  a2mod:a = oscil:a(p14 * men, p13 * modrat, 1)  // p14 = 2mvl, p13 = 2modrat
  mod:a = oscil:a(men, modrat + a2mod, 1)

  // carriers

  a1:a = oscil:a(env, freq + mod + peg + vib, 1)
  a2:a = oscil:a(p12 * env, 2 * freq + mod + klfo + peg + vib, 1) // p12 = chlvl

  outall p15 * (a1 + a2)
endin

instr 3                                          // instrument 3 / two operator chorused FM

  freq:i = p4

  // envelopes

  meg:k = oscil:k(p8, 1 / p3, 12)
  ceg:k = oscil:k(p7, 1 / p3, 11)

  // oscilators

  am:a = oscil:a(meg, freq * p6, 1)
  ac:a = oscil:a(ceg, freq * p5 + am, 1)
  ac2:a = oscil:a(ceg, freq * p5 + am + 5, 1)

  outall ac + ac2
endin
</CsInstruments>
<CsScore>
t 0 40

// FUNCTIONS
// NOTE LIST

i 3 5 .03 880 4 20 .305 10000
i 3 + .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . .   <   . .  .    .
i 3 . 1   800 . .  .    .

i 1 0 2 8.00 1 1 2 12.4 4.3 1.7 73 95 95 60 89 85 0 4.578e-05
i 1 1 2 8.08 . . . .    .   .   .  .  .  .  .  .  . .         1
i 1 2 3 7.11 . . . .    .   .   .  .  .  .  .  .  . .         .5

i 2 0 6 7.00 200 300 100 5 5 6 6 30 1.4 20 3.052e-05
e
</CsScore>
</CsoundSynthesizer>
