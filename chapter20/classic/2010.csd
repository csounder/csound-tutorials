<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2010.csd: An IIR Filter from Scratch
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2010              ; IIR FILTER EXAMPLE
          setksmps  1                 ; THE OUTPUT OF ONE SAMPLE IS NEEDED FOR THE NEXT
; READ THE TABLE ONCE, AT 1 POINT PER SAMPLE, AND THEN STOP
a1        linseg    sr/8, 7/sr, sr/8, 1/sr, 0, 1, 0
a2        oscil     1, a1, 1          ; GENERATE AN IMPULSE
aprev1    init      0                 ; INIT Y(N-1) TO 0
aprev2    init      0                 ; INIT Y(N-2) TO 0
; y(n) = a0x(n)-b1y(n-1)-b2y(n-2)
a3        =         1*a2-.5*aprev1-.5*aprev2
aprev2    =         aprev1
aprev1    =         a3
          outall    a3*.9
          display   a3, p3            ; DISPLAY THE IMPULSE RESPONSE
          dispfft   a3, p3, 4096, 0, 1 ; DISPLAY THE FREQUENCY RESPONSE
          endin
</CsInstruments>
<CsScore>
f1   0  8     2 0 1 0 0 0 0 0 0 ; an impulse in the second position

; 2^13 (8192) SAMPLES
; ins   strt  dur
i 2010  0     .185759637
</CsScore>
</CsoundSynthesizer>
