<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-proj3.csd: One Set of Pitches, Many Timbres
; Beth Leibowitz. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; BETH LEIBOWITZ MID-TERM PROJECT
; AN FM INSTRUMENT WITH TIME DEPENDENT INDEX OF MODULATION
; AND SCORE CONTROLLED FC/FM RATIO

          instr     1

ifc       =         p6*cpspch(p5)                  ; CARRIER FREQUENCY
ifm       =         p7*cpspch(p5)                  ; MODULATION FREQUENCY
kndx      envlpx    11, p3/2, p3, p3/2, 2, 1, .01  ; F2 IS STRAIGHT LINE
kamp      envlpx    .183, .1*p3, p3, .2*p3, 2, .8, .01
amod      oscil     kndx*ifm, ifm, 1               ; F1 IS SIMPLE SINE WAVE
asig      oscil     kamp, ifc+amod, 1
asigo     tone      asig, 9000                     ; I DON'T WANT FOLDOVER AS AN ADDED FACTOR.
          outall    asigo
          endin
</CsInstruments>
<CsScore>
; BETH LEIBOWITZ
; Mid-term project -- the score for my fm instrument
; A SINGLE SET OF PITCHES, MANY TIMBRES

f 1 0 256 10 1
f 2 0 257 7 0 256 1

i 1 0  7 0 7.07 1 1
i 1 6  . . .    1 2
i 1 12 . . .    1 3
i 1 18 . . .    2 3
i 1 24 . . .    2 5
i 1 30 . . .    4 5
i 1 36 . . .    4 7
i 1 42 . . .    5 7
i 1 +  . . .    6 7
i 1 .  . . .    6 1
i 1 .  . . .    3 1
i 1 .  . . .    1 1

i 1 0  7 0 7.10 1 1
i 1 6  . . .    1 2
i 1 12 . . .    1 3
i 1 18 . . .    2 3
i 1 24 . . .    2 5
i 1 30 . . .    4 5
i 1 36 . . .    4 7
i 1 42 . . .    5 7
i 1 +  . . .    6 7
i 1 .  . . .    6 1
i 1 .  . . .    3 1
i 1 .  . . .    1 1

i 1 0  7 0 7.02 1 1
i 1 6  . . .    1 2
i 1 12 . . .    1 3
i 1 18 . . .    2 3
i 1 24 . . .    2 5
i 1 30 . . .    4 5
i 1 36 . . .    4 7
i 1 42 . . .    5 7
i 1 +  . . .    6 7
i 1 .  . . .    6 1
i 1 .  . . .    3 1
i 1 .  . . .    1 1
e
</CsScore>
</CsoundSynthesizer>
