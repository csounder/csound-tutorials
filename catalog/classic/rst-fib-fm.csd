<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fib-fm.csd: the Ratio Walks to 1.618
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Fibonacci FM: the Ratio Walks to 1.618
; made for this library by Dr.B & Dr.C, December 2026
; 1:1, 2:1, 3:2, 5:3, 8:5, 13:8, 21:13. Each fraction of two neighbors is closer to the golden number.
; The first ones are harmonic, and the last ones are a bell that never repeats.

giA       ftgen     0, 0, 16, -2, 1, 2, 3, 5, 8, 13, 21, 1.618034
giB       ftgen     0, 0, 16, -2, 1, 1, 2, 3, 5, 8, 13, 1

          instr     1
icps      =         p4   ; Pitch
iamp      =         p5   ; Loudness
kstep     init      3    ; The fraction: 0 is 1:1, 1 is 2:1, 3 is 5:3, 7 is the golden number, 0 to 7
kindx     init      3    ; Brightness, 0 to 12
kdec      init      1.2  ; How long it stays bright, .1 to 6
ksec      init      .5   ; A second modulator on top, 0 to 2
kratio    =         table(int(kstep), giA) / table(int(kstep), giB)
kratio    port      kratio, .04, i(kratio)
kenv      expsegr   1, 6, .03, 1, .01
kbri      =         pow(kenv, 2 / kdec)
amod2     poscil    ksec * kbri * icps * kratio * kratio, icps * kratio * kratio
amod      poscil    kindx * kbri * icps * kratio, icps * kratio + amod2
aL        poscil    1, icps + amod
aR        poscil    1, icps * 1.002 + amod
aenv      linsegr   0, .004, 1, 4, .4, .5, 0
          outs      aL * aenv * iamp * .4, aR * aenv * iamp * .4
          endin
</CsInstruments>
<CsScore>
i 1 0   1.6 146.83 .8
i 1 1.5 1.6 220    .7
i 1 3   1.6 293.66 .7
i 1 4.5 3.5 110    .9
i 1 4.5 3.5 349.23 .5
i 1 8   4   73.42  .9
i 1 8   4   440    .4
e
</CsScore>
</CsoundSynthesizer>
