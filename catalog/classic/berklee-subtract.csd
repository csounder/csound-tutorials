<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-subtract.csd: Plain Subtraction
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asaw      oscili    .244, p4, 1
ksweep    expseg    20, .070, 22050, .3, 2000, 3, 200, 2, 100
afilt     reson     asaw, 0, ksweep, 1
apole     reson     afilt, 0, ksweep, 1
          outall    apole
          endin
</CsInstruments>
<CsScore>
; subtract.sco

f 1 0 32768 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428
    0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461
    0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777
    0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276
    0.020833 0.020408 0.02
i 1 0 5.37 100.3
i 1 0 5.37 100.1
i 1 0 5.37 99.9
i 1 0 5.37 99.7
f 0 5.5
s
i 1 0 5.37 440.3
i 1 0 5.37 440.1
i 1 0 5.37 439.9
i 1 0 5.37 439.7
f 0 5.5
s
i 1 0 5.37 220.4
i 1 0 5.37 220.2
i 1 0 5.37 219.8
i 1 0 5.37 219.6
e
</CsScore>
</CsoundSynthesizer>
