<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-finaltest2.csd: One Long FM Gesture
; Yevgen Stupka. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2

k4        linseg    300, 10, 69, 7, 55
k3        line      p10, p3, p11
k2        oscil     p5, k3/p3, 2            ; p5= FREQ MOD DEPTH
k1        oscil     1, k3/p3, 4             ; p6= MOD FREQ
kpanL     linseg    0, p13, p15, p17, 0     ; p7= AUDIO FREQ
kpanR     linseg    0, p14, p16, p18, 0     ; p10= FROM HOWFAST?
a2        oscil     k2, k4, 1               ; p11= TO HOWFAST?
a1        oscil     kpanR * k1, a2 + p7, 1  ; p12=
a3        oscil     kpanL * (1 - k1), a2 + p7, 1
          outs      a1, a3
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 256 7 1 126 1 2 .2 126 .2 2 1
f 4 0 256 7 0 128 1 128 0

; p1                  p5

i 2 0 17 2100 300 552 420 552 69 120 60 . 3 3 .854 .854 7 7
e
</CsScore>
</CsoundSynthesizer>
