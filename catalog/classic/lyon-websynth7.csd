<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lyon-websynth7.csd: Websynth 7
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
k1        =         0
a5        =         0
a5        =         0
          endin

          instr     1
a1        oscil     1.0, 1202.872447283007205, gisine
a2        oscil     1.0, 1143.00822414457798, gisquare
a3        oscil     1.0 * (1+a2), 99.405863471329212, gisquare
a4        oscil     1.0, 1457.696915492415428, gisine
k1        oscil     1.0, 0.009067947392818, gisaw
k1        =         246.3645+((3062.5840-246.3645)*((k1+1.)/2.))
a5        reson     a1*a3*a4, k1, k1*0.695172764733434, 1
a5        balance   a5, a1*a3*a4
a5        =         a5*.2
a5        reson     a5, k1, k1*0.192145924177021, 1
a5        balance   a5, a5
a5        =         a5*.2
          outall    a5*26.6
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
