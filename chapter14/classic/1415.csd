<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1415.csd: FOG with a Changing Speed
; Michael Clarke. From The Csound Book, chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1415                 ; DYNAMIC SPEED CHANGE OF FOG PLAYBACK
a3        linseg    1, p3*.2, 1, p3*.4, 2, p3*.05, -1, p3*.35, -1 ; SPEED CHANGE
i1        =         sr/ftlen(1)          ; SPEED FACTOR (RELATIVE TO SR AND TABLE LENGTH)
a2        phasor    i1*a3                ; PHASE INPUT FOR SPEED
;                   AMP, DENS, PITCH, SPEED, OCT, BAND, RIS, DUR, DEC, OLAPS, FNA, FNB, TOTDUR, PHS, TMODE
a1        fog       .45, 100, 1, a2, 0, 0, .01, .02, .01, 2, 1, 2, p3, 0, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  131072 1 "basmrmba.aif" 0 4 1 ; a bass marimba phrase
f2   0  1024  19 .5 .5 270 .5        ; the rise and decay of a grain

; ins   strt  dur
i 1415  0     20
</CsScore>
</CsoundSynthesizer>
