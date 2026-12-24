<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-midterm4.csd: Midterm: FM on the Move
; Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

; P4 PITCH CLASS
; P5 AMPLITUDE
; P6 ATTACK TIME (FOR CARRIER AND MODULATOR)
; P7 DECAY TIME (FOR CARRIER AMPLITUDE ONLY)

inote     =         cpspch(p4)                         ; CONVERTS CYCLES PER SECOND INTO PITCH CLASS
iamp      =         p5/5                               ; FM SEGMENT AMPLITUDE CONTROL

kenv      linen     iamp, p6, p3, p7                   ; FM CARRIER ENVELOPE
kenv2     linseg    0, p6, 4, .2, 2.3, p3 - (.2 + p6), 0 ; FM MODULATION INDEX ENVELOPE

afm       foscili   kenv, inote, 1, 7, kenv2, 1        ; THIS BANK OF FOSCILI'S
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
          endin                                        ; THAT GOODNESS THAT'S OVER WITH :-)
</CsInstruments>
<CsScore>
; midterm4.sco
f 1 0 32768 10 1

; P4 PITCH CLASS
; P5 AMPLITUDE
; P6 attack time (for carrier and modulator)
; P7 decay time (for carrier amplitude only)
; .4 is the standard time i have been using for atk & dcy

i 1 0  7   5    .305 .4 .4
i 1 6  7   5.03 .305 .4 .4
i 1 12 14  4.09 .305 .4 .4
i 1 19 7   7.09 .153 .4 .4
i 1 19 7   9.04 .122 .4 .4
i 1 19 14  9.09 .107 .4 .4
i 1 28 5.5 9.07 .183 .4 .4
i 1 30 3.5 9.02 .183 .4 .4
i 1 32 5   9.0  .183 .4 .4
i 1 32 5   9.03 .183 .4 .4
i 1 36 12  5    .305 .4 .4
i 1 36 12  6    .305 .4 .4
i 1 36 12  6.07 .305 .4 .4
e
</CsScore>
</CsoundSynthesizer>
