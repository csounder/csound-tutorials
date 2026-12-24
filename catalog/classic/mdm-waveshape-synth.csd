<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-waveshape-synth.csd: Nonlinear Distortion: Seven Methods
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; massign 1, 1

; massign 1, 2

; massign 1, 3

; massign 1, 4

; massign 1, 5

; massign 1, 6

; massign 1, 7

          opcode    Blp, a, kkki
          setksmps  1
ka, kf, kh, itb xin
kn        =         int(sr/(2*kf))
kn        =         int((kh > kn ? kn : kh))
kph       phasor    kf/2
kden      tablei    kph, itb, 1
          if kden != 0 then
knum      tablei    kph*(2*kn+1), itb, 1, 0, 1
asig      =         (ka/(2*kn))*(knum/kden - 1)
          else
asig      =         ka
          endif
          xout      asig
          endop

          opcode    Blsum, a, kkkki
ka, kw, kt, kk, itb xin
kn        =         int(((sr/2) - kw)/kt)
aphw      phasor    kw
apht      phasor    kt
asin1     tablei    aphw, itb, 1
asin2     tablei    aphw - apht, itb, 1, 0, 1
asin3     tablei    aphw + (kn+1)*apht, itb, 1, 0, 1
asin4     tablei    aphw + kn*apht, itb, 1, 0, 1
acos      tablei    apht, itb, 1, 0.25, 1
kpw       pow       kk, kn+1
ksq       =         kk*kk
aden      =         (1 - 2*kk*acos + ksq)
asig      =         (asin1 - kk*asin2 - kpw*(asin3 - kk*asin4))/aden
knorm     =         sqrt((1-ksq)/(1 - kpw*kpw))
          xout      asig*ka*knorm

          endop

          opcode    NBlsum, a, kkkki
ka, kw, kt, kk, itb xin
aphw      phasor    kw
apht      phasor    kt
asin1     tablei    aphw, itb, 1
asin2     tablei    aphw - apht, itb, 1, 0, 1
acos      tablei    apht, itb, 1, 0.25, 1
ksq       =         kk*kk
asig      =         (asin1 - kk*asin2)/(1 - 2*kk*acos + ksq)
knorm     =         sqrt(1-ksq)
          xout      asig*ka*knorm
          endop

          opcode    Waveshape, a, kkkiii
kamp, kf, kndx, isin, itf, igf xin
asin      oscili    0.5*kndx, kf, isin
awsh      tablei    asin, itf, 1, 0.5
kscl      tablei    kndx, igf, 1
          xout      awsh*kamp*kscl
          endop

          opcode    Sawtooth, a, kkkiii
kamp, kf, kndx, isin, itf, igf xin
amod      oscili    1, kf, 1, 0.25
asq       Waveshape kamp*0.5, kf, kndx, isin, itf, igf
          xout      asq*(amod + 1)
          endop

          opcode    Asfm, a, kkkkkii
kamp, kfc, kfm, knx, kR, ifn, ifn2 xin
kndx      =         knx*(kR+1/kR)*0.5
kndx2     =         knx*(kR-1/kR)*0.5
afm       oscili    kndx/(2*3.1415927), kfm, ifn
aph       phasor    kfc
afc       tablei    aph+afm, ifn, 1, 0, 1
amod      oscili    kndx2, kfm, ifn, 0.25
aexp      tablei    (abs(kndx2) - amod)/50, ifn2, 1
          xout      kamp*afc*aexp ; exp(amod - abs(kndx2/2))
          endop

          opcode    Func, a, a
asig      xin
          xout      1/(1+asig^2)
          endop

          opcode    PAF, a, kkkkki
kamp, kfo, kfc, kfsh, kbw, itb xin
kn        =         int(kfc/kfo)
ka        =         (kfc - kfsh - kn*kfo)/kfo
kg        =         exp(-kfo/kbw)
afsh      phasor    kfsh
aphs      phasor    kfo/2
a1        tablei    2*aphs*kn+afsh, 1, 1, 0.25, 1
a2        tablei    2*aphs*(kn+1)+afsh, 1, 1, 0.25, 1
asin      tablei    aphs, 1, 1, 0, 1
amod      Func      2*sqrt(kg)*asin/(1-kg)
kscl      =         (1+kg)/(1-kg)
acar      =         ka*a2+(1-ka)*a1
asig      =         kscl*amod*acar
          xout      asig*kamp
          endop

          opcode    ModFM, a, kkkkiii
kamp, kfc, kfm, kndx, isin, iexp, imx xin
acar      oscili    kamp, kfc, isin, 0.25
acos      oscili    1, kfm, isin, 0.25
amod      table     -kndx*(acos-1)/imx, iexp, 1
          xout      acar*amod
          endop

          instr     1      ; MIDI channel 1, bandlimited pulse

kfr       =         cpsmidinn(p4)
iamp      =         1*p5/127
kh        init      1      ; controller 1, 1 to 100

asig      Blp       iamp, kfr, kh, 1
aout      linenr    asig*0.2, 0.01, 0.1, 0.01
          outall    aout
          endin

          instr     2      ; MIDI channel 2, bandlimited DSF

kfr       =         cpsmidinn(p4)
iamp      =         1*p5/127
kk        =         0.001  ; controller 1, 0.001 to 0.999
kra       init      1.25   ; controller 2, 0.5 to 2
kk        port      kk, 0.01
asig      Blsum     iamp, kfr, kfr/kra, kk, 1
aout      linenr    asig*0.2, 0.01, 0.1, 0.01
          outall    aout
          endin

          instr     3      ; MIDI channel 3, non-bandlimited DSF

kfr       =         cpsmidinn(p4)
iamp      =         1*p5/127
kk        =         0.001  ; controller 1, 0.001 to 0.99
kra       init      0.625  ; controller 2, 0.25 to 1

kk        port      kk, 0.01
asig      NBlsum    iamp, kfr, kfr/kra, kk, 1
aout      linenr    asig*0.2, 0.01, 0.1, 0.01
          outall    aout

          endin

          instr     4      ; MIDI channel 4, waveshaping (saw & square)

kfr       =         cpsmidinn(p4)
iamp      =         1*p5/127
kk        =         0.001  ; controller 1, 0.001 to 0.99
kra       init      0.5    ; controller 2, 0 to 1

kk        port      kk, 0.01
asig1     Sawtooth  iamp, kfr, kk, 1, 2, 3
asig2     Waveshape iamp, kfr, kk, 1, 2, 3
aout      linenr    (kra*asig1 + (1-kra)*asig2)*0.2, 0.01, 0.1, 0.01
          outall    aout
          endin

          instr     5      ; MIDI channel 5, Asymmetric FM

kfr       =         cpsmidinn(p4)
iamp      =         1*p5/127
kk        =         0      ; controller 1, 0 to 15
kra       init      1.5    ; controller 2, 1 to 2
kR        =         1.25   ; controller 3, 0.5 to 2

kk        port      kk, 0.01
kR        port      kR, 0.01
asig      Asfm      iamp, kfr, kfr/kra, kk, kR, 1, 5
aout      linenr    asig*0.2, 0.01, 0.1, 0.01
          outall    aout
          endin

          instr     6      ; MIDI channel 6, PAF

kfr       =         cpsmidinn(p4)
iamp      =         1*p5/127
kQ        =         1      ; controller 1, 1 to 10
kfor      init      1850   ; controller 2, 900 to 2800
ksh       =         50     ; controller 3, 0 to 100

kQ        port      kQ, 0.01
ksh       port      ksh, 0.01
asig      PAF       iamp, kfr, kfor, ksh, kfor/kQ, 1
aout      linenr    asig*0.05, 0.01, 0.1, 0.01
          outall    aout
          endin

          instr     7      ; MIDI channel 7, Modified FM

kfr       =         cpsmidinn(p4)
iamp      =         1*p5/127
kk        =         0      ; controller 1, 0 to 25
kra       init      0.625  ; controller 2, 0.25 to 1

kk        port      kk, 0.01
asig      ModFM     iamp, kfr, kfr/kra, kk, 1, 5, 50
aout      linenr    asig*0.2, 0.01, 0.1, 0.01
          outall    aout

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 2 0 16385 "tanh" -157 157
f 3 0 8193 4 2 1
f 4 0 16385 -12 50
f 5 0 131072 "exp" 0 -50 1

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

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
