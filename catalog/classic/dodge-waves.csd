<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-waves.csd: Comparing Waveforms
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; INSTRUMENT FOR THE WAVES

; p4            =         freq expressed in octave.point.decimal notation
; p5            =         amp

          instr     1
i1        =         cpsoct(p4)                   ; CONVERT OCT.NOTATION TO HZ
a1        oscili    p5, i1, 1                    ; USE OSCILI FOR CLEAN SOUND
aenv      linseg    0, p3/2, 1, p3/2, 0, .01, 0  ; TACK ON GUARD POINTS TO AVOID CLICKS
          outall    aenv*a1                      ; MULTIPLY AUDIO SIGNAL BY AMP ENVELOPE
          endin
</CsInstruments>
<CsScore>
; SCORE FOR THE WAVES

f 1 0 512 9 1 1 0

;   start dur freq amp
i 1 0     3.5 8.00 .305
i 1 .     .   7.99 .
i 1 .     .   8.01 .
i 1 3     4.2 7.51 .
i 1 .     .   7.50 .
i 1 .     .   7.49 .
e
</CsScore>
</CsoundSynthesizer>
