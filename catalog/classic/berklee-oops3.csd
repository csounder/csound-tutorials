<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-oops3.csd: Oops
; Friendenreich. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        linseg    0, p3*.4, 1000, p3*.3, 800, p3*.1, 700, p3*.2, 0
k2        expseg    p4, p3*.4, p5, p3*.6, p6
k3        linseg    0, p3*.1, 1000, p3*.3, 500, p3*.4, 900, p3*.2, 0
k4        expseg    p4, p3*.6, p5, p3*.4, p6
a1        oscil     k1, k2, 1
a2        oscil     k3, k4/220, 2
a3        delayr    .001, 1
          delayw    a1
a4        reverb    a1+a2+a3, 4.5
          outs      (a1+a2/100+a3/1000+a4/100)/13107, (a1+a4/1000)/13107
          endin

          instr     2
k1        linseg    0, p3*.4, 100, p3*.3, 80, p3*.1, 70, p3*.2, 0
k2        expseg    p4, p3*.4, p5, p3*.6, p6
k3        linseg    0, p3*.1, 100, p3*.3, 50, p3*.4, 90, p3*.2, 0
k4        expseg    p4, p3*.6, p5, p3*.4, p6
a1        oscil     k1, k2, 1
a2        oscil     k3, k4/220, 2
a3        delayr    .001, 1
          delayw    a1
a4        reverb    a1+a2+a3, 4.5
          outs      (a1+a2/100+a3/1000+a4/100)/13107, (a1+a4/1000)/13107
          endin

          instr     3
k1        linseg    0, p3*.4, 10000, p3*.3, 8000, p3*.1, 7000, p3*.2, 0
k2        expseg    p4, p3*.4, p5, p3*.6, p6
k3        linseg    0, p3*.1, 10000, p3*.3, 5000, p3*.4, 9000, p3*.2, 0
k4        expseg    p4, p3*.6, p5, p3*.4, p6
a1        oscil     k1, k2, 1
a2        oscil     k3, k4/220, 2
a3        delayr    .001, 1
          delayw    a1
a4        reverb    a1+a2+a3, 4.5
          outs      (a1+a2/100+a3/1000+a4/100)/13107, (a1+a4/1000)/13107
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 .5 .8 .22 .578 .66 .345 .9 .89 .89  ; USE GEN10 TO COMPUTE A SINE WAVE
f 2 0 512 10 1

; P4=START FREQ
; P5=MAX FREQ
; P6=END FREQ

;  inst  srt  dur
i 1 0   8 440   880   440
i 1 +   . <     <     <
i 1 +   . <     <     <
i 1 +   . 10000 20000 5000
i 2 .5  8 10000 20000 5000
i 2 +   . <     <     <
i 2 +   . <     <     <
i 2 +   . 20000 10000 20000
i 3 3.1 8 20000 10000 20000
i 3 +   . <     <     <
i 3 +   . <     <     <
i 3 +   . 440   880   440

e
</CsScore>
</CsoundSynthesizer>
