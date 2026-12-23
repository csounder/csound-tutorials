<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1702.csd: Four Beeps a Second from an Oscillator
; Russell Pinkston. From The Csound Book, chapter 17. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1702
kgate     oscil     p4, 4, 2                  ; ifn 2 HAS LINEAR ENVELOPE SHAPE; AMP=p4
asig      oscili    kgate, 1000, 1            ; MAKE A 1 KHz BEEP TONE, USING FUNCTION 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                 ; sine
f2   0  512   7 0 41 1 266 1 205 0 ; linear envelope shape

; ins   strt  dur  amp
i 1702  0     4    0.6
</CsScore>
</CsoundSynthesizer>
