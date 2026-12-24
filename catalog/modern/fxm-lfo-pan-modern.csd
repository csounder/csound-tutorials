<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-lfo-pan-modern.csd: A Pulse That Moves
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Tab9@global:i = ftgen(9, 0, 513, 5, .001, 128, .8, 128, .6, 256, 1)
Tab17@global:i = ftgen(17, 0, 513, 7, 0, 10, 1, 246, 1, 10, 0, 246, 0)

grvb@global:a init 0

instr 141  // lfo pan - am pulser
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  fun:i = p6
  atk:i = p7
  rel:i = p8
  atkfun:i = p9
  modpth:i = p10
  modfrq:i = p11
  modfun:i = p12
  panfrq:i = p13
  rvbsnd:i = p14
  env:k = envlpx:k(amp, atk, dur, rel, atkfun, 0.7, 0.01)
  kpan:k = oscil:k(0.5, panfrq, 1)
  klfo:k = oscil:k(modpth, modfrq, modfun)
  sig:a = oscil:a(klfo * env, frq, fun)
  panlfo:k = kpan + 0.5
  outs (sig * panlfo) / 13107, (sig * (1 - panlfo)) / 13107
  grvb = grvb + (sig * rvbsnd)
endin

instr 199
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs rvb / 13107, rvb / 13107
  grvb = 0
endin
</CsInstruments>
<CsScore>
// f3  0 4097 20   2  1
// f16 0 513 7 0 256 1 256  0
// f18 0 513 7 0 10  1  502 0

//    st dur rvbtim hfroll
i 199 0  18  2      .8
//ins strt dur amp frq  fn atk rel atkfun modpth modfrq modfun panfrq rvbsnd
i 141 0    6   80  8.09 2  .01 .01 9      1      4      17     1      .1
i 141 6    6   70  7.09 2  .01 .01 9      1      8      17     .5     .1
i 141 12   6   70  7.09 2  .01 .01 9      1      12     17     .25    .1
</CsScore>
</CsoundSynthesizer>
