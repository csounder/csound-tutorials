<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-bwoar.csd: Bwoar
; Susanne Hein. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CENTRE FOR MUSIC TECHNOLOGY - GLASGOW UNIVERSITY
; SOFTWARE SYNTHESIS AND COMPOSITION SYSTEMS
; TUTOR: DR MIRANDA
; STUDENT NAME: SUSANNE HEIN
; INSTRUMENT: BWOAR.ORC

          instr     1
a1        linseg    1, p3-0.01, 1, 0.01, 0
aenv      linseg    0, p8, p5, p3-(p8+p9), cpspch(p5), p9, 0
araw      oscili    aenv, p4, 1
krnd      linseg    1, 0.4, 0.3, p3-0.4, 0.02
kdel1     randi     0.01, 1, p6
kdel1     =         (kdel1*krnd)+0.02
kdel2     randi     0.01, 3, p7
kdel2     =         (kdel2*krnd)+0.02
adel      delayr    1
atap1     deltapi   kdel1
atap2     deltapi   kdel2
araw      =         araw+0.25*(atap1+atap2)
          delayw    araw
asum      =         (atap1+atap2+araw)
          outall    (asum*a1)/13653
          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: SUSANNE HEIN
; SCORE FOR: BWOAR.ORC
f 1 0 2048 10 1 0 .1 .3 .05 .1 .3 .4 .05
i 1 2  19  41.203400   1000 0.807441 0.877656 0.036934 0.055588
i 1 2  19  41.203400   1000 0.670770 0.634890 0.039069 0.050828
i 1 21 9   41.203400   1000 0.807441 0.877656 0.036934 0.055588
i 1 21 9   41.203400   1000 0.670770 0.634890 0.039069 0.050828
i 1 4  10  58.270500   1000 0.747450 0.627392 0.032818 0.074625
i 1 4  10  103.826202  1000 0.418691 0.544781 0.046627 0.056784
i 1 4  10  123.470802  1000 0.422436 0.178051 0.038248 0.052796
i 1 6  10  58.270500   1000 0.022554 0.885804 0.032840 0.052835
i 1 8  1.2 123.470802  1000 0.812941 0.865829 0.032416 0.067286
i 1 8  1.2 58.270500   1000 0.097224 0.763742 0.044609 0.056684
i 1 10 1.2 103.826202  1000 0.162192 0.469832 0.042457 0.077289
i 1 23 8   3322.438232 1000 0.065179 0.702694 0.031017 0.064628
i 1 33 11  3322.438232 1000 0.406023 0.520398 0.047427 0.074741
e
</CsScore>
</CsoundSynthesizer>
