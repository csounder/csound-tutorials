<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-drummodel-bass-drum-modern.csd: Bass Drum with Its Own Rhythm
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1)
Tab10@global:i = ftgen(10, 0, 2048, 7, 0, 20, 1, 800, 0)
Tab20@global:i = ftgen(20, 0, 1024, -5, 10, 650, 1, 724, 1)
Tab21@global:i = ftgen(21, 0, 1024, -5, 6, 350, 1, 724, 1)
Tab30@global:i = ftgen(30, 0, 16, -2, 1, 0, 0, .5, 1, 0, 1, 0, 1, 0, 0, .5, 1, 0, 1, .5)
Tab31@global:i = ftgen(31, 0, 32, -2, 1, 0, 0, 0, 1, 0, 0, .5, 1, 0, 0, 0, 1, 0, 0, .5, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, .5)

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

  outs aL / 32768, aR / 32768

endin
</CsInstruments>
<CsScore>
// wave tables
// low res works well!

// envelopes

// for gliss

// rhythm tables

//in star dur amp   wave pulse env rhyth cps  gliss
i 1  0    8   40000 1    8     10  30    5.07 20

s
i 1 0 8 40000 2 10 10 31 6.07 21
</CsScore>
</CsoundSynthesizer>
