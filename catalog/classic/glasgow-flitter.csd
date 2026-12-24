<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-flitter.csd: Flitter
; Susanne Hein. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; CENTRE FOR MUSIC TECHNOLOGY - GLASGOW UNIVERSITY
; SOFTWARE SYNTHESIS AND COMPOSITION SYSTEMS
; TUTOR: DR MIRANDA
; STUDENT NAME: SUSANNE HEIN
; INSTRUMENT: FLITTER.ORC

          instr     1
k1        randh     2000, 10
aclean    linseg    1, p3-0.01, 1, 0.01, 0
aenv      linseg    0, p8, cpspch(p5)*15, p3-(p8+p9), cpspch(p5)*15, p9, 0
kcps      =         cpspch(p4)*k1
kcps      =         kcps - sr*int(kcps/sr)  ; THE SAME SOUND, WITH FREQUENCIES BELOW THE SAMPLING RATE
araw      oscili    aenv, kcps, 1
krndenv   linseg    1, 0.4, 0.3, p3-0.4, 0.02
kdel1     randi     0.01, 1.0, p6
kdel1     =         (kdel1*krndenv)+0.02
kdel2     randi     0.01, 3.0, p7
kdel2     =         (kdel2*krndenv)+0.02
addl1     delayr    1
atap1     deltapi   kdel1
atap2     deltapi   kdel2
araw      =         araw+0.25*(atap1+atap2)
          delayw    araw
asum1     =         (atap1+atap2+araw)
          outall    ((asum1*aclean)/3)/32768
          endin

          instr     2                       ; GLISSANDO VERSION
aclean    linseg    1, p3-(p8+p9), 1, 0.01, 0
aenv      linseg    0, p8, 3000, p3-(p8+p9), 3000, p9, 0
kpch      line      cpspch(p4), p3, cpspch(p5)
araw      oscili    aenv, kpch, 1
krndenv   linseg    1, 0.4, 0.3, p3-0.4, 0.02
kdel1     randi     0.01, 1.0, p6
kdel1     =         (kdel1*krndenv)+0.02
kdel2     randi     0.01, 3.0, p7
kdel2     =         (kdel2*krndenv)+0.02
addl1     delayr    1
atap1     deltapi   kdel1
atap2     deltapi   kdel2
araw      =         araw+0.25*(atap1+atap2)
          delayw    araw
asum1     =         atap1+araw
asum2     =         atap2+araw
          outall    (asum1*aclean)/32768
          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: SUSANNE HEIN
; SCORE FOR: FLITTER.ORC
f 1 0 2048 10 1 0 .1 .3 .05 .1 0 0 .05
i 2 0   0.4 8.04 9.1000 0.2986 0.2385 0.0150 0.0500
i 2 1   0.3 8.09 9.1000 0.2986 0.2385 0.0150 0.0500
i 2 2   0.2 8.12 9.1000 0.2986 0.2385 0.0150 0.0500
i 1 2.5 1   8.04 9.1000 0.2986 0.2385 0.0150 0.0500
i 1 4   0.7 8.09 9.1000 0.2986 0.2385 0.0150 0.0500
i 1 5   5   8.12 9.1000 0.2986 0.2385 0.0150 0.0500
e
</CsScore>
</CsoundSynthesizer>
