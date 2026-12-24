<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-stutter-modern.csd: Stutter
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab10@global:i = ftgen(10, 0, 1024, 7, 0, 256, 0, 256, 1, 256, 0, 256, 0)
Tab11@global:i = ftgen(11, 0, 1024, 7, 0, 256, 0, 128, 0, 128, 1, 128, 0, 128, 0, 256, 0)
Tab12@global:i = ftgen(12, 0, 1024, 7, 0, 512, 1, 512, 0)
Tab29@global:i = ftgen(29, 0, 1024, -7, .5, 1024, .5)
Tab31@global:i = ftgen(31, 0, 1024, 7, 1, 1024, 0)
Tab41@global:i = ftgen(41, 0, 1024, 5, .01, 128, 1, 768, 1, 128, .01)
Tab53@global:i = ftgen(53, 0, 1024, -7, .1, 1024, .02)

// orchestra

// sampler effects
instr 7

  dur:i = p3
  iamp:i = p4
  fqc:i = p5
  rattab:i = p6
  ratrat:i = p7
  pantab:i = p8
  mixtab:i = p9
  lptab:i = p10
  sndin:i = p11

  kpan:k = oscil:k(1, 1 / dur, pantab)                    // panning
  mix:k = oscil:k(1, 1 / dur, mixtab)                     // fading
  loop:k = oscil:k(1, 1 / dur, lptab)                     // looping
  offset:k = linseg:k(0, dur, 1)

loop1:
  prate:k = oscil:k(1, ratrat / loop, rattab)             // pulse rate
  kamp:k = linseg:k(0, 0.005, 1, i(loop) - 0.01, 1, 0.005, 0)
  // Amp     Fqc
  a1:a = diskin:a("hamlet.aif", 1, i(offset))
  a2:a = a1
  aout:a = (a1 + a2) / 2 * kamp
  // aout          oscil          10000*kamp, 440, 1

  // when the time runs out reinitialize
  timout 0, i(loop), cont1
  reinit loop1
cont1:

  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // output pan & fade

endin
</CsInstruments>
<CsScore>
// PULSE TABLES
// RATE TABLES
// PAN TABLES
// MIX TABLES

//  Sta Dur Amp Pitch RtTab RtRt PanTab MixTab Loop SoundIn
i 7 0   1   1   1     29    1    31     41     53   13
</CsScore>
</CsoundSynthesizer>
