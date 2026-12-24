<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-fof-twist.csd: From a Rhythm to a Voice and Back
; Per Byrne Villez. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; 1504.ORC
; CREATED  BY PER BYRNE VILLEZ 1997

          instr     1504
ktwist    expseg    36, p3*.1, 1.1, p3*.3, 1.3, p3*.6, 36.3  ; FORMANT FREQ SLIDE
ktwist2   expseg    36.1, p3*.1, 1, p3*.3, 1, p3*.6, 36.2    ; FORMANT FREQ SLIDE

a1        fof       .534, p4, ktwist, 0, 0, .001, .02, .001, 50, 1, 19, p3, 0, 1
a2        fof       .534, p4*1.02, ktwist2, 0, 0, .001, .02, .001, 5, 2, 19, p3, 0, 1

          outs      a1, a2                                   ; OUTPUT SIGNALS a1 LEFT, a2 RIGHT

          endin
</CsInstruments>
<CsScore>
; 1504.SCO

; CREATED  BY PER BYRNE VILLEZ  1997

; SCORE INITIALIZATION

f 1 0 65536 1 "eisenberg phrazett.aif" 0 0 0

f 2 0 65536 1 "eisenberg phrazett.aif" 0 0 0

f 19 0 1024 19 .5 .5 270 .5

; SCORE

;     START P3   P4

i 1504 0 20 75.5
</CsScore>
</CsoundSynthesizer>
