<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-vector-synth.csd: Vector Synthesizer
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

gifn      ftgen     1, 0, 16384, 10, 1
gifn      ftgen     2, 0, 16384, 10, 1, 0, 1
gifn      ftgen     3, 0, 16384, 10, 1, 0, 0, 1
gifn      ftgen     4, 0, 16384, 10, 1, 0, 0, 0, 1
gifn      ftgen     5, 0, 16384, 10, 1, 0, 0, 0, 0, 1
gifn      ftgen     6, 0, 16384, 10, 1, 0, 1, 0, 0, 0, 1
gifn      ftgen     7, 0, 16384, 10, 1, 0, 0, 1, 0, 0, 0, 1
gifn      ftgen     8, 0, 16384, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1
gifn      ftgen     9, 0, 16384, 10, 1, 0, 0, 0, 0, 1, 0, 0, 1, 1
gifn      ftgen     10, 0, 16384, 10, 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1
gifn      ftgen     11, 0, 16384, 10, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1
gifn      ftgen     12, 0, 16384, 10, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1
gifn      ftgen     13, 0, 16384, 10, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1
gifn      ftgen     14, 0, 16384, 10, 1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1
gifn      ftgen     15, 0, 16384, 10, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1
gifn      ftgen     16, 0, 16384, 10, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1
gibell    ftgen     17, 0, 16384, 9, 1, 1, 0, 1.02, .28, 0, .98, .14, 0, 4, .22, 0, 7, .39, 0 ; bell
gichord   ftgen     18, 0, 16384, 9, 1, 1, 0, 1.25, .08, 0, 1.49, .28, 0, 2, .52, 0, 2.52, .74, 0 ; chord
gitemp    ftgen     19, 0, 16384, 10, 1, 1, 0, 5, 0, 3, 0, 1
gitemp    ftgen     20, 0, 16384, 10, 1, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1
gitemp    ftgen     21, 0, 16384, 10, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1
gitemp    ftgen     22, 0, 16384, 10, 1, 0, .2, .2, .03, .12, .22, .11, .022, .0101, .0167

          opcode    StChorus, aa, aakkkk

asigr, asigl, kdepth, kdepthl, krate, kratel xin                ; legge i parametri in entrata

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

aL        =         (ar1+ar2+ar3+ar4)/2
aR        =         (ar1l+ar2l+ar3l+ar4l)/2
          xout      aL, aR                                      ; write output

          endop

          instr     1

iatt      =         .5                                          ; Adsr: Attack, 0.01 to 3
idec      =         .5                                          ; Adsr: Decay, 0 to 1
isus      =         .8                                          ; Adsr: Sustain, 0 to 1
irel      =         .2                                          ; Adsr: Release, 0.01 to 3
kdet1     init      0                                           ; Tune: Detune 1, -24 to 12
kdet2     init      -5                                          ; Tune: Detune 2, -24 to 12
kdet3     init      0                                           ; Tune: Detune 3, -24 to 12
kdet4     init      -12                                         ; Tune: Detune 4, -24 to 12
klfoamp   init      0                                           ; Stereo chorus: LFO amplitude, 0 to 50
klforate  init      0                                           ; Stereo chorus: LFO rate, 0 to 20
kindex    chnget    "fmamp"
kfmrate   chnget    "fmrate"
kcutoff   chnget    "cutoff"
kreso     chnget    "resonance"
kx        init      0                                           ; X
ky        init      0                                           ; Y
; midi

imidinn   =         p4
iamp      =         1*p5/127
kbend     init      0                                           ; pitch bend
kfreq1    =         cpsmidinn(imidinn+kbend+int(kdet1))         ; controllo midi
kfreq2    =         cpsmidinn(imidinn+kbend+int(kdet2))
kfreq3    =         cpsmidinn(imidinn+kbend+int(kdet3))
kfreq4    =         cpsmidinn(imidinn+kbend+int(kdet4))

; lfo
klfo      poscil    klfoamp, klforate, 1

kfreq1    =         kfreq1+klfo
kfreq2    =         kfreq2+klfo
kfreq3    =         kfreq3+klfo
kfreq4    =         kfreq4+klfo

ifunc1    =         rnd(15)
ifunc2    =         rnd(15)
ifunc3    =         rnd(15)
ifunc4    =         rnd(15)

; 4 osc
ain1      poscil    iamp, kfreq1, ifunc1+1
ain2      poscil    iamp, kfreq2, ifunc2+1
ain3      poscil    iamp, kfreq3, ifunc3+1
ain4      poscil    iamp, kfreq4, ifunc4+1

; vectorial mixing
k1        =         (1-kx)*(1-ky)
k2        =         kx*(1-ky)
k3        =         (1-kx)*ky
k4        =         kx*ky

k1port    portk     k1, .01
k2port    portk     k2, .01
k3port    portk     k3, .01
k4port    portk     k4, .01

kadsr     mxadsr    iatt, idec, isus, irel

aout      =         (ain1*k1port + ain2*k2port + ain3*k3port + ain4*k4port)*.3 ; global out

; abulp1 butterlp aout,kcutoff*kadsrfilt

; aring poscil aout,kcutoff,1
; amaster balance  afilt1,aout

aclip     clip      aout, 0, 0dbfs

kpan      jspline   1, 0, 4
al, ar    pan2      aclip, kpan
          outs      (al*kadsr), (ar*kadsr)
          vincr     ga1, (al*kadsr)
          vincr     ga2, (ar*kadsr)
          vincr     garev1, (al*kadsr)
          vincr     garev2, (ar*kadsr)

          endin

; stereo chorus
          instr     10

k1        init      0                                           ; Stereo chorus: Depth, 0 to 10
k2        init      0                                           ; Stereo chorus: Rate, 0 to 10
kfxdepth  portk     k1, .01
kfxrate   portk     k2, .01

acho1, acho2 StChorus  ga1, ga2, kfxdepth, kfxdepth*.8, kfxrate, kfxrate*.8

          outs      acho1, acho2
          clear     ga1, ga2
          endin

          instr     12                                          ; reverb
ktrig     init      0                                           ; Reverb: On
klevel    init      0                                           ; Reverb: Level, 0 to 1
ksize     init      .5                                          ; Reverb: Size, 0.1 to 0.99
          if ktrig = 1 then

al, ar    reverbsc  garev1, garev2, ksize, 16000, sr, 0
adc1      dcblock2  al
adc2      dcblock2  ar
kpan1     randomi   0, 1, 4
kpan2     randomi   0, 1, 8
aout1, aout2 pan2      adc1, kpan1
aout3, aout4 pan2      adc2, 1-kpan2
asum1     =         (aout1+aout2)*klevel
asum2     =         (aout3+aout4)*klevel
          else
asum1     =         0
asum2     =         0
          endif

          outs      asum1, asum2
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
