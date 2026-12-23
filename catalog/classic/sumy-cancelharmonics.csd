<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; sumy-cancelharmonics.csd: Cancelled Harmonics
; Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; CANCELLED HARMONICS

; THIS DEMONSTRATION ILLUSTRATES FOURIER ANALYSIS OF A COMPLEX TONE CONSISTING OF 20 HARMONICS OF A
; 200HZ FUNDAMENTAL. IT ALSO ILLUSTRATES HOW OUR AUDITORY SYSTEM, LIKE OUR OTHER SENSES, HAS THE ABI
; LITY TO LISTEN TO COMPLEX SOUNDS IN DIFFERENT MODES. WHEN WE LISTEN "ANALYTICALLY OR IN AN ISOLATIVE
; WAY", WE HEAR THE DIFFERENT COMPONENTS SEPARATELY; WHEN WE LISTEN "HOLISTICALLY",WE FOCUS ON THE
; WHOLE SOUND AND PAY LITTLE ATTENTION TO THE COMPONENTS.
; A COMPEX TONE IS PRESENTED TO THE LISTENER(S), FOLLOWED BY SEVERAL CANCELLATIONS AND RESTORATIONS OF
; A PARTICULAR HARMONIC. THIS IS DONE FOR HARMONICS 1 THROUGH 10.

; HEADER

          instr     1

iamp      =         ampdbfs(p4)
ifunc     =         p5

a1        oscili    iamp, 200, ifunc
          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
; Harmonics   1   2   3   4   5   6   7   8   9  10  11  12  13  14  15  16  17  18  19  20

f 1 0 512 10 .5 .5 .5 .5 .5 .5 .5 .7 .7 .7 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 2 0 512 10 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 3 0 512 10 .5 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 4 0 512 10 .5 .5 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 5 0 512 10 .5 .5 .5 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 6 0 512 10 .5 .5 .5 .5 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 7 0 512 10 .5 .5 .5 .5 .5 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 8 0 512 10 .5 .5 .5 .5 .5 .5 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 9 0 512 10 .5 .5 .5 .5 .5 .5 .5 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 10 0 512 10 .5 .5 .5 .5 .5 .5 .5 .5 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5
f 11 0 512 10 .5 .5 .5 .5 .5 .5 .5 .5 .5 0 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5

; CANCELLED HARMONICS
;    p1      p2      p3    p4       p5
; inst strt dur amp ifunc
i 1    1.0  1.0 -14 1
i 1    2.0  1.0 -14 2
i 1    3.0  1.0 -14 1
i 1    4.0  1.0 -14 2
i 1    5.0  1.0 -14 1
i 1    6.0  1.0 -14 2
i 1    7.0  1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 3
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 3
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 3
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 4
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 4
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 4
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 5
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 5
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 5
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 6
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 6
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 6
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 7
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 7
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 7
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 8
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 8
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 8
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 9
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 9
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 9
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 10
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 10
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 10
i 1 7.0 1.0 -14 1
s
i 1 1.0 1.0 -14 1
i 1 2.0 1.0 -14 11
i 1 3.0 1.0 -14 1
i 1 4.0 1.0 -14 11
i 1 5.0 1.0 -14 1
i 1 6.0 1.0 -14 11
i 1 7.0 1.0 -14 1
e
</CsScore>
</CsoundSynthesizer>
