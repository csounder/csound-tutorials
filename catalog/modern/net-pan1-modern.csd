<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-pan1-modern.csd: Pans after Dodge and Jerse
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 2048, 10, 1)
Tab18@global:i = ftgen(18, 0, 1024, 5, .01, 100, 1, 412, .01)

grvb@global:a init 0

instr 3
  amp:i = p4
  cps:i = p5
  car:i = p6
  mod:i = p7
  ndx:i = p8
  rvb:i = p9
  ipan:i = p10
  afm:a = foscili(amp, cps, car, mod, ndx, 11)
  sig:a = oscil:a(afm, 1 / p3, 18)
  outs sig * ipan, sig * (1 - ipan)
  grvb = grvb + (sig * rvb)
endin

instr 4
  amp:i = p4
  cps:i = p5
  car:i = p6
  mod:i = p7
  ndx:i = p8
  rvb:i = p9
  ipan:i = p10
  afm:a = foscili(amp, cps, car, mod, ndx, 11)
  sig:a = oscil:a(afm, 1 / p3, 18)
  rtl:i = sqrt(ipan)                           // sqrt panning technique
  rtr:i = sqrt(1 - ipan)                       // pg 247,fig.7.20 dodge/jerse book
  outs sig * rtl, sig * rtr
  grvb = grvb + (sig * rvb)
endin

instr 5
  amp:i = p4
  cps:i = p5
  car:i = p6
  mod:i = p7
  ndx:i = p8
  rvb:i = p9
  ipan:i = p10
  afm:a = foscili(amp, cps, car, mod, ndx, 11)
  sig:a = oscil:a(afm, 1 / p3, 18)
  rtl:i = sqrt(2) / 2 * cos(ipan) + sin(ipan)  // constant power panning
  rtr:i = sqrt(2) / 2 * cos(ipan) - sin(ipan)  // from c.roads "cm tutorial" PP460
  outs sig * rtl, sig * rtr
  grvb = grvb + (sig * rvb)
endin

instr 99
  sig:a = nreverb(grvb, p4, p5)
  outs sig, sig
  grvb = 0
endin
</CsInstruments>
<CsScore>
// p1  p2   p3   p4   p5
//instr strt dur rvbtime hfdif
i 99    0    8   3.3     .1
// FM INSTR
//ins strt dur amp frq car mod index rvb kpan
i 3   1    .1  .61 100 1   1   1     .1  0
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   500 .   20  20    .   1
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   <   .   <   <     .   <
i 3   +    .   .   100 .   1   1     .   0
s
// p1  p2   p3   p4   p5
//instr strt dur rvbtime hfdif
i 99    0    8   3.3     .1
//ins strt dur frq car mod kpan kndx kamp rvbsnd
i 4   1    .1  .61 100 1   1    1    .1   0
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   500 .   20   20   .    1
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   <   .   <    <    .    <
i 4   +    .   .   100 .   1    1    .    0
s
// p1  p2   p3   p4   p5
//instr strt dur rvbtime hfdif
i 99    0    8   3.3     .1
//ins strt dur frq car mod kpan kndx kamp rvbsnd
i 5   1    .1  .61 100 1   1    1    .1   0
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   500 .   20   20   .    1
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   <   .   <    <    .    <
i 5   +    .   .   100 .   1    1    .    0
</CsScore>
</CsoundSynthesizer>
