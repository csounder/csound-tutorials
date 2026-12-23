<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2004.csd: A Pitched Pulse Train
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2004              ; PITCHED PULSE TRAIN
iharm     =         int(sr/(p4 > p5 ? p4 : p5)/2)-1 ; MAX HARM W/O ALIAS
a1        linseg    0, .05, .9, p3-.1, .9, .05, 0, 1, 0
afreq     expon     p4, p3, p5
a2        buzz      1, afreq, iharm, 1, -1
          outall    a1*a2
          endin
</CsInstruments>
<CsScore>
f1   0  16384 10 1 ; sine

; ins   strt  dur  from  to
i 2004  0     6    10    20
i 2004  6     6    20    40
i 2004  12    6    40    80
i 2004  18    6    80    160
i 2004  24    6    160   320
i 2004  30    6    320   640
</CsScore>
</CsoundSynthesizer>
