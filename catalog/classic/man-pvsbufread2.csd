<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pvsbufread2.csd: Every Band Comes Back at Another Time
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kcnt      init      0
ifftsize  =         2048
ihop      =         ifftsize/4

a1        diskin2   "beats.wav", 1, 0, 1
fsig1     pvsanal   a1*.5, ifftsize, ihop, ifftsize, 1
ih, kt    pvsbuffer fsig1, 2

fsig2     pvsbufread2 kt, ih, 1, 1
fsig3     pvsbufread2 kt, ih, 2, 2

a2        pvsynth   fsig3
a3        pvsynth   fsig2
          outs      a2, a3
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 -7 0 128 1.1 128 0.5 256 1.8 512 1.1 1024 0.1
f 2 0 2048 -7 1 128 0.2 128 0.05 256 0.5 512 0.9 1024 0.1

i 1 0 30
</CsScore>
</CsoundSynthesizer>
