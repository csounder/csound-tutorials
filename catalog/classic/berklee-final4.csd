<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-final4.csd: Final Project for Four Instruments
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

; p4 PITCH CLASS
; p5 AMPLITUDE
; p6 ATTACK TIME (FOR CARRIER AND MODULATOR)
; p7 DECAY TIME (FOR CARRIER AMPLITUDE ONLY)

inote     =         cpspch(p4)                         ; CONVERTS CYCLES PER SECOND INTO PITCH CLASS
iamp      =         p5/5                               ; FM SEGMENT AMPLITUDE CONTROL

kenv      linen     iamp, p6, p3, p7                   ; FM CARRIER ENVELOPE
kenv2     linseg    0, p6, 4, .2, 2.3, p3 - (.2 + p6), 0 ; FM MODULATION INDEX ENVELOPE

afm       foscili   kenv, inote, 1, 7, kenv2, 1        ; THIS BANK OF foscili's
afm2      foscili   kenv, inote*1.001, 1, 7, kenv2, 1  ; ARE DETUNED WITH ONE ANOTHER TO
afm3      foscili   kenv, inote*1.004, 1, 7, kenv2, 1  ; TO ADD SOME "WARMTH" TO THE SOUND
afm4      foscili   kenv, inote*.997, 1, 7, kenv2, 1
afm5      foscili   kenv, inote*.996, 1, 7, kenv2, 1

kpanctrl1 oscili    .5, .5, 1, .707106                 ; OSCILI'S USED AS LFO'S TO CONTROL
kpanoff1  =         kpanctrl1 + .5                     ; PANNING OVER TWO CHANNELS
kpanctrl2 oscili    .5, 1.5, 1, .707106
kpanoff2  =         kpanctrl2 + .5
kpanctrl3 oscili    .5, .5, 1, -.707106
kpanoff3  =         kpanctrl3 + .5
kpanctrl4 oscili    .5, 1.5, 1, -.707106
kpanoff4  =         kpanctrl4 + .5

afmpanl   =         (afm2 * (1 - kpanoff1)) + (afm5 * (1 - kpanoff3)) + (afm3 * (1 - kpanoff2)) + (afm4 * (1 - kpanoff4)) + afm
afmpanr   =         (afm2 * kpanoff1) + (afm5 * kpanoff3) + (afm3 * kpanoff2) + (afm4 * kpanoff4) + afm
amixl     =         afmpanl
amixr     =         afmpanr

          outs      amixl, amixr                       ; SEND IT OUT!
          endin                                        ; THANK GOODNESS THAT'S OVER WITH :-)

          instr     2

; p4 PITCH CLASS
; p5 AMPLITUDE
; p6 MAXIMUM CUTOFF FREQUENCY (START OF SOUND)
; p7 ENDING CUTOFF FREQENCY (END OF SOUND)
; p8 PAN LOCATION,  0 = LEFT, .5 = CENTER, 1 = RIGHT

inote     =         cpspch(p4)
iamp      =         p5 / 5
imaxcut   =         p6 / 22050
ipan      =         p8

; AMP       PITCH CLASS    FUNC. NUMBER
asaw1     oscili    iamp, inote, 2
asaw2     oscili    iamp, inote * 0.99, 2
asaw3     oscili    iamp, inote * 0.995, 2
asaw4     oscili    iamp, inote * 1.005, 2
asaw5     oscili    iamp, inote * 1.001, 2

amix      =         asaw1 + asaw2 + asaw3 + asaw4 + asaw5

ksweep    expseg    20, .1, 22050 * imaxcut, .16, 2000 * imaxcut, (p3 - .26) *.7, 200, (p3 - .26) *.3, p7
afilt     reson     amix, 0, ksweep, 1
apole     reson     afilt, 0, ksweep, 1

          outs      apole * (1 - ipan), apole * ipan
          endin

; stnoise2.orc
          instr     3

; p4 AMPLITUDE

anoise    randi     p4 * .667, 22000
kenv      linseg    20000, .5, 60, p3 - 2.5, 1700, 2, 1000
afilt     reson     anoise, 0, kenv, 2
anoise2   randi     p4, 22000
afilt2    reson     anoise2, 0, 60, 2
kpan      linseg    1, .5, 0, p3 - 2.5, .5, .7, .35, .7, .65, .6, .5

aleft     =         (afilt * kpan) + (afilt2 * (1 - kpan))
aright    =         (afilt * (1 - kpan)) + (afilt2 * kpan)

kamp      linseg    1, p3 - 2, 1, 2, 0

          outs      (aleft * kamp) * .46, (aright * kamp) * .46
          endin

; LOW END SUPPORT
          instr     4

inote     =         cpspch(p4)
; p5      =         AMPLITUDE
; p6      =         ATTACK
; p7      =         DECAY

kenv      linen     p5, p6, p3, p7

; AMP       PITCH CLASS         FUNC. NUMBER
abass     oscili    kenv, inote, 3

          outs      abass, abass

          endin
</CsInstruments>
<CsScore>
; midterm4.sco

f 1 0 32768 10 1
f 2 0 32768 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428
    0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461
    0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777
    0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276
    0.020833 0.020408 0.02
f 3 0 32768 10 1

; instr 1 parameters
; p4 pitch class
; p5 amplitude
; p6 attack time (for carrier and modulator)
; p7 decay time (for carrier amplitude only)
; .4 is the standard time I have been using for atk & dcy

; instr 2 parameters
; p4 pitch class
; p5 amplitude
; p6 maximum cutoff frequency (start of sound)
; p7 ending cutoff freqency (end of sound)
; p8 pan location, 0 = left, .5 = center, 1 = right

; instr 4 parameters

; p4 = cpspch
; p5 = amplitude
; p6 = attack
; p7 = decay

;   p2    p3  p4   p5    p6    p7  p8
i 1 0     7   5    .305  .4    .4
i 4 0     7   5    .381  .8    .8
i 1 6     7   5.03 .305  .4    .4
i 4 6     7   5.03 .381  .8    .8
i 1 12    16  4.09 .305  .4    .8
i 4 12    16  4.09 .381  .8    6
i 1 19    7   7.09 .153  .4    .4
i 1 19    7   9.04 .122  .4    .4
i 1 19    14  9.09 .107  .4    .4
i 1 28    5.5 9.07 .183  .4    .4
i 1 30    3.5 9.02 .183  .4    .4
i 1 32    5   9.0  .183  .4    .4
i 1 32    5   9.03 .183  .4    .4
i 1 36    12  5    .305  .4    .4
i 1 36    12  6    .305  .4    .4
i 1 36    12  6.07 .305  .4    .4
i 2 46    24  5    .61   22050 40  .5
i 2 49    3   8.06 .305  2000  300 1
i 2 50.5  3   7.10 .305  2000  200 0
i 1 52.5  6   9.06 .0916 2     2
i 1 55.5  6   8.10 .275  2     2
i 2 56.5  3   8.06 .305  2000  400 1
i 2 56.65 3   7.10 .305  2000  300 0
i 2 56.8  3   8.09 .458  2000  500 1
i 2 56.95 3   8.09 .671  3300  570 0
i 2 57.1  3   8.09 .916  4500  650 1
i 3 60    6   .458
i 1 65    10  8    .061  4     1.5
i 1 65    10  7    .061  4     1.5
e
</CsScore>
</CsoundSynthesizer>
