<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1414.csd: FOG, a Basic Instrument
; Michael Clarke. From The Csound Book, chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1414                 ; BASIC FOG
a3        linseg    0, p3*.01, 1, p3*.9, 1, p3*.09, 0
i1        =         sr/ftlen(1)          ; SPEED FACTOR (RELATIVE TO SR AND TABLE LENGTH)
a2        phasor    i1*p5                ; PHASE INPUT FOR SPEED
;                   AMP, DENS, PITCH, SPEED, OCT, BAND, RIS, DUR, DEC, OLAPS, FNA, FNB, TOTDUR, PHS, TMODE
a1        fog       .45, 100, p4, a2, 0, 0, .01, .02, .01, 2, 1, 2, p3, 0, 1
          outall    a1*a3
          endin
</CsInstruments>
<CsScore>
f1   0  131072 1 "basmrmba.aif" 0 4 1 ; a bass marimba phrase
f2   0  1024  19 .5 .5 270 .5        ; the rise and decay of a grain

; ins   strt  dur  pitch  speed
i 1414  0     3.2  1      1
</CsScore>
</CsoundSynthesizer>
