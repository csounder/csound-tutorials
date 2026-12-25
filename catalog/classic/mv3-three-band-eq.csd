<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-three-band-eq.csd: Three Bands at Once
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.14_eq_3band

          instr     1   ; suono equalizzato

a1, a2    diskin2   "loop2.wav", 1, 0, 1

kcf       =         p4  ; frequenza centrale
kbw       =         p5  ; notch banda
kgain     =         p6  ; notch gain

kcf2      =         p7
kbw2      =         p8
kgain2    =         p9

kcf3      =         p10
kbw3      =         p11
kgain3    =         p12

aeq1      eqfil     a1, kcf, kbw, kgain
aeq2      eqfil     a1, kcf2, kbw2, kgain2
aeq3      eqfil     a1, kcf3, kbw3, kgain3

aeq       sum       aeq1, aeq2, aeq3

          outs      aeq*.2, aeq*.2

          endin
</CsInstruments>
<CsScore>
i 1 0 4 3200 1000 3 100 1000 3 1400 1000 3
s
i 1 0 4 400 1000 3 1000 100 5 200 1000 4
s
i 1 0 4 2400 1000 3 1000 2000 6 100 1000 4
s
</CsScore>
</CsoundSynthesizer>
