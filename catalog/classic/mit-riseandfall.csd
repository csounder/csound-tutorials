<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-riseandfall.csd: Rise and Fall
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gifact    =         2
gipitch   =         360

          instr     1
ifact     =         gifact
gifact    =         ifact+1
ipitch    =         gipitch
gipitch   =         ipitch*(gifact/ifact)
k1        linen     .282, 0, p3, p3
a1        oscil     k1, ipitch, 1
          outs1     a1
          outs2     a1
          endin

          instr     2
ifact     =         gifact
gifact    =         ifact-1
ipitch    =         gipitch
gipitch   =         ipitch*(gifact/ifact)
k1        linen     .565, 0, p3, p3
a1        oscil     k1, ipitch, 1
          outs1     a1
          endin

          instr     3
ifact     =         gifact
gifact    =         ifact+1
ipitch    =         gipitch
gipitch   =         ipitch*(ifact/gifact)
k1        linen     .282, 0, p3, p3
a1        oscil     k1, ipitch, 1
          outs1     a1
          outs2     a1
          endin

          instr     4
ifact     =         gifact
gifact    =         ifact-1
ipitch    =         gipitch
gipitch   =         ipitch*(ifact/gifact)
k1        linen     .565, 0, p3, p3
a1        oscil     k1, ipitch, 1
          outs2     a1
          endin

          instr     5
k1        linen     .113, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
          outs1     a1
          outs2     a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
i 5 0     62      0 360
i 5 0     62      0 540
i 5 0     62      0 240
i 1 0     .25
i 2 .25   .25
i 3 .5    .25
i 4 .75   .25
i 1 1     .25
i 2 1.25  .25
i 3 1.5   .25
i 4 1.75  .25
i 1 2     .125
i 1 +
i 2 2.25  .125
i 2 +
i 3 2.5   .125
i 3 +
i 4 2.75  .125
i 4 +
i 1 3     .125
i 1 +
i 2 3.25  .125
i 2 +
i 3 3.5   .125
i 3 +
i 4 3.75  .125
i 4 +
i 1 4     .125
i 1 +
i 2 4.25  .125
i 2 +
i 3 4.5   .125
i 3 +
i 4 4.75  .125
i 4 +
i 1 5     .125
i 1 +
i 2 5.25  .125
i 2 +
i 3 5.5   .125
i 3 +
i 4 5.75  .125
i 4 +
i 1 6     .0625
i 1 +
i 1
i 1
i 2 6.25  .0625
i 2 +
i 2
i 2
i 3 6.5   .0625
i 3 +
i 3
i 3
i 4 6.75  .0625
i 4 +
i 4
i 4
i 1 7     .0625
i 1 +
i 1
i 1
i 2 7.25  .0625
i 2 +
i 2
i 2
i 3 7.5   .0625
i 3 +
i 3
i 3
i 4 7.75  .0625
i 4 +
i 4
i 4
i 1 8     .0625
i 1 +
i 1
i 1
i 2 8.25  .0625
i 2 +
i 2
i 2
i 3 8.5   .0625
i 3 +
i 3
i 3
i 4 8.75  .0625
i 4 +
i 4
i 4
i 1 9     .0625
i 1 +
i 1
i 1
i 2 9.25  .0625
i 2 +
i 2
i 2
i 3 9.5   .0625
i 3 +
i 3
i 3
i 4 9.75  .0625
i 4 +
i 4
i 4
i 1 10    .0625
i 1 +
i 1
i 1
i 2 10.25 .0625
i 2 +
i 2
i 2
i 3 10.5  .0625
i 3 +
i 3
i 3
i 4 10.75 .0625
i 4 +
i 4
i 4
i 1 11    .0625
i 1 +
i 1
i 1
i 2 11.25 .0625
i 2 +
i 2
i 2
i 3 11.5  .0625
i 3 +
i 3
i 3
i 4 11.75 .0625
i 4 +
i 4
i 4
i 1 12    .0625
i 1 +
i 1
i 1
i 2 12.25 .0625
i 2 +
i 2
i 2
i 3 12.5  .0625
i 3 +
i 3
i 3
i 4 12.75 .0625
i 4 +
i 4
i 4
i 1 13    .0625
i 1 +
i 1
i 1
i 2 13.25 .0625
i 2 +
i 2
i 2
i 3 13.5  .0625
i 3 +
i 3
i 3
i 4 13.75 .0625
i 4 +
i 4
i 4
i 1 14    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 14.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 14.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 14.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 15    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 15.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 15.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 15.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 16    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 16.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 16.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 16.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 17    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 17.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 17.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 17.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 18    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 18.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 18.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 18.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 19    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 19.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 19.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 19.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 20    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 20.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 20.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 20.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 21    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 21.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 21.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 21.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 22    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 22.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 22.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 22.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 23    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 23.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 23.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 23.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 24    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 24.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 24.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 24.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 25    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 25.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 25.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 25.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 26    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 26.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 26.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 26.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 27    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 27.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 27.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 27.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 28    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 28.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 28.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 28.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 29    .03125
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 2 29.25 .03125
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 3 29.5  .03125
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 4 29.75 .03125
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 1 30    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 30.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 30.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 30.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 31    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 31.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 31.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 31.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 32    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 32.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 32.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 32.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 33    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 33.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 33.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 33.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 34    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 34.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 34.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 34.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 35    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 35.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 35.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 35.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 36    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 36.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 36.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 36.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 37    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 37.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 37.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 37.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 38    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 38.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 38.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 38.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 39    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 39.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 39.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 39.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 40    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 40.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 40.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 40.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 41    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 41.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 41.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 41.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 42    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 42.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 42.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 42.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 43    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 43.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 43.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 43.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 44    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 44.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 44.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 44.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 45    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 45.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 45.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 45.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 46    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 46.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 46.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 46.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 47    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 47.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 47.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 47.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 48    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 48.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 48.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 48.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 49    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 49.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 49.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 49.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 50    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 50.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 50.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 50.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 51    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 51.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 51.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 51.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 52    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 52.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 52.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 52.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 53    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 53.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 53.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 53.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 54    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 54.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 54.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 54.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 55    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 55.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 55.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 55.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 56    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 56.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 56.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 56.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 57    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 57.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 57.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 57.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 58    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 58.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 58.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 58.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 59    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 59.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 59.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 59.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 60    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 60.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 60.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 60.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 1 61    .015625
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 61.25 .015625
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 3 61.5  .015625
i 3 +
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 3
i 4 61.75 .015625
i 4 +
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
i 4
e
</CsScore>
</CsoundSynthesizer>
