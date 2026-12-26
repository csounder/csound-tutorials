<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-terrain-synth.csd: Wave Terrain Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Giorgio Zucco (2012)

; turnon don't work!
; turnon 10 ;chorus
; turnon 12 ;reverb

ga1       init      0
ga2       init      0
garev1    init      0
garev2    init      0

gitemp    ftgen     1, 0, 16384, 10, 1, 0, .6, 0, .3, 0, .2, 0, .1

gitemp    ftgen     2, 0, 16384, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1

          opcode    StChorus, aa, aakkkk

asigr, asigl, kdepth, kdepthl, krate, kratel xin ; legge i parametri in entrata

; ar,al  StChorus asigr,asigl,kdepth,kdepthl,krate,kratel

k1ch      randi     kdepth/2, krate, 1
ar1       vdelay    asigr, kdepth/2+k1ch, 10
k2ch      randi     kdepth/2, krate*0.9, .2
ar2       vdelay    asigr, kdepth/2+k2ch, 10
k3ch      randi     kdepth/2, krate*1.1, .2
ar3       vdelay    asigr, kdepth/2+k3ch, 10
k4ch      randi     kdepth/2, krate*1.3, .1
ar4       vdelay    asigr, kdepth/2+k4ch, 10

k1chl     randi     kdepthl/2, kratel, 1
ar1l      vdelay    asigl, kdepthl/2+k1chl, 10
k2chl     randi     kdepthl/2, kratel*0.9, .2
ar2l      vdelay    asigl, kdepthl/2+k2chl, 10
k3chl     randi     kdepthl/2, kratel*1.1, .2
ar3l      vdelay    asigl, kdepthl/2+k3chl, 10
k4chl     randi     kdepthl/2, kratel*1.3, .1
ar4l      vdelay    asigl, kdepthl/2+k4chl, 10

aL        =         (ar1+ar2+ar3+ar4)/4
aR        =         (ar1l+ar2l+ar3l+ar4l)/4
          xout      aL, aR    ; write output

          endop

          instr     1

iatt      =         .5        ; Adsr: Attack, 0.01 to 3
idec      =         .5        ; Adsr: Decay, 0 to 1
isus      =         .8        ; Adsr: Sustain, 0 to 1
irel      =         .2        ; Adsr: Release, 0.01 to 3
ksemi     init      -12       ; Tune/filter: Coarse, -24 to 6
kdet      init      0         ; Tune/filter: Detune, -1 to 1
klfoamp   init      0         ; Stereo chorus: LFO amplitude, 0 to 50
klforate  init      0         ; Stereo chorus: LFO rate, 0 to 20
kcutoff   init      2000      ; Tune/filter: Cutoff, 200 to 12000
kspread   init      .5        ; Tune/filter: Spread, 0 to 1
kx1       init      0         ; X
ky1       init      0         ; Y
kx        portk     kx1, .05  ; remove noise
ky        portk     ky1, .05
; midi

imidinn   =         p4
iamp      =         1*p5/127
kbend     init      0         ; pitch bend
kfreq1    =         cpsmidinn(imidinn+kbend+int(ksemi)) ; controllo midi
kfreq2    =         cpsmidinn(imidinn+kbend+int(ksemi)+kdet)

; lfo
klfo      poscil    klfoamp, klforate, 1

ifunc1    =         1
ifunc2    =         2

a1b       wterrain  iamp, (kfreq1+klfo), .1+kx, .1+ky, -kx, .1+ky, ifunc1, ifunc2
a2b       wterrain  iamp, (kfreq2+klfo), .1+kx, .1+ky, -kx, .1+ky, ifunc1, ifunc2

afilt1    clfilt    a1b, kcutoff, 0, 10
afilt2    clfilt    a2b, kcutoff, 0, 10
abal1     balance   afilt1, a1b
abal2     balance   afilt2, a2b

aL        clip      abal1, 0, 0dbfs
aR        clip      abal2, 0, 0dbfs

aoutL     =         ((aL * kspread) + (aR * (1 - kspread))) *.5
aoutR     =         ((aL * (1-kspread)) + (aR * kspread))   *.5

kadsr     mxadsr    iatt, idec, isus, irel

          outs      aoutL*kadsr, aoutR*kadsr
          vincr     ga1, aoutL*kadsr
          vincr     ga2, aoutR*kadsr
          vincr     garev1, aoutL*kadsr
          vincr     garev2, aoutR*kadsr

          endin

; stereo chorus
          instr     10

k1        init      0         ; Stereo chorus: Depth, 0 to 10
k2        init      0         ; Stereo chorus: Rate, 0 to 10
kfxdepth  portk     k1, .01
kfxrate   portk     k2, .01

acho1, acho2 StChorus  ga1, ga2, kfxdepth, kfxdepth*.8, kfxrate*.8, kfxrate*.5

          outs      acho1, acho2
          clear     ga1, ga2
          endin

          instr     12        ; reverb
ktrig     init      0         ; Reverb: On
klevel    init      0         ; Reverb: Level, 0 to 1
ksize     init      .5        ; Reverb: Size, 0.1 to 0.99
          if ktrig = 1 then

al, ar    reverbsc  garev1, garev2, ksize, 16000, sr, 0
asum1     dcblock2  al
asum2     dcblock2  ar
          else
asum1     =         0
asum2     =         0
          endif

          outs      asum1*klevel, asum2*klevel
          clear     garev1, garev2
          endin
</CsInstruments>
<CsScore>
; f0 36000

i 10 0 14
i 12 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
