<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-aurora-1.csd: Aurora A-tude 1: Beating Sines
; Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

garvbL, garvbR init      0

gidata    ftgen     0, 0, 8192, -23, "test1.txt"

          turnon    99
          instr     1999  ; the end
          event_i   "e", 0, 39
          endin

          instr     1

kindex    init      0
kin1, kin2, kin3, kin4, kin5, kin6, kin7, kin8, kin9 init      0

kmetro    init      0.81  ; data read rate (slow)

ktrig     metro     kmetro

          if ktrig > 0 then
kin1      table     kindex, gidata
kin2      table     kindex+1, gidata
kin4      table     kindex+3, gidata
kin5      table     kindex+4, gidata
kin6      table     kindex+5, gidata
kin7      table     kindex+6, gidata
kindex    +=        9
          endif

a1        oscil     1, kin1*3, 1
a2        oscil     1, kin2*4, 1
a3        oscil     1, kin4*5, 1
a4        oscil     1, kin5*3, 1
a5        oscil     1, kin6*4, 1
a6        oscil     1, kin7*5, 1

asigL     =         (a1+a2+a3)*0.12
asigR     =         (a4+a5+a6)*0.12

          outs      asigL*3, asigR*3

garvbL    =         garvbL + (asigL*0.32)
garvbR    =         garvbR + (asigR*0.32)

          endin

          instr     99
garvbL, garvbR reverbsc  garvbL, garvbR, 0.85, 10000
          outs      garvbL*3, garvbR*3
          clear     garvbL, garvbR
          endin
</CsInstruments>
<CsScore>
i 1999 0 39  ; stops after 39 seconds
f 1 0 16384 10 1
i 1 0 36
</CsScore>
</CsoundSynthesizer>
