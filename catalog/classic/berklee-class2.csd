<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-class2.csd: Class 2: Detuned Copies
; Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ifunc     =         p8                  ; DIFFERENT FTABLES
k1        linen     p4, p6, p3, p7      ; AMP ENVELOPE
a3        oscili    k1, p5*.998, ifunc  ; DETUNED COPIES FOR CHORUS
a2        oscili    k1, p5*1.02, ifunc
a1        oscili    k1, p5, ifunc
asig      =         a1+a2+a3            ; SUM OF ALL OSCILILATORS

          outall    asig
          endin

; THIS EXAMPLE CONTINUES FROM "CLASS 1 ORC" USING SLIGHTLY DETUNED
; COPIES OF WAVEFORMS TO CREATE A CHORUSING EFFECT.
</CsInstruments>
<CsScore>
; Class1.sco
f 1 0 4096 10 1 .5 .3 .25 .2 .167 .14 .125 .111  ; USE GEN10 TO COMPUTE A SAWTOOTH WAVE
f 2 0 4096 10 1 .1 .25  ; USE GEN10 TO COMPUTE AN AUGMENTED SINE WAVE

;  instrument   start   duration    amp(p4)    freq(p5)    attack(p6)    release(p7)   waveform(f)
i 1 0 9 .076  440   1   .1 1
i 1 2 7 .0887 523.2 .5  .1 2
i 1 3 6 .101  329.6 .25 .1 2
i 1 5 4 .101  98    .5  .1 2
e  ; INDICATES END OF SCORE
</CsScore>
</CsoundSynthesizer>
