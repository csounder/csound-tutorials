<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-project.csd: Asymmetrical FM
; Joseph T. Kung. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                           ; NEW FM USING J(X) AND R PARAMETER
ipch      =         cpspch(p5)                                  ; CONVERT PARAMETER 5 TO CPS.
im        =         ipch
ic        =         ipch
kadsr     linseg    0, p3/6, 1.0, p3/6, 0.75, p3/2, 0.70, p3/6, 0 ; ADSR ENVELOPE
kmodi     linseg    0, p3/6, 5, p3/6, 4, p3/2, 3, p3/6, 0       ; ADSR ENVELOPE FOR I
kmodr     linseg    1, p3/10, 0.3, p3*0.8, 1.7, p3/10, 1
a1        =         kmodi*(kmodr - 1/kmodr)/2
a1ndx     =         abs(a1*2/20)                                ; A1*2 IS ARGUMENT NORMALIZED FROM 0-1.
a2        =         kmodi*(kmodr + 1/kmodr)/2
a3        tablei    a1ndx, 3, 1                                 ; LOOK UP TABLE IS IN F3, NORMALIZED INDEX.
ao1       oscil     a1, im, 2                                   ; COSINE
a4        =         exp(-0.5*a3+ao1)
ao2       oscil     a2*im, im, 2                                ; COSINE
aout      oscil     .256*kadsr*a4, ao2+ic, 1                    ; FINAL OUTPUT
          outall    aout
          endin

          instr     2                                           ; NEW FM USING I(X) INSTEAD OF J(X)
ipch      =         cpspch(p5)                                  ; CONVERT PARAMETER 5 TO CPS.
im        =         ipch
ic        =         ipch
kadsr     linseg    0, p3/6, 1.0, p3/6, 0.75, p3/2, 0.70, p3/6, 0 ; ADSR ENVELOPE
kmodi     linseg    0, p3/6, 5, p3/6, 4, p3/2, 3, p3/6, 0       ; ADSR ENVELOPE FOR I
kmodr     linseg    1, p3/10, .3, p3*0.8, 1.7, p3/10, 1
a1        =         kmodi*(kmodr + 1/kmodr)/2
a1ndx     =         abs(a1*2/20)                                ; A1*2 IS ARGUMENT NORMALIZED FROM 0-1.
a2        =         kmodi*(kmodr - 1/kmodr)/2
a3        tablei    a1ndx, 3, 1                                 ; LOOK UP TABLE IS IN F3, NORMALIZED INDEX.
ao1       oscil     a1, im, 2                                   ; COSINE
a4        =         exp(-0.5*a3+ao1)
ao2       oscil     a2*im, im, 2                                ; COSINE
aout      oscil     .256*kadsr*a4, ao2+ic, 1                    ; FINAL OUTPUT
          outall    aout
          endin

          instr     3                                           ; CHOWNING FM
ipch      =         cpspch(p5)
kadsr     linseg    0, p3/6, 1.0, p3/6, 0.75, p3/2, 0.70, p3/6, 0 ; ADSR envelope
kmodi     linseg    0, p3/6, 5, p3/6, 4, p3/2, 3, p3/6, 0

aout      foscil    .256*kadsr, ipch, 1, 1, kmodi, 1
          outall    aout
          endin

          instr     4                                           ; VARIANT OF CHOWNING FM
ipch      =         cpspch(p5)
im        =         ipch
ic        =         ipch
kadsr     linseg    0, p3/6, 1.0, p3/6, 0.75, p3/2, 0.70, p3/6, 0 ; ADSR envelope
kmodi     linseg    0, p3/6, 5, p3/6, 4, p3/2, 3, p3/6, 0       ; ADSR envelope for I
am        oscili    kmodi, im, 2
aout      oscili    .256*kadsr, am+ic, 1
          outall    aout
          endin
</CsInstruments>
<CsScore>
; THE SINE WAVE FUNCTION TABLE
f 1 0 8192 10 1
; THE COSINE WAVE FUNCTION TABLE
f 2 0 8192 11 1
; THE STORED LOOK UP TABLE IN GEN12
f 3 0 8192 -12 20.0
; A PENTATONIC SCALE, FIRST WITH FM
i 3 0   .5 0 8.01
i 3 .5  .  . 8.03
i 3 1.0 .  . 8.06
i 3 1.5 .  . 8.08
i 3 2.0 .  . 8.10
; NEXT WITH ALGORITHM USING J(X).
i 1    2.5  .5        0     8.01
i 1    3.0  .         .     8.03
i 1    3.5  .         .     8.06
i 1    4.0  .         .     8.08
i 1    4.5  .         .     8.10
; NEXT WITH ALGORITHM USING I(X).
i 2    5.0  .5        0     8.01
i 2    5.5  .         .     8.03
i 2    6.0  .         .     8.06
i 2    6.5  .         .     8.08
i 2    7.0  .         .     8.10
e
</CsScore>
</CsoundSynthesizer>
