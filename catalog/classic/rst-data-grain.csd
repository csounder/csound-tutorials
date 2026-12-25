<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-data-grain.csd: Data Plays Grains
; Joy Lee. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gidata    ftgen     0, 0, 8192, -23, "zJoy-Data.txt"

garvbL    init      0
garvbR    init      0

          instr     3

kmetro    init      0.5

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

kj5       jitter    10, 4, 8
kj6       jitter    2, 4, 8

kdens6    =         kin1*0.001                                  ; sunspot number
kgdur     =         kin8*0.0005                                 ; magnetic field change

a1        grain     p4, p5+kj5, p6+kdens6+kj6, p7, p8, p9+kgdur, p10, p11, p12
; xamp, xpitch, xdens, kampoff(max amp deviation from xamp), kpitchoff, kgdur, igfn,

; k1  linenr    iamp*10,.05*idur,.95*idur,.02
; kenv lineseg
; a2 vdelay a1*0.5, 1, 100

          outs      (a1*0.5)*5.5, (a1*0.5)*5.5

garvbL    =         garvbL + a1*0.5
garvbR    =         garvbR + a1*0.5

          endin

          instr     99

idur      =         p3
irvbtim   =         2.5
ihiatn    =         0.5
garvbL    nreverb   garvbL, irvbtim, ihiatn
garvbR    nreverb   garvbR, irvbtim, ihiatn
          outs      garvbL*5.5, garvbR*5.5

garvbL    =         0
garvbR    =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 3 0 4097 20 2 1

i 99 0 -1

; DATA input Example
;              4.amp 5.frq  6.dns 7.amff  8.foff  9.gdrr  10.gfn  11.wfn  12.mgdur

i 3 0  9 0.1 200  5 0 10000 0.005 1 3 1
i 3 10 9 0.1 1200 6 0 8000  0.006 1 3 1
i 3 20 9 0.1 2200 3 0 6000  0.003 1 3 1
i 3 30 9 0.1 200  8 0 1000  0.009 1 3 1

e
</CsScore>
</CsoundSynthesizer>
