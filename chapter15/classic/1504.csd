<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1504.csd: An Analog Filter Sweep
; Per Byrne Villez. From The Csound Book, chapter 15. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CREATED  BY PER BYRNE VILLEZ 1997  HBYRNE@PAVILION.CO.UK

          instr     1504
ktwist    expseg    36, p3*.1, 1.1, p3*.3, 1.3, p3*.6, 36.3 ; FORMANT FREQ SLIDE
ktwist2   expseg    36.3, p3*.1, 1.3, p3*.3, 1.1, p3*.6, 36 ; FORMANT FREQ SLIDE

a1        fof       .75, p4, ktwist, 0, 0, .003, .02, .005, 50, 1, 19, p3, 0, 1
a2        fof       .75, p4*1.02, ktwist2, 0, 0, .003, .02, .005, 50, 2, 19, p3, 0, 1

          outch     1, a1, 2, a2                    ; OUTPUT SIGNALS a1 LEFT, a2 RIGHT

          endin
</CsInstruments>
<CsScore>
f1   0  32768 1 "analog.aif" 0 0 0     ; one cycle of an analog synthesizer
f2   0  32768 1 "analog.aif" 0.001 0 0 ; the same sample from a different starting point
f19  0  1024  19 .5 .5 270 .5          ; the rise and decay of a grain

; ins   strt  dur  freq
i 1504  0     20   75.5
</CsScore>
</CsoundSynthesizer>
