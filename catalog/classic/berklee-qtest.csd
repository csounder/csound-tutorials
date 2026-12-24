<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-qtest.csd: How Sharp Is the Filter?
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; f1 0 1 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428 0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461 0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777 0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276 0.020833 0.020408 0.02

; P3           =         DURATION
; P4           =         NOISE AMPLITUDE
; P5           =         PITCH CLASS
; P6           =         FILTER CUTOFF

          instr     1

inote     =         cpspch(p5)

klinseg   linseg    0, .1, p4, 1.9, p4

asaw1     oscili    klinseg * .6, inote, 1
apole1a   reson     asaw1, 0, p6, 1
apole2a   reson     apole1a, 0, p6, 1

kbright   oscil     150, 3, 2

asaw2     oscili    klinseg, inote * .996, 1
apole1b   reson     asaw2, 0, p6 + (150 - kbright), 1
apole2b   reson     apole1b, 0, p6 + (150 - kbright), 1
apanb     oscili    .5, 3.5, 2
apanboff  =         apanb + .5

asaw3     oscili    klinseg, inote * 1.004, 1
apole1c   reson     asaw3, 0, p6 + (150 - kbright), 1
apole2c   reson     apole1c, 0, p6 + (150 - kbright), 1
apanc     oscili    .5, 3.38, 2, -.707106
apancoff  =         apanc + .5

          outs      (apole2b * apanboff) + apole2a, (apole2c * apancoff) + apole2a
          endin
</CsInstruments>
<CsScore>
; QTEST.SCO

; P3 = DURATION
; P4 = NOISE AMPLITUDE
; P5 = PITCH CLASS
; P6 = FILTER CUTOFF

f 1 0 32768 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428
    0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461
    0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777
    0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276
    0.020833 0.020408 0.02
f 2 0 32768 10 1

i 1 0 4 .61 7 1000
e
</CsScore>
</CsoundSynthesizer>
