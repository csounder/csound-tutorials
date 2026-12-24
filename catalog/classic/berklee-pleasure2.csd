<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-pleasure2.csd: Pleasure, Second Layer
; Yevgen Stupka. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2

k4        line      p8, p3, p9
k3        line      p10, p3, p11
k2        oscil     p5, k3/p3, 2            ; p5= freq mod depth
k1        oscil     1, k3/p3, 4             ; p6= mod freq
kpanL     linseg    0, p13, p15, p17, 0     ; p7= audio freq
kpanR     linseg    0, p14, p16, p18, 0     ; p10= from howfast?
a2        oscil     k2, k4, 1               ; p11= to howfast?
a1        oscil     kpanR * k1, a2 + p7, 1  ; p12=
a3        oscil     kpanL * (1 - k1), a2 + p7, 1
          outs      a1/11299, a3/11299
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 256 7 1 126 1 2 .2 126 .2 2 1
f 4 0 256 7 0 128 1 128 0

; p1                  p5

i 2 0  14 . 100 220 111 333 40 20 . 4 6 10000 10000 10 8
i 2 10 12 . 80  552 420 552 69 60 . 3 3 8000  8000  7  7
e
</CsScore>
</CsoundSynthesizer>
