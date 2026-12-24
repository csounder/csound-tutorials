<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-march6.csd: March 6
; Tavano. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; march6.orc

          instr     1

ipch      =         cpspch(p4)
iamp      =         .256
icps      =         ipch/100

kampmod   linen     iamp, p3/4, p3, p3/4
kfrqmod   linseg    icps, p3/2, icps + icps/2, p3/2, icps

k1        oscil     kampmod, kfrqmod, 2

a1        oscil     k1, ipch, 1
a2        oscil     kampmod*2, ipch, 1

klfo      oscil     1+kfrqmod, 5, 4
a3        oscil     kampmod, (ipch + klfo)/2, 3
a4        oscil     kampmod*2, (ipch + klfo)/4, 3, .33
a5        oscil     kampmod, ((ipch+ klfo)*.997)/2, 3, .66

          outall    a1+a2+a3+a4+a5

          endin
</CsInstruments>
<CsScore>
; march6.sco

f 1 0 2048 9 1 6 0 1 -6 0  ; CURIOUS NOISE
f 2 0 512 7 1 256 1 0 0 256 0 0  ; SQUARE WAVE
f 3 0 512 10 1 1 1 1 1 1 1 1 1  ; WAVE
f 4 0 512 10 1  ; SINE

i 1 0  3 9.10
i 1 2  . 9.09
i 1 4  5 9.00
i 1 8  3 10.00
i 1 10 . 9.10
i 1 12 5 9.00
i 1 16 3 9.08
i 1 18 . 9.07
i 1 20 6 9.00

e
</CsScore>
</CsoundSynthesizer>
