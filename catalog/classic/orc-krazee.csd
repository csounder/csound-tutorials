<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-krazee.csd: Krazee Toot
; Unknown author. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; toot 2.orc

          instr     2
k1        oscil     p4, p5, 1
k2        oscil     p4*k1, p5/k1, 1
k3        oscil     p4*k2, p5/k2, 1
k4        oscil     p4*(k2+k1), p5*(k1-k2), 1
a1        oscil     p4, p5+k4, 1

k5        oscil     p4, p5, 1
k6        oscil     p4*k5, p5/k5, 1
k7        oscil     p4*k6, p5/k6, 1
k8        oscil     p4*(k6+k5), p5*(k6-k5), 1
a2        oscil     p4, p5+k8, 1

          outs      a1/1092, a2/1092

          endin
</CsInstruments>
<CsScore>
; the author's score gave only start and duration; amplitude and pitch written for this library
f 1 0 4096 10 1
i 2 0  2 8   110
i 2 2  2 20  110
i 2 4  2 40  110
i 2 6  2 8   220
i 2 8  2 60  165
i 2 10 2 30  330
i 2 12 2 100 82.4
i 2 14 2 12  440
i 2 16 2 200 110
e
</CsScore>
</CsoundSynthesizer>
