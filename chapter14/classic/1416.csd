<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1416.csd: FOG that Disintegrates
; Michael Clarke. From The Csound Book, chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1416                 ; SAMPLE-BASED FOG THAT "DISINTEGRATES"
a4        linseg    100, p3*.7, 5, p3*.3, 5
a3        linseg    0, p3*.01, 1, p3*.9, 1, p3*.09, 0 ; SIMPLE ENVELOPE
i1        =         sr/ftlen(1)          ; SPEED FACTOR (RELATIVE TO SR AND TABLE LENGTH)
a2        phasor    i1                   ; PHASE INPUT FOR SPEED
;                   AMP, DENS, PITCH, SPEED, OCT, BAND, RIS, DUR, DEC, OLAPS, FNA, FNB, TOTDUR, PHS, TMODE
a1        fog       .45, a4, 1, a2, 0, 0, .01, .02, .01, 2, 1, 2, p3, 0, 1
          outall    a1*a3
          endin
</CsInstruments>
<CsScore>
f1   0  131072 1 "basmrmba.aif" 0 4 1 ; a bass marimba phrase
f2   0  1024  19 .5 .5 270 .5        ; the rise and decay of a grain

; ins   strt  dur
i 1416  0     9
</CsScore>
</CsoundSynthesizer>
