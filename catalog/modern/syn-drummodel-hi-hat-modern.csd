<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-drummodel-hi-hat-modern.csd: Hi-Hat That Chooses
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 2048, 7, 0, 10, 1, 500, 0)
Tab12@global:i = ftgen(12, 0, 2048, 7, 0, 40, 1, 1200, 0)
Tab32@global:i = ftgen(32, 0, 16, 2, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1)

instr 2

  // hihat

  dur:i = p3
  amp:i = p4
  pulse:i = p5
  rhytable:i = p6
  ienv:i = p7
  ienv2:i = p8
  ipan:i = p9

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

  outs aL / 15604, aR / 15604

endin
</CsInstruments>
<CsScore>
// envelopes

// rhythm

// in star  dur amp   pulse rhythm env1 env2 pan

i 2 0 8 20000 8 32 12 11 .7
</CsScore>
</CsoundSynthesizer>
