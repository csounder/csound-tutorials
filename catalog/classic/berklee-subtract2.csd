<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-subtract2.csd: Subtraction with Pan
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; subtract2.orc

          instr     1

; P4 PITCH CLASS
; P5 AMPLITUDE
; P6 MAXIMUM CUTOFF FREQUENCY (START OF SOUND)
; P7 ENDING CUTOFF FREQENCY (END OF SOUND)
; P8 PAN LOCATION,  0 = LEFT, .5 = CENTER, 1 = RIGHT

inote     =         cpspch(p4)
iamp      =         p5 / 5
imaxcut   =         p6 / 22050
ipan      =         p8

; amp       pitch class         func. number
asaw1     oscili    iamp, inote, 1
asaw2     oscili    iamp, inote * 0.99, 1
asaw3     oscili    iamp, inote * 0.995, 1
asaw4     oscili    iamp, inote * 1.005, 1
asaw5     oscili    iamp, inote * 1.001, 1

amix      =         asaw1 + asaw2 + asaw3 + asaw4 + asaw5

ksweep    expseg    20, .1, 22050 * imaxcut, .16, 2000 * imaxcut, (p3 - .26) *.7, 200, (p3 - .26) *.3, p7
afilt     reson     amix, 0, ksweep, 1
apole     reson     afilt, 0, ksweep, 1

          outs      apole * (1 - ipan), apole * ipan
          endin
</CsInstruments>
<CsScore>
; SUBTRACT2.SCO
; P4 PITCH CLASS
; P5 AMPLITUDE
; P6 maximum cutoff frequency (start of sound)
; P7 ending cutoff freqency (end of sound)
; P8 pan location, 0 = left, .5 = center, 1 = right

f 1 0 32768 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428
    0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461
    0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777
    0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276
    0.020833 0.020408 0.02

i 1 0 3 7 .977 22050 100 0
i 1 3 3 7 .977 22050 100 .5
i 1 6 3 7 .977 22050 100 1
e
</CsScore>
</CsoundSynthesizer>
