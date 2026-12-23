<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1508.csd: One Word, One Voice
; Per Byrne Villez. From The Csound Book, chapter 15. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CREATED  BY PER BYRNE VILLEZ  1997  HBYRNE@PAVILION.CO.UK

          instr     1508

; THICKNER  SECONDARY FUNDAMENTALS FOR a1
kfund1    linseg    p4, p3*.5, p4, p3*.5, p4
kfund2    linseg    p4, p3*.5, p4, p3*.5, p4  ; ditto for a2

; GRAIN AMPLITUDE ENVELOPES
kdur      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, 1
kdec      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, 1

; overall amplitude  envelope
kenv      =         .105

; CHANGE FORMANT  FREQUENCY OF a1
ktwist    linseg    1, p3*.4, 1.1, p3*.6, 1

; CHANGE  FORMANT  FREQUENCY OF a2
ktwist2   linseg    1.05, p3*.4, 1.14, p3*.6, 1.05

koct      linseg    0, p3*.9, 0, p3*.01, 2, p3*.09, 3 ; OCTIVIATION ENVELOPE

a1        fof       kenv, kfund1, ktwist, koct, 0, .003, kdur, kdec, 170, 1, 19, p3, 0, 1
a2        fof       kenv, kfund2, ktwist2, koct, 0, .003, kdur, kdec, 170, 2, 19, p3, 0, 1

          outch     1, a1, 2, a2

          endin
</CsInstruments>
<CsScore>
f1   0  65536 1 "orword.aif" 0.01 0 0 ; a boy says "or"
f2   0  65536 1 "orword.aif" 0 0 0    ; the same sample from a different starting point
f19  0  1024  19 .5 .5 270 .5         ; the rise and decay of a grain

; ins   strt  dur  freq
i 1508  0     10   149
</CsScore>
</CsoundSynthesizer>
