<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-521.csd: Noise Band That Rises and Widens
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FIG 5.21.orc

          instr     1
i1        =         1/p3
a1        rand      p5
k1        oscil     1., i1, 4
k1        =         k1*p4
k2        oscil     1.9, i1, 1
k2        =         (k2+.1)*k1
a1        reson     a1, k1, k2, 2, 0
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 7 0 512 1
f 4 0 512 5 1 512 3
f 2 0 512 9 .5 1 0
i 1 0.000 10.000 880 .397
</CsScore>
</CsoundSynthesizer>
