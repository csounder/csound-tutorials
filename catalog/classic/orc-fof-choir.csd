<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-fof-choir.csd: Fof Choir
; Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifn      ftgen     1, 0, 16384, 11, 1
gishape   ftgen     10, 0, 8192, 19, 0.5, 0.5, 270, 0.5

gasig1    init      0
gasig2    init      0

          instr     1

ifunc     =         1
ienv      =         2

kamp      poscil    ampdb(p4), 1/p3, ienv

; formanti
kform1    line      p6, p3, p7

; larghezza di banda delle formanti
kbn1      line      p8, p3, p9

kfund     =         p5
koct      =         0
; 0.003,0.02,0.007 valori consigliati per la sintesi vocale
kris      =         0.003
kdur      =         0.02
kdec      =         0.007
iolaps    =         100
ifna      =         1   ; funzione sinusoide
ifnb      =         10  ; funzione attack,decay
idur      =         p3  ; durata di fof

; vibrato con componente random
kvib      jitter    4, .1, 20
kphs      =         0   ; No phase modulation (constant kphs)

kgliss    line      p10, p3, p11

a1        fof2      kamp, kfund+kvib, kform1, koct, kbn1, kris, kdur, kdec, iolaps, ifna, ifnb, idur, kphs, kgliss

aout      clip      a1, 0, ampdb(90)

ipan      random    0, 1
aL, aR    pan2      aout, ipan

          outs      aL/14895, aR/14895

          vincr     gasig1, aL
          vincr     gasig2, aR

          endin

          instr     2   ; reverb

aL, aR    reverbsc  gasig1, gasig2, .8, 12000, sr, 0.5, 1

a1        dcblock2  aL
a2        dcblock2  aR

          outs      a1/14895, a2/14895

          clear     gasig1
          clear     gasig2

          endin
</CsInstruments>
<CsScore>
; score written for this library
f 2 0 4096 -20 2
i 1 0    4   74 110 450 420 70 70 0 0.03
i 1 2.4  3.5 74 165 700 650 80 80 0 0
i 1 4.5  3   74 220 700 650 80 80 0 0.03
i 1 6.3  3   74 196 300 320 60 60 0 -0.03
i 1 8.1  4   74 147 530 500 70 70 0 0
i 1 10.5 2.5 74 220 450 420 70 70 0 0
i 1 12   2.5 74 262 700 650 80 80 0 -0.03
i 1 13.5 2.5 74 247 300 320 60 60 0 0
i 1 15   5   74 110 450 420 70 70 0 0.03
i 1 18   5   74 165 530 500 70 70 0 -0.03
i 1 21   5   74 220 700 650 80 80 0 0
i 2 0    34
e
</CsScore>
</CsoundSynthesizer>
