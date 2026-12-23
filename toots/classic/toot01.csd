<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot01.csd - Play One Note
; from An Instrument Design TOOTorial by Dr. Richard Boulanger
; CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr 1
a1        oscil     0.3, 440, 1              ; amp, freq, function table
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0    4096 10   1                        ; use GEN10 to compute a sine wave

;ins strt dur
i1   0    4                                  ; run "instr 1" from time 0 for 4 seconds

e                                            ; indicates the end of the score

</CsScore>
</CsoundSynthesizer>
