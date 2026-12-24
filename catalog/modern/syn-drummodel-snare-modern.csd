<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-drummodel-snare-modern.csd: Snare with Its Own Rhythm
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 2048, 7, 0, 10, 1, 700, 0)
Tab11@global:i = ftgen(11, 0, 2048, 5, .01, 3, 1, 445, .01, 1400, .01)
Tab33@global:i = ftgen(33, 0, 16, 2, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 0, 1, 1, 0)

instr 3

  // snare

  dur:i = p3
  amp:i = p4
  pulse:i = p5
  ienv:i = p6
  ienv2:i = p7
  rhytable:i = p8
  ipan:i = p9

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

  outs aL / 32768, aR / 32768

endin
</CsInstruments>
<CsScore>
// envelopes

// rhythm

//in star dur amp   pulse env1 env2 rhythm pan
i 3  0    8   28000 8     10   11   33     .3
</CsScore>
</CsoundSynthesizer>
