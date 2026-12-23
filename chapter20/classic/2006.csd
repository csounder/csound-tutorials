<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2006.csd: The Impulse Response of a Filter
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2006              ; IMPULSE RESPONSE OF RESON FILTER
; READ THE TABLE ONCE, AT 1 POINT PER SAMPLE, AND THEN STOP
a1        linseg    sr/8, 7/sr, sr/8, 1/sr, 0, 1, 0
a2        oscil     1, a1, 1          ; GENERATE AN IMPULSE
a3        reson     a2, sr/10, sr/200 ; THE SYSTEM UNDER TEST
          outall    a3*.6
          display   a3, p3            ; DISPLAY THE IMPULSE RESPONSE
          dispfft   a3, p3, 4096, 0, 1 ; DISPLAY THE FREQUENCY RESPONSE
          endin
</CsInstruments>
<CsScore>
f1   0  8     2 0 1 0 0 0 0 0 0 ; an impulse in the second position

; 2^13 (8192) SAMPLES
; ins   strt  dur
i 2006  0     .185759637
</CsScore>
</CsoundSynthesizer>
