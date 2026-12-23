<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; risset-rissetclarinet.csd: Clarinet by Waveshaping
; after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RISSET'S WAVESHAPING CLARINET

          instr     1

i1        =         cpspch(p4)
i2        =         .64
          if p3 > .75 igoto start
i2        =         p3-.085

start:
a1        linen     255, .085, p3, i2
a1        oscili    a1, i1, 3
a1        tablei    a1+256, 1
          outall    p5*a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 7 -1 200 -.5 112 .5 200 1
f 3 0 512 9 1 1 0
f 0 2
s
i 1 0.000 0.750 7.04 .61
i 1 0.750 0.250 7.07 .61
i 1 1.000 1.000 8.00 .61
i 1 2.000 0.200 8.02 .61
i 1 2.200 0.200 8.04 .61
i 1 2.400 0.200 8.05 .61
i 1 2.600 0.200 9.00 .61
i 1 2.800 0.200 9.04 .61
i 1 3.000 0.250 9.05 .61
i 1 3.250 0.250 9.00 .61
i 1 3.500 0.250 8.05 .61
i 1 3.750 0.250 8.00 .61
i 1 4.000 1.000 7.04 .61
i 1 5.000 0.125 7.07 .61
i 1 5.125 0.125 8.00 .61
i 1 5.250 0.125 8.02 .61
i 1 5.375 0.125 8.04 .61
i 1 5.500 0.125 8.05 .61
i 1 5.625 0.125 9.00 .61
i 1 5.750 0.125 9.04 .61
i 1 5.875 0.125 9.05 .61
</CsScore>
</CsoundSynthesizer>
