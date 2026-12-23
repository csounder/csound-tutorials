<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3002.csd: Sample and Hold
; Kim Cascone. From The Csound Book, CD-ROM chapter 30. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

garvbsig  init      0                 ; TO THE REVERB

          instr     4                 ; SAMPLE AND HOLD
krt       =         p6                ; THIS IS THE FRQ OF THE RANDH OUTPUT & CLK OSC
isd       =         p4                ; P4 HOLDS THE VALUE OF THE SEED OF RANDH UG
krn       randh     1000,krt,isd      ; NOISE INPUT TO S&H
kclk      oscil     100,krt,14        ; KCLK CLOCKS THE S&H -- F14 IS A DUTY CYCLE WAVE
ksh       samphold  krn, kclk
a2        oscil     600/4096, ksh,11 ; SINE OSC CONTROLLED BY S&H
a3        oscil     a2,1/p3,10        ; F10=ADSR -- A3 IS THE OUTPUT
kpan      oscil     1,.04,17
asig1     =         a3*kpan
asig2     =         a3*(1-kpan)
          outch     1, asig1, 2, asig2
garvbsig  =         garvbsig+(a3*.2)
          endin

          instr     99                ; GLOBAL REVERB
a1        reverb2   garvbsig, p4, p5
          outch     1, a1, 2, a1
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f10  0  512   7 0 50 1 50 .5 300 .5 112 0    ; ADSR
f11  0  2048  10 1                           ; SINE
f14  0  512   7 1 17 1 0 0 495               ; PULSE FOR THE S&H CLOCK
f17  0  1024  7 .5 256 1 256 .5 256 0 256 .5 ; TRIANGLE WITH OFFSET

; ins  strt  dur  seed   x    clock
i 4    0     3    0.3    2.5  7
i 4    4     5    0.456  9    8.5
i 4    10    6    0.334  7    10
i 4    17    10   0.625  2    7
; ins  strt  dur  time  hfdiff
i 99   0     31   6     .2
</CsScore>
</CsoundSynthesizer>
