<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-filterlfo.csd: Filter with an LFO
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by the host

; Author: Iain McCurdy (2013)

          opcode    resony2, a, akkikii
ain, kbf, kbw, inum, ksep, isepmode, iscl xin

; IF 'Octaves (Total)' MODE SELECTED...
          if isepmode==0 then
ireScale  divz      inum, inum-1, 1  ; PREVENT ERROR IF NUMBER OF FILTERS = ZERO
ksep      =         ksep * ireScale  ; RESCALE SEPARATION

; IF 'Hertz' MODE SELECTED...
          elseif isepmode==1 then
inum      =         inum + 1
ksep      =         inum

; IF 'Octaves (Adjacent)' MODE SELECTED...
          elseif isepmode==2 then
ireScale  divz      inum, inum-1, 1  ; PREVENT ERROR IF NUMBER OF FILTERS = ZERO
ksep      =         ksep * ireScale  ; RESCALE SEPARATION
ksep      =         ksep * (inum-1)  ; RESCALE SEPARATION INTERVAL ACCORDING TO THE NUMBER OF FILTERS CHOSEN
isepmode  =         0
          endif

aout      resony    ain, kbf, kbw, inum, ksep, isepmode, iscl, 0
          xout      aout
          endop

          instr     1
kporttime linseg    0, 0.001, 1

kcf       =         300              ; Frequency, 1 to 20000
kcf       portk     kcf, kporttime*0.05
kres      =         0.75             ; Resonance, 0 to 1
kmodel    init      6                ; Model, 1 to 8: Tone | Butterworth | Moogladder | cl-Butterworth | cl-Chebychev I | resonz | phaser2 | resony
ktype     init      1                ; Type, 1 to 2: Low-pass | High-pass
kresync   init      0                ; Resync

kmix      init      1                ; Mix, 0 to 1
klevel    init      0.2              ; Level, 0 to 1

kpbr      init      1                ; Clfilt: Ripple, 0.1 to 50

knpol     init      2                ; Clfilt: Number of poles, 2 to 80

kq        init      3                ; Phaser 2: Q, 0.0001 to 4
kmode     init      1                ; Phaser 2: Separation mode, 1 to 2: Equal | Power

kmode     init      i(kmode)-1
ksep      =         0.9              ; Phaser 2: Separation, -3 to 3
kfeedback chnget    "feedback"       ;
kord      init      8                ; Phaser 2: Number of orders, 1 to 256

; resony
kbw       init      13               ; Resony: Bandwidth, 0.01 to 1000
knum      init      10               ; Resony: Number, 1 to 80
ksepR     init      2                ; Resony: Separation octave, -11 to 11
ksepR2    init      24               ; Resony: Separation semitones, -48 to 48
ksepmode  =         1                ; Resony: Separation mode, 1 to 3: octs.total | hertz | octs.adjacent
ksepmode  =         ksepmode - 1

kscl      =         2                ; Resony: Scaling mode, 1 to 3: none | peak response | RMS
kscl      =         kscl - 1

; kbalance    chnget    "balance"

kLFOtype  init      3                ; LFO: 2, 1 to 8: Sine | Triangle | Square[bi] | Square[uni] | Saw Up | Saw Down | Rand.S&H | Rand.Spline
kLFOamp   =         0.67             ; LFO: Amplitude, 0 to 9
kLFOamp   portk     kLFOamp, kporttime*0.05
kLFOBPM   init      60               ; LFO: BPM, 0 to 480
kLFOBPMDiv init      1               ; LFO: BPM division, 1 to 64
kLFOcps   =         (kLFOBPM*4)/(60*kLFOBPMDiv)
kLFOport  init      0.005            ; LFO: Portamento, 0 to 0.1

kLFOtype2 init      8                ; LFO: Type, 1 to 8: Sine | Triangle | Square[bi] | Square[uni] | Saw Up | Saw Down | Rand.S&H | Rand.Spline
kLFOamp2  =         2.5              ; LFO: Amplitude 2, 0 to 9
kLFOamp2  portk     kLFOamp2, kporttime*0.05
kLFOBPM2  init      1                ; LFO: BPM 2, 0 to 480
kLFOBPMDiv2 init      1              ; LFO: BPM division 2, 1 to 64
kLFOcps2  =         (kLFOBPM2*4)/(60*kLFOBPMDiv2)
kLFOport2 init      0.001            ; LFO: Portamento 2, 0 to 0.1

kRateLink init      0                ; Link rates
          if kRateLink=1 then
ktrig1    changed   kLFOBPM
ktrig2    changed   kLFOBPM2
          if ktrig1=1 then
          chnset    kLFOBPM, "LFOBPM2"
          elseif ktrig2=1 then
          chnset    kLFOBPM2, "LFOBPM"
          endif
          endif

kinput    init      2                ; Input, 1 to 3: Live | Tone | Noise
          if kinput=1 then
aL        diskin2   "fox.wav", 1, 0, 1 ; the live input
aR        =         aL
          elseif kinput=2 then
aL        vco2      0.2, 150
aR        =         aL
          else
aL        pinkish   0.2
aR        pinkish   0.2
          endif

; RETRIGGERING FOR I-RATE VARIABLE

ktrig     changed   knpol, kpbr, kLFOtype, kLFOtype2, kmodel, ktype, kord, kmode, kscl, knum, ksepmode, kresync, kLFOBPMDiv, kLFOBPMDiv2, kRateLink
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:

; LFO
          if i(kLFOtype)==7 then
klfo      randomh   -kLFOamp, kLFOamp, kLFOcps
          elseif i(kLFOtype)==8 then
klfo      jspline   kLFOamp, kLFOcps, kLFOcps*5
          else
klfo      lfo       kLFOamp, kLFOcps, i(kLFOtype)-1
          endif
klfo      portk     klfo, kporttime*kLFOport
; kcf        limit    kcf * octave(klfo),20,sr/2

; LFO2
          if i(kLFOtype2)==7 then
klfo2     randomh   -kLFOamp2, kLFOamp2, kLFOcps2
          elseif i(kLFOtype2)==8 then
klfo2     jspline   kLFOamp2, kLFOcps2, kLFOcps2*5
          else
klfo2     lfo       kLFOamp2, kLFOcps2, i(kLFOtype2)-1
          endif
klfo2     portk     klfo2, kporttime*kLFOport2
kcf       limit     kcf * octave(klfo) * octave(klfo2), 20, sr/2

; FILTER MODEL SELECT
          if i(kmodel)==1 then
          if i(ktype)==1 then        ; tone
aFiltL    tone      aL, kcf
aFiltR    tone      aR, kcf
          else
aFiltL    atone     aL, kcf
aFiltR    atone     aR, kcf
          endif
          elseif i(kmodel)==2 then   ; butterworth
          if i(ktype)==1 then
aFiltL    butlp     aL, kcf
aFiltR    butlp     aR, kcf
          else
aFiltL    buthp     aL, kcf
aFiltR    buthp     aR, kcf
          endif
          elseif i(kmodel)==3 then   ; moogladder
kres      scale     kres, 0.95, 0
aFiltL    moogladder aL, kcf, kres
aFiltR    moogladder aR, kcf, kres
          elseif i(kmodel)==4 then   ; cl-butterworth
          if i(ktype)==1 then
aFiltL    clfilt    aL, kcf, 0, i(knpol)
aFiltR    clfilt    aR, kcf, 0, i(knpol)
          else
aFiltL    clfilt    aL, kcf, 1, i(knpol)
aFiltR    clfilt    aR, kcf, 1, i(knpol)
          endif
          elseif i(kmodel)==5 then   ; cl-chebychev I
          if i(ktype)==1 then
aFiltL    clfilt    aL, kcf, 0, i(knpol), 1, i(kpbr)
aFiltR    clfilt    aR, kcf, 0, i(knpol), 1, i(kpbr)
          else
aFiltL    clfilt    aL, kcf, 1, i(knpol), 1, i(kpbr)
aFiltR    clfilt    aR, kcf, 1, i(knpol), 1, i(kpbr)
          endif
          elseif i(kmodel)==6 then   ; resonz
kres      logcurve  kres, 4
kbw       scale     1-kres, 3, 0.1
aFiltL    resonz    aL, kcf, kcf*kbw, 1
aFiltR    resonz    aR, kcf, kcf*kbw, 1
          elseif i(kmodel)==7 then   ; phaser2
kfeedback scale     kres, 0.99, 0
aFiltL    phaser2   aL, kcf, kq, kord, kmode, ksep, kfeedback ; PHASER2 IS APPLIED TO THE LEFT CHANNEL
aFiltR    phaser2   aR, kcf, kq, kord, kmode, ksep, kfeedback ; PHASER1 IS APPLIED TO THE RIGHT CHANNEL
          elseif i(kmodel)==8 then   ; resony
; CALL resony2 UDO
aFiltL    resony2   aL, kcf, kbw, i(knum), ksepR, i(ksepmode), i(kscl)
aFiltR    resony2   aR, kcf, kbw, i(knum), ksepR, i(ksepmode), i(kscl)
          endif

          rireturn

aL        ntrpol    aL, aFiltL, kmix
aR        ntrpol    aR, aFiltR, kmix
          outs      (aL*klevel)*28, (aR*klevel)*28
          endin

          instr     UpdateWidgets
ksepR     init      2                ; Resony: Separation octave, -11 to 11
ksepR2    init      24               ; Resony: Separation semitones, -48 to 48
ktrig1    changed   ksepR
ktrig2    changed   ksepR2
          if ktrig1==1 then
          chnset    ksepR*12, "sepR2"
          elseif ktrig2==1 then
          chnset    ksepR2/12, "sepR"
          endif
          endin

          instr     1000             ; launches plant popups

klaunch   init      0

kpressed  chnget    "clfiltButton"
          if changed(kpressed)==1 then

          endif
kpressed  chnget    "phaser2Button"
          if changed(kpressed)==1 then

          endif
kpressed  chnget    "resonyButton"
          if changed(kpressed)==1 then

          endif

klaunch   =         1

          endin
</CsInstruments>
<CsScore>
i 1               0 40
i "UpdateWidgets" 0 40
i 1000            0 36  ; plant pop-ups
</CsScore>
</CsoundSynthesizer>
