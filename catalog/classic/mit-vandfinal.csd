<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-vandfinal.csd: Bells and Voices
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gi72      =         exp((1/72)*log(2))

          instr     1

idur      =         p3
ipch1     =         cpspch(p5-1+.12+p6*.00166667)
ipch2     =         cpspch(p5-1+.12+p7*.00166667)
itmb1     =         p8
itmb2     =         p9
iamp1     =         p10
iamp2     =         p11
ivrate    =         4.6

kamp      linseg    0, .1, iamp1, idur-.2, iamp2, .1, 0
kcps      linseg    ipch1, idur/3, ipch1, idur/3, ipch2, idur/3, ipch2
krnd      randi     1, 10
kvib      oscil     kcps/(75+10*krnd), ivrate+krnd, 1
k1        linseg    itmb1, idur/3, itmb1, idur/3, itmb2, idur/3, itmb2
ktmb      =         k1+krnd/30
kcf1      table     ktmb, 51, 1
kbw1      table     ktmb, 52, 1
kcf2      table     ktmb, 53, 1
kbw2      table     ktmb, 54, 1
kcf3      table     ktmb, 55, 1
kbw3      table     ktmb, 56, 1
kcf4      table     ktmb, 57, 1
kbw4      table     ktmb, 58, 1
a1        buzz      kamp, kcps+kvib, int(sr/(2*(kcps+kvib))), 1
a2        reson     a1, kcf1, kbw1
a2        reson     a2, kcf2, kbw2
a2        reson     a2, kcf3, kbw3
a2        reson     a2, kcf4, kbw4
a2        reson     a2, 4600, 50
asig      balance   a2, a1
          outall    asig
          endin

; BELL SOUND- USES fn 1,12,14
; p6 amp, p7 imax, p8 fm/fc
          instr     2

idur      =         p3
iamp      =         p6
iimax     =         p7
ifc       =         cpspch(p5)
ifm       =         ifc*p8
irise     =         .02
idec      =         .1
iatss     =         -.2
ixmod     =         -.2

kamp      envlpx    iamp, irise, idur, idec, 14, iatss, .01, ixmod
kival     oscil1i   0, iimax, 30, 12  ; 30 sec. timb. env.
kfmvib    randi     ifm/200, 3
a1        oscili    (ifm+kfmvib)*kival, ifm+kfmvib, 1, 0
a2        oscili    kamp, ifc+a1, 1, 0
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 12 0 1025 5 1 1025 .004
f 13 0 4097 8 0 800 .4 400 .26 1200 .75 400 .5 1200 .95 97 1
f 14 0 1025 5 .004 1025 1

; CF AND BW FOR 4-POLE RESON COMBO
f 51 0 513 -8 200 257 800 256 200
f 52 0 513 -8 50 257 150 256 50

f 53 0 513 -8 700 257 1300 256 2200
f 54 0 513 -8 70 257 150 256 100

f 55 0 513 -8 2200 257 2500 256 3000
f 56 0 513 -8 150 257 200 256 150

f 57 0 513 -8 3500 257 3500 256 3700
f 58 0 513 -8 150 257 300 256 150

;   pch  timb amp
i 1 0  3   0 7.00 -1 -1 .2  .2  .879 .879
i 1 .2 2   . 7.00 -2 -3 .25 .25 .879 .879
i 1 .3 4   . 6.00 3  -1 .1  .15 .703 .725
i 1 3  2   . 8.01 3  -3 .3  .2  .725 .549
i 1 1  6.3 . 7.11 3  -5 .5  .4  .769 .483

; fc amp Imax
i 2 0    4   0 8.02    .33 8   1.414
i 2 2.1  2   . 8.015   .   5   .
i 2 4.22 1.7 . 7.10333 .   10  .
i 2 1.5  6   . 7.09    .   2.1 .
i 2 1.9  1.5 . 7.095   .   1   .
e
</CsScore>
</CsoundSynthesizer>
