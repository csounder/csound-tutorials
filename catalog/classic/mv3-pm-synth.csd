<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-pm-synth.csd: Phase Modulation Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Author: Giorgio Zucco (2012)

          instr     1

; channel
kmodfreq  init      1                                     ; Modulation, 0 to 10
ksemi1    init      -12                                   ; Semitones, -24 to 12
kdetune   init      0                                     ; Detune, -2 to 2
kindex    init      0                                     ; Index, 0 to 2
kfback    init      0                                     ; Feedback, 0 to 0.1
kspread   init      .5                                    ; ADSR index modulation: Spread, 0 to 1
iatt      =         .5                                    ; ADSR amplitude: Attack, 0.01 to 3
idec      =         .5                                    ; ADSR amplitude: Decay, 0 to 1
isus      =         .8                                    ; ADSR amplitude: Sustain, 0 to 1
irel      =         .2                                    ; ADSR amplitude: Release, 0.01 to 3
iatt2     =         .5                                    ; ADSR index modulation: Attack, 0.01 to 3
idec2     =         .5                                    ; ADSR index modulation: Decay, 0 to 1
isus2     =         .8                                    ; ADSR index modulation: Sustain, 0 to 1
irel2     =         .2                                    ; ADSR index modulation: Release, 0.01 to 3
klfoamp   chnget    "lfoamp"
klforate  chnget    "lforate"
klfoamp2  chnget    "lfoamp2"                             ; lfo x filter
klforate2 chnget    "lforate2"
; midi
imidinn   =         p4
iamp      =         1*p5/127
kbend     init      0                                     ; pitch bend
; lfo
klfo      lfo       klfoamp, klforate, 2
kfreq1    =         cpsmidinn(imidinn+kbend+int(ksemi1))+klfo ; controllo midi
kfreq2    =         cpsmidinn(imidinn+kbend+kdetune+int(ksemi1))+klfo

kindexenv mxadsr    iatt2, idec2, isus2, irel2
amod      poscil    kindex*kindexenv, kmodfreq*kfreq1, 1  ; oscillatore modulante
aphase1   phasor    kfreq1                                ; generatore di frequenza per tablei
aphase2   phasor    kfreq2                                ; generatore di frequenza per tablei
acarrier1 init      0                                     ; inizializzo il carrier per il feedback
acarrier2 init      0
acarrier1 tablei    aphase1+amod+(acarrier1*kfback), 1, 1, 0, 1 ; car+mod+feedbk
acarrier2 tablei    aphase2+amod+(acarrier2*kfback), 1, 1, 0, 1

; master
aL        clip      acarrier1, 0, 0dbfs
aR        clip      acarrier2, 0, 0dbfs

aoutL     =         ((aL * kspread) + (aR * (1 - kspread))) *.5
aoutR     =         ((aL * (1-kspread)) + (aR * kspread))   *.5

kadsr     mxadsr    iatt, idec, isus, irel

          outs      ((aoutL*iamp)*kadsr)*.87, ((aoutR*iamp)*kadsr)*.87

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

; f0 3600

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
