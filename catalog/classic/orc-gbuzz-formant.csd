<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-gbuzz-formant.csd: gbuzz through fofilter
; Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifn      ftgen     1, 0, 16384, 11, 1

gasig1    init      0
gasig2    init      0

          instr     1
; additiva di parziali cosinusoidali

kcps      =         p5                   ; frequenza
knh       =         p6                   ; numero di armoniche
klh       =         1                    ; armonica piï¿½ bassa
kmul      linseg    0, p3/2, 1, p3/2, 0  ; incrementa l'ampiezza delle parziali

kvib      lfo       8, 2

; env
ienv      =         2
iamp      =         ampdb(p4)

k2        poscil    iamp, 1/p3, ienv

asig      gbuzz     k2, kcps+kvib, knh, klh, kmul, 1
; asig buzz k2,kcps+kvib,knh,1

; fofilter
kfreq     =         p7
kris      =         0.007
kdec      =         0.04
afilt     fofilter  asig, kfreq, kris, kdec

; pan
ipan      random    0, 1
aL, aR    pan2      afilt, ipan

aout1     clip      aL, 0, ampdb(80)     ; limiter
aout2     clip      aR, 0, ampdb(80)

kdeclick  linseg    0, 0.02, 1, p3-0.04, 1, 0.02, 0, 0.01, 0

          outs      (aout1*kdeclick)/44888, (aout2*kdeclick)/44888

          vincr     gasig1, aout1*kdeclick
          vincr     gasig2, aout2*kdeclick

          endin

          instr     2                    ; reverb

aL, aR    reverbsc  gasig1, gasig2, .8, 12000, sr, 0.5, 1

a1        dcblock2  aL
a2        dcblock2  aR

          outs      a1/44888, a2/44888

          clear     gasig1
          clear     gasig2

          endin
</CsInstruments>
<CsScore>
; score written for this library
f 2 0 4096 -7 0 1024 1 2048 .6 1024 0
i 1 0    4  72 110  12 900
i 1 1.9  4  72 165  10 1400
i 1 3.8  4  72 220  9  700
i 1 5.7  4  72 330  6  2000
i 1 7.6  4  72 98   14 600
i 1 9.5  4  72 147  11 1200
i 1 11.4 4  72 294  7  2400
i 1 13.3 4  72 440  5  1600
i 1 15.2 4  72 82.4 18 800
i 1 17.1 4  72 247  8  3000
i 2 0    25
e
</CsScore>
</CsoundSynthesizer>
