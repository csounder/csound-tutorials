<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2602.csd: FFT Convolution
; R. Erik Spjut. From The Csound Book, chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2602              ; FFT CONVOLUTION
a1        soundin   "fox.aif"         ; SIGNAL A
a2        ftconv    a1, 1, 1024       ; SIGNAL B IS IN TABLE 1
          outall    a2*p4             ; P4 IS SCALING FACTOR
          endin
</CsInstruments>
<CsScore>
f1   0  0     -1 "eightPoint.aif" 0 0 0 ; signal b, eight samples long

; ins   strt  dur  scale
i 2602  0     2.9  .304
</CsScore>
</CsoundSynthesizer>
