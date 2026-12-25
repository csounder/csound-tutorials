<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-reach-modern.csd: Reach
// Chris Dale. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 20, 2)
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 256, 1, 256, .5, 256, .5, 256, 0)

// Chris Dale
// 10/7/04
// REACH, for Three Instruments
// working through chord cycle with three instruments with subtly shifting parameters. the central harmonic instr (pluck) is balanced by the mechanized grain noise, and the organic twigs and leaves sample
gpan@global:a init 0
instr 1       // background grain cloud.

  dur:i = p3  // init block
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  fun:i = p6
  atk:i = p7
  rel:i = p8
  grainfun:i = p9
  oamp1:i = p10
  ofrq1:i = p11
  oamp2:i = p12
  ofrq2:i = p13
  oamp3:i = p14
  ofrq3:i = p15
  // ioamp4 =  p16
  // iofrq4 =  p17
  doscil:k = oscil:k(oamp1, ofrq1, 3)
  aoscil:k = oscil:k(oamp2, ofrq2, 3)
  kposcil:k = oscil:k(oamp3, ofrq3, 3)
  // kgoscil oscil  ioamp4, iofrq4, 3
  sig1:a = grain(amp, frq, doscil, aoscil, kposcil, 0.7, fun, 2, 0.7)
  env:a = linen:a(sig1, atk, dur, rel)
  outs env / 40960, env / 40960
endin

instr 2       // pluck with vibrato and chorus, global pan
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  fun:i = p6
  atk:i = p7
  rel:i = p8
  vibdel:i = p9
  moddpt:i = p10
  modfrq:i = p11
  env:k = linen:k(amp, atk, dur, rel)
  vibenv:k = linseg:k(0, vibdel, 1, dur - vibdel, 0.3)
  vib:k = oscil:k(vibenv * moddpt, modfrq, 1)
  sig1:a = pluck(env, frq + vib, frq, fun, 1)
  sig2:a = pluck(env, frq + vib, frq * 1.001, fun, 1)
  mix:a = sig1 + sig2
  outs (mix * 0) / 40960, (mix * 0) / 40960
  gpan = gpan + (mix)
endin

instr 3
  dur:i = p3
  strt:i = p4
  end:i = p5
  kline:k = line:k(strt, dur, end)
  apan:a = gpan
  outs (apan * kline) / 40960, (apan * (1 - kline)) / 40960
  gpan = 0
endin

instr 4       // twigs and leaves sample
  dur:i = p3
  frq:i = p4
  atk:i = p5
  rel:i = p6
  samp:a = diskin:a("twigs.aif", p4)
  samp = samp * 32768
  env:a = linen:a(samp, p5, p3, p6)
  outs env / 40960, env / 40960
endin
</CsInstruments>
<CsScore>
// chord cycle. chords alternating between two rhythmic schemes. range of each voice of the chords have been assigned through aleotoric process.
// I

i 1 0 12 40 8.00 1 3 5 2 100 1.95 5 2 1000 2.05

//  instr strt  dur  amp  frq  fun  atk   rel  lfodel  lfodpth  lfofrq

i 3 0 25 1 0

i 2 0 12 78 7.00 1 0 6 1 1 2

i . 1.87 10.13 70 7.11 . . 6 < < <

i . 1 11 75 8.01 . 2 5.5 . . .

i . .85 11.15 78 9.00 . 0 6 . . .

i . 2.3 9.7 68 9.05 . 1.5 7 . . .

i . 3.5 7 72 10.04 . 0 6.5 5 2.2 1.2

i . 13.5 8 . 9.01 . .5 6 . 1 2

i . 15 7 . 9.08 . .01 6 . . .

i 4 10 15 1 6 6

s

// II

i 3 1 14.5 .2 .8

i 1 1 11 40 9.02 1 4.5 3 2 500 1.95 75 2 750 2.05

i 1 2 9 50 7.00 1 .1 3 1 1 2

i 2 3 11 80 7.04 1 0 4.5 < < <

i 2 4.87 7.13 ~ 7.11 . . . . . .

i 2 4 9.4 . 7.12 . . . . . .

i 2 3.85 10.15 . 9.01 . . . . . .

i 2 5.3 8.7 . 9.08 . . . . . .

i 2 6.5 8 65 10.03 . . . 10 4 5

// sample
// instr3  strt  dur  frq  atk rel

i 4 10 5 1 6 6

// III

// instr1  strt  dur  amp  pch  fun  atk  rel  grainfun  damp  dfq  aamp afrq  pamp  pfrq  gamp  gfrq

// IV

// V

//  instr2 strt  dur  amp  frq  fun  atk   rel  lfodel  lfodpth  lfofrq

// VI

// VII

// VIII

// IX

// instr1  strt  dur  amp  pch  fun  atk  rel  grainfun  damp  dfq  aamp afrq  pamp  pfrq

// X

// XI

// XII
</CsScore>
</CsoundSynthesizer>
