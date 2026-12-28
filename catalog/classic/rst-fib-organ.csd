<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-organ.csd: Fibonacci Organ
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Fibonacci Organ
; made for this library by Dr.B & Dr.C, December 2026
; An organ whose pipes sound at 1, 2, 3, 5, 8 and 13 times the pitch. A slow spotlight goes over them.

          opcode    Pipes, aa, kkkii
kcps, kspot, kwide, ia, ib xin
ipos      =         log(ia) / log(13)  ; its place between the lowest and the highest pipe
kd        =         (ipos - kspot) / kwide
klev      =         exp(-kd * kd)
kdrift    rspline   -.0015, .0015, .1, .4
kfr       =         kcps * ia * (1 + kdrift)
klev      =         (kfr < 15000 ? klev : 0)
asig      poscil    port(klev, .05) / sqrt(ia), kfr
aL, aR    pan2      asig, .5 + .4 * sin(ia * 3.3)
          if ia < 13 then
aL2, aR2  Pipes     kcps, kspot, kwide, ib, ia + ib
aL        +=        aL2
aR        +=        aR2
          endif
          xout      aL, aR
          endop

          instr     1
icps      =         p4                 ; Pitch
iamp      =         p5                 ; Loudness
kspot     init      .3                 ; Where the light is, 0 to 1
kwide     init      .45                ; How wide it is, .1 to 2
kmove     init      .35                ; It moves by itself, 0 to 1
kspeed    init      .13                ; How fast, .02 to 3
klfo      poscil    kmove * .5, kspeed
aL, aR    Pipes     icps, kspot + klfo, kwide, 1, 2
aenv      linsegr   0, .05, 1, .25, 0
          outs      (aL * aenv * iamp * .5)*.81, (aR * aenv * iamp * .5)*.81
          endin
</CsInstruments>
<CsScore>
i 1 0 6 110    .7
i 1 0 6 164.81 .6
i 1 0 6 246.94 .5
i 1 6 7 87.31  .7
i 1 6 7 174.61 .6
i 1 6 7 261.63 .5
e
</CsScore>
</CsoundSynthesizer>
