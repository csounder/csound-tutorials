<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-sampler-modern.csd: Guitar through the Sampler
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab29@global:i = ftgen(29, 0, 1024, -7, .5, 250, .5, 6, 2, 250, 2, 6, 1, 250, 1, 6, 4, 256, .5)
Tab31@global:i = ftgen(31, 0, 1024, 7, 1, 1024, 0)
Tab41@global:i = ftgen(41, 0, 1024, 5, .01, 128, 1, 768, 1, 128, .01)
Tab53@global:i = ftgen(53, 0, 1024, -7, .12, 512, .15, 512, .24)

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
loop1:
  prate:k = oscil:k(1, ratrat / loop, rattab)             // pulse rate
  kamp:k = linseg:k(0, 0.01, 1, i(loop) - 0.02, 1, 0.01, 0) // amplitude gate
  // amp    fqc
  // a1, a2  diskin    isndin, ifqc
  a1:a = soundin("guitar.aif")
  a2:a = a1
  aout:a = (a1 + a2) / 2 * kamp
  // when the time runs out reinitialize
  timout 0, i(loop), cont1
  reinit loop1
cont1:
  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // output pan & fade
endin
</CsInstruments>
<CsScore>
// Rate Table
// Pan Tables
// Mix Tables
// Loop Table
//  Sta Dur Amp Pitch RtTab RtRt PanTab MixTab Loop SoundIn
i 7 0   8   3   1     29    1    31     41     53   55
s
i 7 0 8 3 2 29 2 31 41 53 55
</CsScore>
</CsoundSynthesizer>
