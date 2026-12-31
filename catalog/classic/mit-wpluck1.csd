<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-wpluck1.csd: Pluck on the Fast Side
; White. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; pluck1.orc

; p6           =         amp

          instr     1
i1        =         cpspch(p5)
k1        =         i1
a1        pluck     p6, k1, i1, 0, 1
          outs      a1*0.468, a1*0.468
          endin
</CsInstruments>
<CsScore>
i 1 0 .2 0 10.02 .534
i 1 + .  . 9.09  .427
i 1 + .  . 9.04  .748
i 1 + .  . 9.05  .214
i 1 + .  . 8.08  .534
i 1 + 1  . 8.06  .214
i 1 + .1 0 8.02  .534
i 1 + .  . 7.09  .427
i 1 + .2 . 7.04  .854
i 1 + .  . 7.05  .32
i 1 + .  . 6.08  .
i 1 + 1  . 6.06  .427
i 1 + .3 . 5.05  .641
i 1 + .1 . 4.08  .534
i 1 + .  . 4.06  .854
i 1 + .2 . 4.05  .534
i 1 + .3 . 3.08  .
i 1 + .2 . 3.06  .854
e
</CsScore>
</CsoundSynthesizer>
