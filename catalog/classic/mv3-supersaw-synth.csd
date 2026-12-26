<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-supersaw-synth.csd: Hypersaw Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Author: Giorgio Zucco (2012)

; UDO Hipersaw
          opcode    Hipersaw2, a, kkki

kamp, kcps, kdetune, ifunc xin

krnd1     poscil    kdetune, .1, ifunc
krnd2     poscil    kdetune, .2, ifunc
krnd3     poscil    kdetune, .3, ifunc
krnd4     poscil    kdetune, .4, ifunc
krnd5     poscil    kdetune, .5, ifunc
krnd6     poscil    kdetune, .6, ifunc
krnd7     poscil    kdetune, .7, ifunc
krnd8     poscil    kdetune, .8, ifunc

a1        vco2      kamp, kcps, 0
a2        vco2      kamp, kcps+kdetune, 0
a3        vco2      kamp, kcps+(kdetune+krnd1)*.1, 0
a4        vco2      kamp, kcps+(kdetune+krnd2)*.1, 0
a5        vco2      kamp, kcps+(kdetune+krnd3)*.1, 0
a6        vco2      kamp, kcps+(kdetune+krnd4)*.1, 0
a7        vco2      kamp, kcps+(kdetune+krnd5)*.1, 0
a8        vco2      kamp, kcps+(kdetune+krnd6)*.1, 0
a9        vco2      kamp, kcps+(kdetune+krnd7)*.1, 0
a10       vco2      kamp, kcps+(kdetune+krnd8)*.1, 0

asum      sum       a1, a2, a3, a4, a5, a6, a7, a8, a9, a10

          xout      asum*.3  ; write output

          endop

          instr     1

; channel
kdrive    init      .5       ; Detune, 0 to 1
ksemi1    init      -12      ; Semitones, -24 to 12
kcut      init      12000    ; Cutoff, 60 to 22000
kreso     init      .2       ; Resonance, 0.1 to 0.99
kspread   init      .5       ; Spread, 0 to 1
iatt      =         .5       ; ADSR amplitude: Attack, 0.01 to 3
idec      =         .5       ; ADSR amplitude: Decay, 0 to 1
isus      =         .8       ; ADSR amplitude: Sustain, 0 to 1
irel      =         .2       ; ADSR amplitude: Release, 0.01 to 3
klfoamp   init      0        ; LFO: Amplitude, 0 to 100
klforate  init      0        ; LFO: Rate, 0 to 20
klfoamp2  init      0        ; LFO filter: Amplitude, 0 to 1000
klforate2 init      0        ; LFO filter: Rate, 0 to 10
; midi
imidinn   =         p4
iamp      =         1*p5/127
kbend     init      0        ; pitch bend
kfreq     =         cpsmidinn(imidinn+kbend+int(ksemi1)) ; controllo midi

; lfo
klfo      poscil    klfoamp, klforate, 1
; hipersaw waveform
asig1     Hipersaw2 iamp, (kfreq+klfo), kdrive*8, 1
asig2     Hipersaw2 iamp, (kfreq+klfo), (1-kdrive*8), 1

; filter
klfofilter lfo       klfoamp2, klforate2, 3
aout1     moogladder asig1, kcut+klfofilter, kreso
aout2     moogladder asig2, kcut+klfofilter, kreso
; aout1 balance amoog1,asig1
; aout2 balance amoog2,asig2

; master
aL        clip      aout1, 0, .9
aR        clip      aout2, 0, .9

aoutL     =         ((aL * kspread) + (aR * (1 - kspread))) *.5
aoutR     =         ((aL * (1-kspread)) + (aR * kspread))   *.5

kadsr     mxadsr    iatt, idec, isus, irel

          outs      aoutL*kadsr, aoutR*kadsr

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
