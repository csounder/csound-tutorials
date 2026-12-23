<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2003.csd: One Impulse
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2003              ; SINGLE IMPULSE
; READ THE TABLE ONCE, AT 1 POINT PER SAMPLE, AND THEN STOP
a1        linseg    sr/8, 7/sr, sr/8, 1/sr, 0, 1, 0
a2        oscil     .98, a1, 1        ; SCALE THE AMPLITUDE SO YOU CAN HEAR IT
          outall    a2
          display   a2, p3            ; DISPLAY THE IMPULSE
          dispfft   a2, p3, 4096, 0, 1 ; DISPLAY ITS SPECTRUM
          endin
</CsInstruments>
<CsScore>
f1   0  8     2 0 1 0 0 0 0 0 0 ; an impulse in the second position

; ins   strt  dur
i 2003  0     .2
</CsScore>
</CsoundSynthesizer>
