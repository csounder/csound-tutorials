<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-buzz-synth.csd: Buzz Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Author: Giorgio Zucco (2012)

          instr     1

; channel
kdetune   init      0    ; Detune, -1 to 1
ksemi     init      -24  ; Semitones, -24 to 12
kcut      init      400  ; Cutoff, 60 to 2000
kharm     init      1    ; Harmonic, 1 to 20
kspread   init      .5   ; Spread, 0 to 1
iatt      =         .5   ; ADSR amplitude: Attack, 0.01 to 3
idec      =         .5   ; ADSR amplitude: Decay, 0 to 1
isus      =         .8   ; ADSR amplitude: Sustain, 0 to 1
irel      =         .2   ; ADSR amplitude: Release, 0.01 to 3
klfoamp   init      0    ; LFO: Amplitude, 0 to 100
klforate  init      0    ; LFO: Rate, 0 to 20
klfoamp2  init      0    ; LFO filter: Amplitude, 0 to 1000
klforate2 init      0    ; LFO filter: Rate, 0 to 10
; midi
imidinn   =         p4
iamp      =         1*p5/127
kbend     init      0    ; pitch bend
kfreq1    =         cpsmidinn(imidinn+kbend+int(ksemi))
kfreq2    =         cpsmidinn(imidinn+kbend+int(ksemi)+kdetune)
; lfo
klfo      poscil    klfoamp, klforate, 1
asig1     buzz      iamp, (kfreq1+klfo), int(kharm), 1
asig2     buzz      iamp, (kfreq2+klfo), int(kharm), 1
; filter
klfofilter lfo       klfoamp2, klforate2, 3
aout1     fofilter  asig1, kcut+klfofilter, 0.007, 0.04
aout2     fofilter  asig2, kcut+klfofilter, 0.007, 0.04
aout1x    balance   aout1, asig1
aout2x    balance   aout2, asig2

; master
aL        clip      aout1x, 0, 0dbfs
aR        clip      aout2x, 0, 0dbfs

aoutL     =         ((aL * kspread) + (aR * (1 - kspread))) *.5
aoutR     =         ((aL * (1-kspread)) + (aR * kspread))  *.5

kadsr     mxadsr    iatt, idec, isus, irel

          outs      (aoutL*kadsr)*.71, (aoutR*kadsr)*.71

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 2 0 1024 10 1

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
