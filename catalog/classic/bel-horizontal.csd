<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-horizontal.csd: Horizontal Composing
; Ludo Smissaert. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Horizontal Csound Composing (HCC), coded by Ludikidee (Ludo Smissaert), 4 oct 2003
; based on Drummach by Hans Mikelson, version 1.01 with macros; the macros are written out here

          instr     1

idur_ind  init      0.
irst_ind  init      1.
ipch_ind  init      0
indx_ind  init      0
iamp_ind  init      0
ipan_ind  init      0

synth:

idur      table     idur_ind, p4
idur0     table     idur_ind+2, p4
irst      table     irst_ind, p4
irst0     table     irst_ind+2, p4
ipch      table     ipch_ind, p5
ipch0     table     ipch_ind+1, p5
indx      table     indx_ind, p6
indx0     table     indx_ind+1, p6
iamp      table     iamp_ind, p7
iamp0     table     iamp_ind+1, p7
ipan      table     ipan_ind, p8
ipan0     table     ipan_ind+1, p8

kenv      oscil1    0, iamp*25000, (1/idur), 3  ; oscil1!!!
asig1     foscil    kenv, cpspch(ipch), .0125, .6, indx, 1
asig2     foscil    kenv, cpspch(ipch)*.99, .0125, .6, indx, 1
asig3     foscil    kenv, cpspch(ipch)*1.01, .0125, .6, indx, 1

asig      =         (asig1+asig2+asig3)/3

          timout    0, (1/idur+irst), output

idur_ind  =         (idur0 == -1 ? 0 : idur_ind + 2)
irst_ind  =         (irst0 == -1 ? 1 : irst_ind + 2)
ipch_ind  =         (ipch0 == 0 ? 0 : ipch_ind + 1)
indx_ind  =         (indx0 == 0 ? 0 : indx_ind + 1)
iamp_ind  =         (iamp0 == 0 ? 0 : iamp_ind + 1)
ipan_ind  =         (ipan0 == 0 ? 0 : ipan_ind + 1)
          reinit    synth
output:
          outs      (asig*(1-ipan))/32768, (asig*ipan)/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; Sine
f 3 0 513 7 0 56 1 200 .8 256 0  ; env
; note rest note rest note rest
f 101 0 32 -2 12 .02 12 .01 12 0 8 0 8 .1 8 .25 4 0 16 .02 16 0 16 0 16 0 16 .02 16 0 16 .05 16 0 -1
    -1
f 102 0 32 -2 7.01 9.01 6.06 7.06 8.11 8.06 9.06  ; pitches
f 103 0 32 -2 10 3 11 3 4  ; fm indexes
f 104 0 32 -2 1.7 .5 1.7 .5 .5  ; relative amps
f 105 0 32 -2 .5 .2 .5 .6 -1  ; pan pos
; p1 p2 p3 p4 p5 p6 p7 p8
; i s d  dur pch indx iamp pan
i 1 0 20 101 102 103  104  105
e
</CsScore>
</CsoundSynthesizer>
