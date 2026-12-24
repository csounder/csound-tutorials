<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-orchestra.csd: Eight Ways to Make a Sound
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap3.1

          instr     1
a1        vco2      .5, 220, 0, .8                              ; sawtooth
          outs      a1, a1
          endin

          instr     2
a1        bamboo    .5, 0                                       ; modello di bamboo
          outs      a1, a1
          endin

          instr     3
a1        buzz      .5, 220, 8, 1                               ; serie di armoniche sinusoidali
          outs      a1, a1
          endin

          instr     4
a1        foscil    .5, 220, 400, 200, 2, 1                     ; sintesi fm
          outs      a1, a1
          endin

          instr     5
k1        randomi   260, 550, 3
a1        fof       .5, 220, k1, 0, 50, 0.003, 0.02, 0.007, 100, 1, 2, p3 ; sintesi per formanti
          outs      a1, a1
          endin

          instr     6
a1        soundin   "sample1.wav"                               ; sample player
          outs      a1, a1
          endin

          instr     7
axcite    oscil     1, 1, 1
a1        wgpluck   440, .5, 0.3, 0, 10, 2000, axcite           ; modello di corda pizzicata
          outs      a1, a1
          endin

          instr     8
a1        rand      1                                           ; rumore bianco
a2        tonex     a1, 3000, 8                                 ; filtro
          outs      a2, a2
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 2 0 16384 19 0.5 0.5 270 0.5

i 1 0 3.5
s
i 2 0 3.5
s
i 3 0 3.5
s
i 4 0 3.5
s
i 5 0 3.5
s
i 6 0 3.5
s
i 7 0 3.5
s
i 8 0 3.5
</CsScore>
</CsoundSynthesizer>
