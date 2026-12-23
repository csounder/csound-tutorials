<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// volkov-night2-modern.csd: Night: Soft Plucked Drones
// Volkov. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // sine
Tab2@global:i = ftgen(2, 0, 65536, 19, .5, 1, 270, 1)  // sigmoid rise

instr 1
  amp:i = ampdbfs(p4) / 2
  note:i = cpspch(p5)
  bal:i = p8
  if1:i = 0
  if2:i = 0
  nd1:i = 35
  nd2:i = 30
  k1:k = linseg:k(0, p3 / 2, amp, p3 / 2, 0)
  a3:a = pluck(k1, note * 0.997, nd1, if1, 1)
  a2:a = pluck(k1, note * 1.003, nd1, if1, 1)
  // a1  pluck k1,inote,ind1,if1,1
  plk1:a = a2 + a3

  k2:k = linseg:k(0, p3 * 0.66, amp * 1.2, p3 / 3, 0)
  a6:a = pluck(k2, note * 0.995, nd2, if2, 1)
  a5:a = pluck(k2, note * 1.005, nd2, if2, 1)
  // a4  pluck k2,inote,ind2,if2,1
  plk2:a = a5 + a6
  apluck:a = plk1 + plk2
  outs apluck * bal, apluck * (1 - bal)
endin
</CsInstruments>
<CsScore>
//   st  dur   p4    p5    p6   p7  p8    p9   p10  p11  p12  p13

i 1 0    15 -15 6.02 8 5  .4
i . .1   .  .   6.04 . .  .5
i . .2   .  .   6.07 . .  .6
i . 13   16 -10 6.02 7 6  .3
i . 13.1 .  .   6.04 . .  .5
i . 13.2 .  .   6.07 . .  .7
i . 27   20 -8  6.02 6 12 .2
i . 27.1 .  .   6.04 . .  .5
i . 27.2 .  .   6.09 . .  .8

e
</CsScore>
</CsoundSynthesizer>
