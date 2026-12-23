<CsoundSynthesizer>
<CsOptions>
-odac -Fmidi401.mid
</CsOptions>
<CsInstruments>
; 402.csd: Simple (and Slow) MIDI, in Fewer Lines
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

massign   1, 402                   ; MIDI CHANNEL 1 PLAYS THIS INSTRUMENT

          instr     402                      ; SIMPLE (& SLOW) MIDI
k1        midictrl  1                        ; READ THE MIDI CONTROLLER AGAIN
a1        oscil     .3, 440*1/(k1/127), 1    ; SCALE, INVERT & USE IT
          outall    a1                       ; ... IN ONE LINE!
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1      ; sine
f0   16                ; wait for the MIDI file to finish
</CsScore>
</CsoundSynthesizer>
