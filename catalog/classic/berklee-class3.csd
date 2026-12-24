<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-class3.csd: Class 3: Adding Vibrato
; Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ifunc     =         p8                                ; DIFFERENT FTABLES
irel      =         .01
idell     =         p3-(p11*p3)
isus      =         p3-(idell-irel)
k3        linseg    0, idell, p10, isus, 10, irel, 0  ; LINSEG INFO FOR VIBRATO
k2        oscil     k3, p9, 1                         ; VIBRATO OSCIL
k1        linen     p4, p6, p3, p7                    ; AMP ENVELOPE
a3        oscili    k1, p5*.999+k2, ifunc             ; DETUNED COPIES FOR CHORUS
a2        oscili    k1, p5*1.01+k2, ifunc
a1        oscili    k1, p5, ifunc
asig      =         a1+a2+a3                          ; SUM OF ALL OSCILILATORS

          outall    asig
          endin

; THIS EXAMPLE CONTINUES FROM "CLASS 2 ORC" INCORPORATING AN
; ADDITIONAL OSCIL AND LINSEG TO CREATE A VIBRATO.
</CsInstruments>
<CsScore>
; Class1.sco
f 1 0 4096 10 1  ; USE GEN10 TO COMPUTE A SINE WAVE
f 2 0 4096 10 1 .5 .3 .25 .2 .167 .14 .125 .111  ; USE GEN10 TO COMPUTE A SAWTOOTH WAVE
f 3 0 4096 10 1 .1 .25  ; USE GEN10 TO COMPUTE AN AUGMENTED SINE WAVE

;  instrument   start   duration    amp(p4)    freq(p5)    attack(p6)    release(p7)   waveform(p8)   vibrt(p9)   vibdpth(p10)   vibdel(11)
i 1 0 8  .0705 440   1   .3 2 15 30 .25
i 1 2 11 .0822 523.2 .5  .1 3 0  0  0
i 1 3 5  .094  329.6 .25 .3 3 0  0  0
i 1 5 8  .094  196   .5  .1 3 0  0  0
i 1 8 5  .0705 415.3 .75 .1 2 15 30 .25
i 1 8 5  .094  311.1 .25 .1 3 0  0  0
e  ; INDICATES END OF SCORE
</CsScore>
</CsoundSynthesizer>
