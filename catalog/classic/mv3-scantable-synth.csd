<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-scantable-synth.csd: Scantable Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Author: Giorgio Zucco (2012)

; scantable

gitemp    ftgen     2000, 0, 128, -7, 1, 128, 1

gitemp    ftgen     3000, 0, 128, -7, 0, 64, 100, 64, 0

gitemp    ftgen     4000, 0, 128, -7, 1, 128, 1

gitemp    ftgen     5000, 0, 128, -7, 0, 128, 0

gitemp    ftgen     29, 0, 4096, 10, 1

          instr     1

; channel
kcondfn   init      50
ksemi1    init      -12   ; Semitones, -24 to 12
kdetune   init      0     ; Detune, -2 to 2
kcut      init      4500  ; Cutoff, 60 to 22000
kreso     chnget    "reso"
kspread   init      .5    ; Spread, 0 to 1
iatt      =         .5    ; ADSR amplitude: Attack, 0.01 to 3
idec      =         .5    ; ADSR amplitude: Decay, 0 to 1
isus      =         .8    ; ADSR amplitude: Sustain, 0 to 1
irel      =         .2    ; ADSR amplitude: Release, 0.01 to 3
klfoamp   init      0     ; LFO: Amplitude, 0 to 20
klforate  init      0     ; LFO: Rate, 0.1 to 20
klfoamp2  init      0     ; LFO filter: Amplitude, 0 to 2000
klforate2 init      0     ; LFO filter: Rate, 0 to 20
; midi
imidinn   =         p4
iamp      =         1*p5/127
kbend     init      0     ; pitch bend
; lfo
klfo      lfo       klfoamp, klforate, 2
kfreq1    =         cpsmidinn(imidinn+kbend+int(ksemi1))+klfo ; controllo midi
kfreq2    =         cpsmidinn(imidinn+kbend+kdetune+int(ksemi1))+klfo

kcondfn   init      50    ; Initial, 50 to 59
ktrig     changed   kcondfn
          if ktrig = 1 then
          reinit    play
          endif
play:

asig1     scantable iamp, kfreq1, i(kcondfn), 2000, 3000, 4000, 5000
asig2     scantable iamp, kfreq2, i(kcondfn), 2000, 3000, 4000, 5000

; filter
klfofilter lfo       klfoamp2, klforate2, 3
afilt1    clfilt    asig1, kcut+klfofilter, 0, 8
afilt2    clfilt    asig2, kcut+klfofilter, 0, 8
; master
aL        clip      afilt1, 0, 0dbfs
aR        clip      afilt2, 0, 0dbfs

aoutL     =         ((aL * kspread) + (aR * (1 - kspread))) *.5
aoutR     =         ((aL * (1-kspread)) + (aR * kspread))   *.5

kadsr     madsr     iatt, idec, isus, irel

          outs      (aoutL*kadsr)*2.8, (aoutR*kadsr)*2.8

          endin
</CsInstruments>
<CsScore>
; Initial Condition/State
f 50 0 128 7 0 30 0 2 1 2 0 30 0 30 0 2 -1 2 0 30 0
f 51 0 128 7 0 30 0 2 1 2 0 30 0
f 52 0 128 10 1 0 1 0 1
f 53 0 128 10 1 .9 .8 .7 .6 .5 .4 .3 .2
f 54 0 128 10 1 0 2 1 0 0 1 0 2 1
f 55 0 128 10 1 1 0 1 2 1 0 1 2 1 0
f 56 0 128 7 0 128 0
f 57 0 128 7 0 64 1 64 0
f 58 0 128 10 1 1 0 1 0 1 0 1 0 1 0 0 1 0 1 0 1 0 1
f 59 0 128 7 0 32 1 32 0 32 1 32 0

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
