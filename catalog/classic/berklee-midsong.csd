<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-midsong.csd: Midsong
; Lorne Bregitzer. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; LORNE BREGITZER
; MIDTERM PROJECT
; MIDSONG.ORC

          instr     1                         ; BOUNCING SOUND
kenv      oscil     p4, 1/p3, 2               ; AMPLITUDE ENVELOPE
kx        expseg    .001, p3, 1               ; EXPON ENVELOPE
kx2       expseg    1, p3, .001
a1        oscil     kenv, (p6*kx)*(kx*p5), 1  ; SINE WAVE
a2        oscil     kenv, (p6*kx2)*(kx*p5), 1
a3        =         a1*a2
adel1     delay     a3, .2, 0
adel2     delay     a3, .1, 0
          outs      (a3+adel1)/32768, (a3+adel2)/32768
          endin

          instr     2                         ; PAD SOUND
kamp      oscil     p6, p7, 1
asig      oscil     p4+kamp, p5, 1
arev1     reverb    asig, 1
arev2     reverb    asig, 2
          outs      (asig+arev1)/32768, (asig+arev2)/32768
          endin

          instr     3                         ; WIERD SOUND
kenv      expon     .001, p3, p4
kvib      oscil     kenv, 5, 1
kamp      oscil     p4, 1/p3, 3
a1        oscil     kamp, kvib, 2
a2        oscil     kamp, p5/2, 1
a3        =         a1*a2
arev      reverb    a3, 2
          outs      arev/32768, a3/32768
          endin

          instr     4                         ; WIERD SOUND
kenv      expon     .001, p3, p4
kvib      oscil     kenv, 5, 1
kamp      oscil     p4, 1/p3, 3
a1        oscil     kamp, kvib, 2
a2        oscil     kamp, p5/2, 1
a3        =         a1*a2
arev      reverb    a3, 2
          outs      a3/32768, arev/32768
          endin
</CsInstruments>
<CsScore>
; MIDSONG.SCO
f 1 0 4096 10 1  ; LORNE BREGITZER
f 2 0 512 7 0 10 1 12 .5 190 .6 290 .7 10 0  ; MIDTERM PROJECT
f 3 0 1024 7 0 28 1 30 .6 260 .5 330 .45 400 0

; BOUNCING SOUND
;  inst    st   dur  amp       hzc   phz pam
i 1 10 8 45 880  440
i 1 25 8 55 1320 880
i 1 45 8 80 1320 880
i 1 50 8 80 880  440

; PAD SOUND
; inst st dur amp  hzc ampmad rate
i 2    0  60  1200 220 2000   1

; WIERD SOUND RIGHT
; inst st dur amp hzc
i 3    45 7   100 440
i 3    20 8   100 880
i 3    35 7   100 1760
i 3    7  8   100 880

; WIERD SOUND RIGHT
; inst st dur amp hzc
i 4    30 8   100 880
i 4    47 7   100 440
i 4    50 8   50  1320
i 4    5  8   100 880
e
</CsScore>
</CsoundSynthesizer>
