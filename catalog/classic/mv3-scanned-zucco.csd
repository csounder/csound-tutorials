<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-scanned-zucco.csd: Scanned Synthesizer for Cabbage
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Author: Giorgio Zucco (2012)

          instr     1

; channel
krate     init      .01    ; Speed, 0.01 to 0.2
ksemi1    init      -12    ; Semitones, -12 to 12
kcut      init      12000  ; Cutoff, 60 to 22000
kreso     init      .2     ; Resonance, 0.1 to 0.99
kspread   init      .5     ; Spread, 0 to 1
iatt      =         .5     ; ADSR amplitude: Attack, 0.01 to 3
idec      =         .5     ; ADSR amplitude: Decay, 0 to 1
isus      =         .8     ; ADSR amplitude: Sustain, 0 to 1
irel      =         .2     ; ADSR amplitude: Release, 0.01 to 3
klfoamp   init      0      ; LFO: Amplitude, 0 to 4
klforate  init      0      ; LFO: Rate, 0.1 to 10
klfoamp2  init      0      ; LFO filter: Amplitude, 0 to 1000
klforate2 init      0      ; LFO filter: Rate, 0 to 10
; midi
imidinn   =         p4
iamp      =         1*p5/127
kbend     init      0      ; pitch bend
; lfo
klfo      lfo       klfoamp, klforate, 2
kfreq     =         cpsmidinn(imidinn+kbend+int(ksemi1))+klfo ; controllo midi

; scanned
ktrig     changed   krate
          if ktrig = 1 then
          reinit    play
          endif
play:

; irate = i(krate)
ifnvel    =         6
ifnmass   =         2
ifnstif   =         3
ifnctr    =         4
ifndamp   =         5
kmass     =         2
kstif     =         .1
kcentr    =         .1
kdamp     =         -.01
ileft     =         .5
iright    =         .5
kpos      =         0
ky        =         0
ain       =         0
idisp     =         1
id        =         2

          scanu     1, .01+i(krate), ifnvel, ifnmass, ifnstif, ifnctr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, ky, ain, idisp, id

asig1     scans     iamp, kfreq, 8, id
asig2     scans     iamp, kfreq, 7, id
; filter
klfofilter lfo       klfoamp2, klforate2, 3
amoog1    moogladder asig1, kcut+klfofilter, kreso
amoog2    moogladder asig2, kcut+klfofilter, kreso
aout1     balance   amoog1, asig1
aout2     balance   amoog2, asig2

; master
aL        clip      aout1, 0, .9
aR        clip      aout2, 0, .9

aoutL     =         ((aL * kspread) + (aR * (1 - kspread))) *.5
aoutR     =         ((aL * (1-kspread)) + (aR * kspread))   *.5

kadsr     madsr     iatt, idec, isus, irel

          outs      aoutL*kadsr, aoutR*kadsr

          endin
</CsInstruments>
<CsScore>
f 1 0 128 10 1
; Initial condition
; f1 0 128 7 0 64 1 64 0
; Masses
f 2 0 128 -7 1 128 .8
; Spring matrices
f 3 0 16384 -23 "string-128"
; Centering force
f 4 0 128 -7 0 64 6 64 0
; Damping
f 5 0 128 -7 1 128 .0001
; Initial velocity
f 6 0 128 -7 .02 128 0
; Trajectories
f 8 0 128 -5 .001 32 64 64 96 32
f 7 0 128 -7 0 128 128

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
