<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-data-bass.csd: Data Plays a Bass
; Joy Lee. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          turnon    99
          turnon    100

gidata    ftgen     0, 0, 8192, -23, "zJoy-Data.txt"

garvbL    init      0
garvbR    init      0
gacombL   init      0
gacombR   init      0

          instr     1                         ; Sinewave detune : Freq from data

kmetro    init      0.2

ktrig     metro     kmetro

kin1, kin2, kin3, kin4, kin5, kin6, kin7, kin8, kin9 init      0
kindex    init      0
          if ktrig > 0 then
kin1      table     kindex, gidata
kin2      table     kindex+1, gidata
kin3      table     kindex+2, gidata
kin4      table     kindex+3, gidata
kin5      table     kindex+4, gidata
kin6      table     kindex+5, gidata
kin7      table     kindex+6, gidata
kin8      table     kindex+7, gidata
kin9      table     kindex+8, gidata
kindex    +=        9
          endif

a1        oscil     1, kin1*2, 1
a2        oscil     1, kin2*2, 1
a3        oscil     1, kin4*2, 1
a4        oscil     1, kin5*2, 1
a5        oscil     1, kin6*2, 1
a6        oscil     1, kin7*1, 1

asig1     =         a1+a2+a3
asig2     =         a4+a5+a6

kenv      adsr      0.3, 0.1, 0.8, 0.3

          outs      (asig1*kenv*0.2)*.76, (asig2*kenv*0.2)*.76

garvb     =         garvbL +(asig1*0.01)
garvbR    =         garvbR +(asig2*0.01)

          endin

          instr     2                         ; Bass : OSC detune amount by data

kmetro    init      0.2

ktrig     metro     kmetro

kin1, kin2, kin3, kin4, kin5, kin6, kin7, kin8, kin9 init      0 ; 9 VALUES FROM THE DATA SET TXT FILE.
kindex    init      0
          if ktrig > 0 then
kin1      table     kindex, gidata
kin2      table     kindex+1, gidata
kin3      table     kindex+2, gidata
kin4      table     kindex+3, gidata
kin5      table     kindex+4, gidata
kin6      table     kindex+5, gidata
kin7      table     kindex+6, gidata
kin8      table     kindex+7, gidata
kin9      table     kindex+8, gidata
kindex    +=        9
          endif

kampenv   madsr     4, 0, 0.8, 4              ; 8, 0, 0.8, 8
klfo      oscil     kin3, .1, 9               ; (0.5)1, 0.1, 9
kamp      =         kampenv*(klfo+1)*0.5
; ifrq  =  kin4*2 ; cpspch(p4)     ; p4=6(C2)

; idetune  =  1.01
asig1     oscil     kamp, kin4*2/(kin3*0.5), 10
asig2     oscil     kamp*0.6, kin4*2*(kin3*0.5), 10
asig3     oscil     kamp*0.8, kin4, 9
asig4     oscil     kamp*0.2, kin4*2/2.005, 9
asig1     =         asig1 + asig3 + asig4
asig2     =         asig2 + asig3 + asig4

klpev     madsr     1.5, .5, .7, 1

kw        rspline   2, 5, 10, 40

asig1     butterlp  asig1, (kin2*2+kw)*klpev  ; try with kin1,2,4,5,6
asig2     butterlp  asig2, (kin2*2+kw)*klpev
asig1     butterlp  asig1, (kin2*2+kw)*klpev  ; change
asig2     butterlp  asig2, (kin2*2+kw)*klpev

asig1     clip      asig1, 0, 1
asig2     clip      asig2, 0, 1

          outs      asig1*.76, asig2*.76

garvbL    =         garvbL +(asig1*0.3)       ; 0.3 or kin3*0.5
garvbR    =         garvbR +(asig2*kin3*0.5)  ; 0.3 or kin3*0.5
gacombL   =         gacombL +(asig1*0.6)
gacombR   =         gacombR +(asig2*0.5)

          endin

          instr     3                         ; random noise:Start time and duration (depends on the AP?)
; event i or schedwhen

kcps      expseg    1, p3*0.6, 10, p3*0.4, 0.3

krnd      randomh   50, 220, kcps*0.5
krnd1     randomh   440, 2000, kcps
; Random values : min /max /speed
aoscil    oscili    0.3, 40, 1

a1        poscil3   aoscil, krnd, 1
a2        poscil3   aoscil*0.5, krnd1, 1

a1        =         a1 + a2
kline     linseg    1, p3/2, 0, p3/2, 1
aL, aR    pan2      a1, kline
          outs      (aL*0.2)*.76, (aR*0.3)*.76

gacombL   =         gacombL+(aL*0.1)
gacombR   =         gacombR+(aR*0.1)

          endin

          instr     99                        ; reverb
garvbL, garvbR reverbsc  garvbL, garvbR, 0.85, 10000
          outs      garvbL*.76, garvbR*.76
          clear     garvbL, garvbR
          endin

          instr     100                       ; 100. Comb filter

krvt      =         3.5                       ; (3.5/0.2)
; ilpt =  0.2
gacombL   comb      gacombL, krvt, 0.2
gacombR   comb      gacombR, krvt, 0.3
          outs      gacombL*.76, gacombR*.76

gacombL   =         0
gacombR   =         0

          endin
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
f 1 0 16384 10 1
f 3 0 4097 20 2 1
f 9 0 4096 10 1
f 10 0 4096 7 -1 4096 1

; gisine  ftgen 9,  0, 4096, 10,  1
; gisaw   ftgen 10, 0, 4096, 7,  -1,  4096,  1

; OSC beating
i 1 0 36

; BASS

i 2 2 36  ; 6pitch class

; 5.RANDOM NOISE : When and How long?
; 0 1 2 3 5 8 13 21 34 55 89 144 233 377 610 987
i 3 21 8

; i 3  20   10
; i 3  40   20
; i 3  90   30
; i 3  240  40
; i 3  360  30
; i 3  480  20
</CsScore>
</CsoundSynthesizer>
