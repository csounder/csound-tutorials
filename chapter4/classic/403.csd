<CsoundSynthesizer>
<CsOptions>
-odac -Fmidi401.mid
</CsOptions>
<CsInstruments>
; 403.csd: Simple Optimized MIDI
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

massign   1, 403                   ; MIDI CHANNEL 1 PLAYS THIS INSTRUMENT

          instr     403                      ; SIMPLE OPTIMIZED MIDI
k1        midictrl  1                        ; READ THE CONTROLLER
k2        =         127/k1                   ; FUSE THE TWO DIVISIONS INTO ONE
a1        oscil     .3, 440*k2, 1            ; NOW USE IT
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1      ; sine
f0   16                ; wait for the MIDI file to finish
</CsScore>
</CsoundSynthesizer>
