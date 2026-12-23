<CsoundSynthesizer>
<CsOptions>
-odac -Fmidi401.mid
</CsOptions>
<CsInstruments>
; 401.csd: Simple (and Slow) MIDI
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

massign   1, 401                   ; MIDI CHANNEL 1 PLAYS THIS INSTRUMENT

          instr     401                      ; SIMPLE (& SLOW) MIDI
k1        midictrl  1                        ; READ A MIDI CONTROLLER
k2        =         k1/127                   ; SCALE IT ...
k3        =         1/k2                     ; INVERT IT ...
a1        oscil     .3, 440*k3, 1            ; AND USE IT
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1      ; sine
f0   16                ; wait for the MIDI file to finish
</CsScore>
</CsoundSynthesizer>
