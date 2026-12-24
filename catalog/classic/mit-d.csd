<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-d.csd: Unison Opens to a Chord
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kamp      linen     .153, p3/2, p3, p3/2
k1        linseg    1, p3/2, .333, p3/2, .333
k2        linseg    1, p3/2, .666, p3/2, .666
a1        oscil     kamp, 440*k1, 1
a2        oscil     kamp, 440*k2, 1
a3        oscil     kamp, 440, 1
          outall    a1+a2+a3
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
