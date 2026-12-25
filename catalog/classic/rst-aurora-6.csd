<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-aurora-6.csd: Aurora A-tude 6: Bass and Noise
; Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

garvbL    init      0
garvbR    init      0
gacombL   init      0
gacombR   init      0

          turnon    99
          turnon    100

gidata    ftgen     0, 0, 8192, -23, "test1.txt"
          instr     1999                                        ; the end
          event_i   "e", 0, 43
          endin

          instr     2                                           ; Bass : OSC detune amount by data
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

kampenv   adsr      4, 0, 0.8, 4
klfo      oscil     kin3, .1, 9
kamp      =         kampenv*(klfo+1)*0.5

asig1     oscil     kamp, kin4*2/(kin3*0.5), 10
asig2     oscil     kamp*0.6, kin4*2*(kin3*0.5), 10
asig3     oscil     kamp*0.8, kin4, 9
asig4     oscil     kamp*0.2, kin4*2/2.005, 9
asigL     =         asig1 + asig3 + asig4
asigR     =         asig2 + asig3 + asig4

klpev     adsr      1.5, .5, .7, 1
kw        rspline   2, 5, 10, 40

asigL     butterlp  asigL, (kin2*2+kw)*klpev                    ; try with kin1,2,4,5,6
asigR     butterlp  asigR, (kin2*2+kw)*klpev

          outs      asigL*.25, asigR*.25

garvbL    =         garvbL  + (asigL*0.3)
garvbR    =         garvbR  + (asigR*kin3*0.5)
gacombL   =         gacombL + (asigL*0.6)
gacombR   =         gacombR + (asigR*0.5)

          endin

          instr     3                                           ; random noise:Start time and duration (depends on the AP?)

kcps      expseg    1, p3*0.6, 10, p3*0.4, 0.3

krnd      randomh   50, 220, kcps*0.5
krnd1     randomh   440, 2000, kcps
; Random values : min /max /speed
aoscil    oscili    0.3, 40, 1

a1        poscil3   aoscil, krnd, 1
a2        poscil3   aoscil*0.5, krnd1, 1

aSig      =         a1 + a2
kline     linseg    1, p3/2, 0, p3/2, 1
aL, aR    pan2      aSig, kline
          outs      (aL*0.4)*.25, (aR*0.4)*.25

gacombL   =         gacombL+(aL*0.2)
gacombR   =         gacombR+(aR*0.2)
          endin

          instr     99
garvbL, garvbR reverbsc  garvbL, garvbR, 0.85, 10000
          outs      garvbL*.25, garvbR*.25
          clear     garvbL, garvbR
          endin

          instr     100
krvt      =         3.3
gacombL   comb      gacombL, krvt, 0.2
gacombR   comb      gacombR, krvt, 0.3
          outs      gacombL*.25, gacombR*.25
          clear     gacombL, gacombR
          endin
</CsInstruments>
<CsScore>
i 1999 0 43  ; stops after 43 seconds
f 1 0 16384 10 1
f 3 0 4097 20 2 1
f 9 0 4096 10 1
f 10 0 4096 7 -1 4096 1

i 2 2 36
; 5.RANDOM NOISE : WHEN AP > 20 (ACTIVE)
i 3 10 5
i 3 25 15
</CsScore>
</CsoundSynthesizer>
