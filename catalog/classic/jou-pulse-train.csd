<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-pulse-train.csd: Workbench: a Pulse Train
; Jim Hearon. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                               ; pitched pulse train
iharm     =         int(48000/(p4>p5 ? p4 : p5)/2)-1  ; max harm w/o alias
a1        linseg    0, 0.05, .916, p3-0.1, .916, 0.05, 0, 1, 0
afreq     expon     p4, p3, p5
a2        buzz      1, afreq, iharm, 1, -1
          outall    a1*a2
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

i 1 0 2 1 1
s
i 1 0 6 10 20
e
</CsScore>
</CsoundSynthesizer>
