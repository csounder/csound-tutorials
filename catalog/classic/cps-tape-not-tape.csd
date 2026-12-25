<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-tape-not-tape.csd: Not Tape
; Alexander Tape. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr   =   44100
; kr   =   441

gacmb     init      0
gachr     init      0
gaphs     init      0
garvbsml  init      0
garvblrg  init      0

          instr     1  ; snare drum
iamp      =         p4
irvblrgsnd =         p5
iphssnd   =         p6
a1        rand      iamp
aenv      expseg    1, p3, 0.001
          outs      (a1*aenv)*.47, (a1*aenv)*.47
garvblrg  =         garvblrg+(a1*irvblrgsnd)
gaphs     =         gaphs+(a1*iphssnd)
          endin

          instr     2  ; kick drum
gisine    ftgen     0, 0, 4096, 10, 1
irvbsmlsnd =         p5
kdrop     linseg    120, .2, 40
kenv      expseg    1, .6, 0.0001
arand     rand      .05
kclik     linseg    1, 0.004, 1, 0, 0
a1        oscil     p4, kdrop, gisine
aOut      =         (a1 + (arand*kclik))*kenv
          outs      aOut*.47, aOut*.47
garvbsml  =         garvbsml+(aOut*irvbsmlsnd)
          endin

          instr     3  ; FM Synth (Chords)
gisin     ftgen     0, 0, 16384, 10, 1
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
kmod      =         p6
indxst    =         p7
indxnd    =         p8
icmbsnd   =         p9
irvblrgsnd =         p10
kndx      linseg    indxst, idur, indxnd
kenv      expseg    1, idur, .001
asig      foscil    iamp, ifrq, 1, kmod, kndx, gisin
          outs      (asig*kenv)*.47, (asig*kenv)*.47
gacmb     =         gacmb+((asig*kenv)*icmbsnd)
garvblrg  =         garvblrg+((asig*kenv)*irvblrgsnd)
          endin

          instr     4  ; Bass
gipulse   ftgen     0, 0, 2048, 10, 1, .8, .7, .6, .5, .4, .3, .2, .1
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
kenv      adsr      .2, .1, 1/idur, 0
asig      oscil     iamp*kenv, ifrq, gipulse
afilt1    butterlp  asig, 2000
afilt2    butterlp  afilt1, 500
afilt3    butterlp  afilt2, 250
          outs      afilt3*.47, afilt3*.47

          endin

          instr     5  ; Lead
gisin     ftgen     0, 0, 1024, 10, 1
gifn      ftgen     0, 0, 257, 9, .5, 1, 270
idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
icmbsnd   =         p6
irvblrgsnd =         p7
kenv      adsr      .0001, 1, .01, .001
asig      pluck     iamp, ifrq, ifrq, gisin, 1
adist     distort   asig, .5, gifn
          outs      adist*.47, adist*.47
gacmb     =         gacmb+(adist*icmbsnd)
garvblrg  =         garvblrg+(adist*irvblrgsnd)
          endin

          instr     96
gacmb     init      0
          denorm    gacmb
idur      =         p3
itime     =         p4
iloop     =         p5
kenv      linen     1, .01, idur, .01
acomb     comb      gacmb, itime, iloop, 0
          outs      (acomb * kenv)*.47, (acomb * kenv)*.47
          clear     gacmb
          endin

          instr     97
gaphs     init      0
          denorm    gaphs
aphs      phaser1   gaphs, 10000, 4, .5
          outs      aphs*.47, aphs*.47
          clear     gaphs
          endin

          instr     98
garvbsml  init      0
          denorm    garvbsml
idur      =         p3
aoutL, aoutR reverbsc  garvbsml, garvbsml, .6, 12000
          outs      aoutL*.47, aoutR*.47
          clear     garvbsml
          endin

          instr     99
garvblrg  init      0
          denorm    garvblrg
idur      =         p3
aoutL, aoutR reverbsc  garvblrg, garvblrg, .8, 20000
          outs      aoutL*.47, aoutR*.47
          clear     garvblrg
          endin
</CsInstruments>
<CsScore>
t 0 100
; a 0 0 32
; GLOBAL INSTRUMENTS
i 96 0 86 2 .125
i 97 0 86
i 98 0 86
i 99 0 86

; Track 1: Snare Drum
i 1 2     .2   .5 .05 0
i 1 6     .2   .5 .05 .
i 1 10    .2   .5 .05 .
i 1 14    .2   .5 .05 .
i 1 14.25 .2   .3 .01 .
i 1 14.5  .2   .3 .01 .
i 1 14.75 .2   .3 .01 .
i 1 15    .125 .3 .01 0
i 1 +     .125 .5 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 .4
i 1 18    .2   .5 .05 0
i 1 22    .2   .5 .05 .
i 1 26    .2   .5 .05 .
i 1 30    .2   .5 .05 .
i 1 30.25 .2   .3 .01 .
i 1 30.5  .2   .3 .01 .
i 1 30.75 .2   .3 .01 .
i 1 31    .125 .3 .01 .8
i 1 +     .125 .5 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 0
i 1 34    .2   .5 .05 0
i 1 38    .2   .5 .05 .
i 1 42    .2   .5 .05 .
i 1 46    .2   .5 .05 .
i 1 46.25 .2   .3 .01 .
i 1 46.5  .2   .3 .01 .
i 1 46.75 .2   .3 .01 .
i 1 47    .125 .3 .01 0
i 1 +     .125 .5 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 .4
i 1 50    .2   .5 .05 0
i 1 54    .2   .5 .05 .
i 1 58    .2   .5 .05 .
i 1 62    .2   .5 .05 .
i 1 62.25 .2   .3 .01 .
i 1 62.5  .2   .3 .01 .
i 1 62.75 .2   .3 .01 .
i 1 63    .125 .3 .01 .8
i 1 +     .125 .5 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 0
i 1 66    .2   .5 .05 0
i 1 70    .2   .5 .15 .
i 1 74    .2   .5 .15 .
i 1 78    .2   .5 .25 .
i 1 78.25 .2   .3 .3  .
i 1 78.5  .2   .3 .31 .
i 1 78.75 .2   .3 .41 .
i 1 79    .125 .3 .51 0
i 1 +     .125 .5 .55 <
i 1 +     .125 .3 .61 <
i 1 +     .125 .3 .61 <
i 1 +     .125 .3 .71 <
i 1 +     .125 .3 .81 <
i 1 +     .125 .3 .91 <
i 1 +     .125 .3 .99 .4
;   Track 2: Bass Drum
i 2 0     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 4     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 8     .5 .6   .2
i 2 +     .5 .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 12    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 16    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 20    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 24    .5 .6   .2
i 2 +     .5 .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 28    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 32    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 36    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 40    .5 .6   .2
i 2 +     .5 .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 44    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 48    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 52    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 56    .5 .6   .2
i 2 +     .5 .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 60    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 64    1  .6   .2
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 68    1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 72    1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 76    1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   1

; Track 3: FM Chords
; ins strt dur amp frq  mod indxs indxe icmbsnd irvblrg
i 3   0    4   .2  7.00 2   0     8     .4      .02
i .   .    .   .   7.07 4   0     8     .4      .02
i .   .    .   .   7.11 2   0     8     .4      .02
i .   .    .   .   8.04 4   0     8     .4      .
i .   4    .   .   7.00 2.5 0     6     .4      .
i .   .    .   .   7.05 3   0     6     .4      .
i .   .    .   .   7.09 3.5 0     6     .4      .
i .   .    .   .   8.04 4   0     6     .4      .
i .   8    .   .   7.02 3   0     7     .4      .
i .   .    .   .   7.09 3.5 0     7     .4      .
i .   .    .   .   8.00 4   0     7     .4      .
i .   .    .   .   8.04 2   0     7     .4      .
i .   12   .   .   7.01 2   0     4     .4      .
i .   .    .   .   7.08 3   0     4     .4      .
i .   .    .   .   8.00 4   0     4     .4      .
i .   .    .   .   8.03 5   0     4     .4      .
i 3   16   4   .2  7.00 2   0     8     .4      .
i .   .    .   .   7.07 4   0     8     .4      .
i .   .    .   .   7.11 2   0     8     .4      .
i .   .    .   .   8.04 4   0     8     .4      .
i .   20   .   .   7.00 2.5 0     6     .4      .
i .   .    .   .   7.05 3   0     6     .4      .
i .   .    .   .   7.09 3.5 0     6     .4      .
i .   .    .   .   8.04 4   0     6     .4      .
i .   24   .   .   7.02 3   0     7     .4      .
i .   .    .   .   7.09 3.5 0     7     .4      .
i .   .    .   .   8.00 4   0     7     .4      .
i .   .    .   .   8.04 2   0     7     .4      .
i .   28   .   .   7.01 2   0     4     .4      .
i .   .    .   .   7.08 3   0     4     .4      .
i .   .    .   .   8.00 4   0     4     .4      .
i .   .    .   .   8.03 5   0     4     .4      .
i 3   32   4   .2  7.00 2   0     8     .4      .02
i .   .    .   .   7.07 4   0     8     .4      .02
i .   .    .   .   7.11 2   0     8     .4      .02
i .   .    .   .   8.04 4   0     8     .4      .
i .   36   .   .   7.00 2.5 0     6     .4      .
i .   .    .   .   7.05 3   0     6     .4      .
i .   .    .   .   7.09 3.5 0     6     .4      .
i .   .    .   .   8.04 4   0     6     .4      .
i .   40   .   .   7.02 3   0     7     .4      .
i .   .    .   .   7.09 3.5 0     7     .4      .
i .   .    .   .   8.00 4   0     7     .4      .
i .   .    .   .   8.04 2   0     7     .4      .
i .   44   .   .   7.01 2   0     4     .4      .
i .   .    .   .   7.08 3   0     4     .4      .
i .   .    .   .   8.00 4   0     4     .4      .
i .   .    .   .   8.03 5   0     4     .4      .
i 3   48   4   .2  7.00 2   0     8     .4      .
i .   .    .   .   7.07 4   0     8     .4      .
i .   .    .   .   7.11 2   0     8     .4      .
i .   .    .   .   8.04 4   0     8     .4      .
i .   52   .   .   7.00 2.5 0     6     .4      .
i .   .    .   .   7.05 3   0     6     .4      .
i .   .    .   .   7.09 3.5 0     6     .4      .
i .   .    .   .   8.04 4   0     6     .4      .
i .   56   .   .   7.02 3   0     7     .4      .
i .   .    .   .   7.09 3.5 0     7     .4      .
i .   .    .   .   8.00 4   0     7     .4      .
i .   .    .   .   8.04 2   0     7     .4      .
i .   60   .   .   7.01 2   0     4     .4      .
i .   .    .   .   7.08 3   0     4     .4      .
i .   .    .   .   8.00 4   0     4     .4      .
i .   .    .   .   8.03 5   0     4     .4      .
; Track 4: Bass
i 4 16 1 .2 6.00
i 4 +  1 .2 6.00
i 4 +  2 .2 6.00
i 4 20 1 .2 6.05
i 4 +  1 .2 6.05
i 4 +  2 .2 6.05
i 4 24 1 .2 6.02
i 4 +  1 .2 6.02
i 4 +  2 .2 6.02
i 4 28 1 .2 6.01
i 4 +  1 .2 6.01
i 4 +  2 .2 6.01
i 4 32 1 .2 6.00
i 4 +  1 .2 6.00
i 4 +  2 .2 6.00
i 4 36 1 .2 6.05
i 4 +  1 .2 6.05
i 4 +  2 .2 6.05
i 4 40 1 .2 6.02
i 4 +  1 .2 6.02
i 4 +  2 .2 6.02
i 4 44 1 .2 6.01
i 4 +  1 .2 6.01
i 4 +  2 .2 6.01
i 4 48 1 .2 6.00
i 4 +  1 .2 6.00
i 4 +  2 .2 6.00
i 4 52 1 .2 6.05
i 4 +  1 .2 6.05
i 4 +  2 .2 6.05
i 4 56 1 .2 6.02
i 4 +  1 .2 6.02
i 4 +  2 .2 6.02
i 4 60 1 .2 6.01
i 4 +  1 .2 6.01
i 4 +  2 .2 6.01
; Track 5: Lead
i 5 32 2  .3 8.04 .6 .3
i 5 +  1  .3 8.05 .6 .3
i 5 +  1  .3 8.07 .6 .3
i 5 +  4  .3 8.05 .6 .3
i 5 +  2  .3 8.04 .6 .3
i 5 +  1  .3 8.05 .6 .3
i 5 +  1  .3 8.07 .6 .3
i 5 +  4  .3 9.00 .6 .3
i 5 +  2  .3 8.04 .6 .3
i 5 +  1  .3 8.05 .6 .3
i 5 +  1  .3 8.07 .6 .3
i 5 +  4  .3 8.05 .6 .3
i 5 +  2  .3 8.04 .6 .3
i 5 +  1  .3 8.02 .6 .3
i 5 +  1  .3 8.04 .6 .3
i 5 +  4  .3 8.00 .6 .3
i 5 64 .5 .4 8.04 .6 .5
i 5 68 .5 .4 8.05 .6 .5
i 5 72 .5 .4 8.11 .6 .7
i 5 76 .5 .4 9.00 .6 .8
</CsScore>
</CsoundSynthesizer>
