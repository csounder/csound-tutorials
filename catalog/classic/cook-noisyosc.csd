<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-noisyosc.csd: Noisy Oscillator
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Noisy Oscillator?

ileng     =         p3
ilevl     =         p4
ipitch    =         cpspch(p5)
ioffst    =         p6

a1        oscil     1, ipitch + ioffst, 1
a2        oscil     1, ipitch, 1
          tablew    a1, a2, 1, 1, 0, 2
a3        tablei    a1, 1, 1, 0, 1
          outall    (a3*ilevl)*0.24

          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1 0 0 0 .5
f 2 0 8193 10 1

;   Strt Leng Levl Pitch Offset
i 1 0.00 2.00 0.80 06.00 0.0625
e
</CsScore>
</CsoundSynthesizer>
