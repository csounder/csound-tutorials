<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-fmsimp1.csd: Simple FM: Bell and Wood
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

inote     =         cpspch( p4)
ifc       =         p5
ifm       =         p6
id        =         p7*ifm  ; p7 = Imax
iamp      =         p8

km        oscil     id, 1/p3, p9
kc        oscil     iamp, 1/p3, p10

am        oscil     km, ifm, 1
ac        oscil     kc, (ifc+am), 1

          outall    ac
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 5 1 1000 .01
f 3 0 1024 8 .8 50 1 100 .7 824 0
f 4 0 512 7 1 100 0
f 5 0 1024 7 0 100 1 124 .7 600 .7 100 0
f 6 0 1024 7 0 100 1 824 1 100 0

; NOTE FC  FM  I AMP
; BELL TONE
i 1 0 15 8.00 200 280 10 .854 2 2

; WOOD DRUM
i 1 11 .2 8.00 80  55    25 . 3 4
i 1 12 .2 8.00 200 137.5 25 . 3 4

; BRASSLIKE
i 1 13 .6 8.00 440 440 5 . 5 5

; CLARINET
i 1 14 .5 8.00 900 800 2 . 6 6
i 1 15 .5 8.00 900 800 3 . . .
i 1 16 .5 8.00 900 800 4 . . .
e
</CsScore>
</CsoundSynthesizer>
