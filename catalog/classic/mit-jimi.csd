<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-jimi.csd: Jimi
; Anonymous MIT student. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; JIMI            WaveShaping Electric Guitar Instrument
; Coded by an Anonymous MIT Graduate Student
; Music and Cognition Group, MIT Media Lab

          instr     1
k1        envlpx    .45, .01, p3, .03, 1, -.2, .01
a1        oscil     k1, cpspch(p5), 2
a2        tablei    a1, 3, 1, .5
          outall    a2/5851
          endin
</CsInstruments>
<CsScore>
;  JIMI            Score for WaveShaping Electric Guitar Instrument
f 1 0 17 7 0 17 1
f 2 0 1024 9 1 1 0 2 .4 0 .1 0 4 .1 0
f 3 0 1024 -9 1 5000 0 3 0 5 1000 0 7 500 0
;  JIMI          p4      p5   - Purple Haze 
;                empty   pch
t 0 180
i 1 0  1 0 8.07
i 1 1  1 0 8.10
i 1 2  1 0 9.03
i 1 3  5 0 8.05
i 1 8  1 0 8.03
i 1 9  1 0 7.11
i 1 10 1 0 8.00
i 1 11 5 0 8.00
</CsScore>
</CsoundSynthesizer>
