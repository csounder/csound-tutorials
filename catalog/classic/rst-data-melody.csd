<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-data-melody.csd: Data Plays a Melody
; Joy Lee. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0
gacomb    init      0

          turnon    99
          turnon    100

gisine1   ftgen     11, 0, 2068, 10, 1
gisaw     ftgen     10, 0, 4096, 7, -1, 4096, 1

gidata    ftgen     0, 0, 8192, -23, "zJoy-Data.txt"

garvbL    init      0
garvbR    init      0
gacombL   init      0
gacombR   init      0
          instr     1999  ; the end
          event_i   "e", 0, 49
          endin

          instr     2     ; data controls pitch : Try Add harmony and/or counter point
kfibo     readk     "zJoy-Data.txt", 7, 1
kpitchclass =         8 + ((kfibo % 12)/100)
kcps      =         cpspch( kpitchclass )

a0        oscil     0.4, kcps*1.01, 1
a1        oscil     0.4, kcps, 1
a2        oscil     0.2, kcps*1.02 + 2, 1
a3        oscil     0.2, kcps*1.023 + 4, 1
a4        oscil     0.05, kcps*2, 1
a5        oscil     0.01, kcps*4, 1
a6        oscil     0.01, kcps*8, 1
a7        oscil     0.01, kcps*16, 1

asigL     =         (a1+a3+a5+a7)*.5
asigR     =         (a0+a2+a4+a6)*.5

kenv      adsr      .3, .2, 0.8, 1
          outs      asigL*0.2*kenv, asigR*0.2*kenv

garvbL    =         garvbL +(asigL*0.1)
garvbR    =         garvbR +(asigR*0.1)
gacombL   =         gacombL +(asigL*0.2)
gacombR   =         gacombR +(asigR*0.2)
          endin

          instr     5     ; Bass
kampenv   adsr      8, 0, 0.8, 8
klfo      oscil     1, .1, 9
kamp      =         kampenv*(klfo+1)*0.5
ifrq      =         cpspch(p4)

idetune   =         1.01
asig1     oscil     kamp, ifrq/idetune, 10
asig2     oscil     kamp, ifrq*idetune, 10
asig3     oscil     kamp, ifrq/2, 9
asig4     oscil     kamp*0.2, ifrq/2.005, 9
asig1     =         asig1 + asig3 + asig4
asig2     =         asig2 + asig3 + asig4

ilpfq     =         450
klpev     adsr      1.5, .5, .7, 1
asig1     butlp     asig1, ilpfq*klpev
asig2     butlp     asig2, ilpfq*klpev
asig1     butlp     asig1, ilpfq*klpev
asig2     butlp     asig2, ilpfq*klpev

asig1     clip      asig1, 0, 1
asig2     clip      asig2, 0, 1

kenv      adsr      3, 0.1, 0.8, 5
          outs      asig1*kenv*.35, asig2*kenv*.35

garvbL    =         garvbL +(asig1*0.1)
garvbR    =         garvbR +(asig2*0.1)
gacombL   =         gacombL +(asig1*0.1)
gacombR   =         gacombR +(asig2*0.1)
          endin

          instr     99    ; reverb
garvbL, garvbR reverbsc  garvbL, garvbR, 0.85, 10000
          outs      garvbL, garvbR
          clear     garvbL, garvbR
          endin

          instr     100
krvt      =         3.5   ; (3.5/0.2)
gacombL   comb      gacombL, krvt, 0.2
gacombR   comb      gacombR, krvt, 0.3
          outs      gacombL*.56, gacombR *.56
gacombL   =         0
gacombR   =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 49  ; stops after 49 seconds
f 1 0 2048 10 1
f 2 0 2048 10 1 0.5 0.3 0.25 0.2 0.167 0.14 0.125 .111
; sine
f 8 0 16384 10 1
; grain window function
f 9 0 512 20 2

i 99  0 36
i 100 0 36

i 5 0  30 5
i 5 29 11 6

i 2 10 36
i 2 20 20
i 2 30 10
</CsScore>
</CsoundSynthesizer>
