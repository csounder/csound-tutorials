<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-tamburatwist.csd: Tambura Twist
; Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1   ; INSTRUMENT NUMBER

; CONTROL  ENVELOPE  WHICH GRADUALLY  MODIFIES  THE FORMANT FREQUENCY
ktwist    linseg    1, p3*.7, 1.2, p3*.2, 1.1, p3*.1, 1

; SEE CSOUND MANUAL FOR ARGUMENT  LIST MEANING AND ORDER
a1        fof       1.05, p4, ktwist, 0, 0, .003, .02, .005, 20, 1, 19, p3, 0, 1

          outall    a1  ; OUTPUT SIGNAL a1

          endin         ; END OF INSTRUMENT
</CsInstruments>
<CsScore>
; CREATED BY:PER BYRNE VILLEZ
; SCORE INITIALIZATION
; See fof/sample a primer or csound manual

f 1 0 32768 1 "santur1.aiff" 0 0 0
f 19 0 1024 19 .5 .5 270 .5

; score
;    start p3   p4

i 1 0 8 155
</CsScore>
</CsoundSynthesizer>
