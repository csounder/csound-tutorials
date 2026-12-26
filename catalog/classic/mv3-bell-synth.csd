<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-bell-synth.csd: Bell Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Giorgio Zucco (2012)

; turnon 10 ;chorus
; turnon 12 ;reverb

ga1       init      0
ga2       init      0
garev1    init      0
garev2    init      0

          opcode    StChorus, aa, aakkkk

asigr, asigl, kdepth, kdepthl, krate, kratel xin ; legge i parametri in entrata

; ar,al  StChorus asigr,asigl,kdepth,kdepthl,krate,kratel

k1ch      randi     kdepth/2, krate, 1
ar1       vdelay3   asigr, kdepth/2+k1ch, 10
k2ch      randi     kdepth/2, krate*0.9, .2
ar2       vdelay3   asigr, kdepth/2+k2ch, 10
k3ch      randi     kdepth/2, krate*1.1, .2
ar3       vdelay3   asigr, kdepth/2+k3ch, 10
k4ch      randi     kdepth/2, krate*1.3, .1
ar4       vdelay3   asigr, kdepth/2+k4ch, 10

k1chl     randi     kdepthl/2, kratel, 1
ar1l      vdelay3   asigl, kdepthl/2+k1chl, 10
k2chl     randi     kdepthl/2, kratel*0.9, .2
ar2l      vdelay3   asigl, kdepthl/2+k2chl, 10
k3chl     randi     kdepthl/2, kratel*1.1, .2
ar3l      vdelay3   asigl, kdepthl/2+k3chl, 10
k4chl     randi     kdepthl/2, kratel*1.3, .1
ar4l      vdelay3   asigl, kdepthl/2+k4chl, 10

aL        =         (ar1+ar2+ar3+ar4)/2
aR        =         (ar1l+ar2l+ar3l+ar4l)/2
          xout      aL, aR  ; write output

          endop

          instr     1

iatt      =         .001    ; Adsr: Attack, 0.001 to 1
idec      =         .5      ; Adsr: Decay, 0 to 1
isus      =         .8      ; Adsr: Sustain, 0 to 1
irel      =         .2      ; Adsr: Release, 0.01 to 1
kdet      init      0       ; Tune: Detune, -1 to 1
ksemi     init      0       ; Tune: Semitones, -24 to 12
kcut      init      3000    ; Tune: Cutoff, 200 to 12000
kspread   init      .5      ; Tune: Spread, 0 to 1
klfoamp   init      0       ; Stereo chorus: LFO amplitude, 0 to 5
klforate  init      0       ; Stereo chorus: LFO rate, 0 to 10
kindex    chnget    "fmamp"
kfmrate   chnget    "fmrate"
kcutoff   init      3000    ; Tune: Cutoff 2, 200 to 12000
kreso     chnget    "resonance"
kc1       init      0       ; X
kc2       init      0       ; Y
; midi
imidinn   =         p4
iamp      =         1*p5/127
kbend     init      0       ; pitch bend
kfreq1    =         cpsmidinn(imidinn+kbend+int(ksemi)) ; controllo midi
kfreq2    =         cpsmidinn(imidinn+kbend+int(ksemi)+kdet)

ifn1      =         1
ifn2      =         1
ifn3      =         1
ifn4      =         1
ivfn      =         1

asig1     fmbell    iamp, kfreq1, kc1+1, kc2, klfoamp, klforate, ifn1, ifn2, ifn3, ifn4, ivfn
asig2     fmbell    iamp, kfreq2, kc1+1, kc2, klfoamp, klforate, ifn1, ifn2, ifn3, ifn4, ivfn

afl1      clfilt    asig1, kcutoff, 0, 4
afl2      clfilt    asig2, kcutoff, 0, 4

; master
al        =         ((afl1 * kspread) + (afl2 * (1 - kspread))) *.2
ar        =         ((afl1 * (1-kspread)) + (afl2 * kspread))  *.2

aoutL     clip      al, 0, 0dbfs
aoutR     clip      ar, 0, 0dbfs

kadsr     mxadsr    iatt, idec, isus, irel

          outs      ((aoutL*kadsr))*2.2, ((aoutR*kadsr))*2.2

          vincr     ga1, (aoutL*kadsr)
          vincr     ga2, (aoutR*kadsr)
          vincr     garev1, (aoutL*kadsr)
          vincr     garev2, (aoutR*kadsr)

          endin

; stereo chorus
          instr     10

k1        init      0       ; Stereo chorus: Depth, 0 to 10
k2        init      0       ; Stereo chorus: Rate, 0 to 10
kfxdepth  portk     k1, .01
kfxrate   portk     k2, .01

acho1, acho2 StChorus  ga1, ga2, kfxdepth, kfxdepth*.8, kfxrate, kfxrate*.8

          outs      acho1*2.2, acho2*2.2
          clear     ga1, ga2
          endin

          instr     12      ; reverb
ktrig     init      0       ; Reverb: On
klevel    init      .7      ; Reverb: Level, 0 to 1
ksize     init      .8      ; Reverb: Size, 0.1 to 0.99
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

          outs      asum1*2.2, asum2*2.2
          clear     garev1, garev2
          endin
</CsInstruments>
<CsScore>
; sine wave.
f 1 0 32768 10 1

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
