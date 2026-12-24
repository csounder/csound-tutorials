<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lyon-websynth1.csd: Websynth 1
; Eric Lyon. From The Csound Catalog: Lyon Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    =         1
gitri     =         2
gisaw     =         3
gisquare  =         4
gipulse   =         5

          instr     99
a1        =         0
a2        =         0
a3        =         0
a4        =         0
a5        =         0
a6        =         0
          endin

          instr     1
a1        oscil     1.0, 853.472497877664864, gisine
a2        oscil     1.0, 935.97927950322628, gisquare
a3        oscil     1.0 * (1+a2), 1043.709940351545811, gisquare
a4        oscil     1.0, 3091.42767122015357, gisine
a5        oscil     1.0, 11.936452026432381, gisine
a6        =         a5 * a1*a3*a4
          outall    a6*.433
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1  ; sine
f 2 0 8192 10 1 0 .111 0 .04 0 .02 0  ; triangle
f 3 0 8192 10 1 .5 .333 .25 .2 .166 .142 .125  ; saw
f 4 0 8192 10 1 0 .333 0 .2 0 .142 0 .111  ; square
f 5 0 8192 10 1 1 1 1 1 1 1 1 1 1 1 1 1  ; pulse

i 1 0 10.0000
</CsScore>
</CsoundSynthesizer>
