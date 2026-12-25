<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-duyne-timbre.csd: From One Pitch and Timbre to Another
; Scott Van Duyne. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

idur      =         p3
ipch1     =         cpspch(p5)
ipch2     =         cpspch(p6)
itmb1     =         p7
itmb2     =         p8
iamp1     =         p9
iamp2     =         p10

kamp      linseg    0, .075, iamp1, idur/3-.075, iamp1, idur/3, iamp2, idur/3-.075, iamp2, .075, 0
kcps      linseg    ipch1, idur/3, ipch1, idur/3, ipch2, idur/3, ipch2
kvib      oscil     kcps/50, 4.6, 1
ktmb      linseg    itmb1, idur/3, itmb1, idur/3, itmb2, idur/3, itmb2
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
asig      balance   a2, a1
          outall    asig
          endin

          instr     2

idur      =         p3
ipch1     =         cpspch(p5)
ipch2     =         cpspch(p6)
itmb1     =         p7
itmb2     =         p8
iamp1     =         p9
iamp2     =         p10
inoise    =         p11

kamp      linseg    0, .075, iamp1, idur/3-.075, iamp1, idur/3, iamp2, idur/3-.075, iamp2, .075, 0
kcps      linseg    ipch1, idur/3, ipch1, idur/3, ipch2, idur/3, ipch2
kvib      oscil     kcps/50, 4.6, 1
ktmb      linseg    itmb1, idur/3, itmb1, idur/3, itmb2, idur/3, itmb2
kcf1      table     ktmb, 51, 1
kbw1      table     ktmb, 52, 1
kcf2      table     ktmb, 53, 1
kbw2      table     ktmb, 54, 1
kcf3      table     ktmb, 55, 1
kbw3      table     ktmb, 56, 1
kcf4      table     ktmb, 57, 1
kbw4      table     ktmb, 58, 1
a0        rand      kamp
a1        buzz      kamp, kcps+kvib, int(sr/(2*(kcps+kvib))), 1
a2        reson     a1*(1-inoise)+a0*inoise, kcf1, kbw1
a2        reson     a2, kcf2, kbw2
a2        reson     a2, kcf3, kbw3
a2        reson     a2, kcf4, kbw4
asig      balance   a2, a1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

; CF AND BW FOR 4-POLE RESON COMBO
f 51 0 513 -8 200 257 800 256 200
f 52 0 513 -8 50 257 150 256 50

f 53 0 513 -8 700 257 1300 256 2200
f 54 0 513 -8 70 257 150 256 100

f 55 0 513 -8 2200 257 2500 256 3000
f 56 0 513 -8 150 257 200 256 150

f 57 0 513 -8 3500 257 3500 256 3700
f 58 0 513 -8 150 257 300 256 150

;     st   dur       pch1 pch2 tmb1 tmb2 amp1 amp2
i 1 0  2.5 0 7.09667 7.10167 .1 .2 1.53 1.22
i 1 .3 2.9 0 7.09333 7.09500 .9 .8 1.22 1.53
i 1 .7 2.5 0 7.06167 7.05500 .6 .7 1.83 .916
e
</CsScore>
</CsoundSynthesizer>
