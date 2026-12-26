<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-scope-view.csd: A Scope for Your Waves
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

giview    ftgen     1, 0, 1024, 10, 0
giblank   ftgen     2, 0, 1024, 2, 0
gisine    ftgen     3, 0, 4096, 10, 1
gicos     ftgen     4, 0, 131072, 9, 1, 1, 90
giuser    ftgen     0, 0, 4097, 10, 1, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0.1

giwfn     ftgen     5, 0, 131072, 10, 1          ; A SINE WAVE
gioctfn   ftgen     6, 0, 1024, -19, 1, 0.5, 270, 0.5 ; A HANNING-TYPE WINDOW

giexp     ftgen     0, 0, 1024, 19, 0.5, 0.5, 270, 0.5 ; EXPONENTIAL CURVE

giwsizes[] fillarray 256, 512, 1024, 2048, 4096, 8192, 16384, 32768
gimaxbin[] fillarray 2, 4, 8, 16, 32, 64

giHanning ftgen     0, 0, 4096, 20, 2, 1

          instr     1
kporttime linseg    0, 0.001, 0.05

gksrc     init      1                            ; Source, 1 to 16: Sine | VCO | Buzz | FM/RM/AM | Hsboscil | PD Half X | PD Half Y | FOF | Bit Depth | S.R. Rate | pdclip | powershape | clip | hilbert | distort1 | grain

gkwave    init      1                            ; VCO: Waveform, 1 to 3: Sawtooth | Square/PWM | Saw./Tri./Ramp
gkpw      =         0.5                          ; VCO: Pulse width, 0.01 to 0.99

gklp      init      1                            ; Buzz: Lowest, 1 to 20
gknp      init      10                           ; Buzz: Number, 1 to 80
gkpow     =         0.5                          ; Buzz: Power, 0 to 2
gklev     init      0.1                          ; Level, 0 to 1

gkFMratio =         1                            ; Fm/rm/am: Ratio, 0 to 8
gkFMindex =         1                            ; Fm/rm/am: Index, 0 to 100
gkFMAdd   init      0                            ; Fm/rm/am: Add, -5 to 5
gkFMselect init      1                           ; Fm/rm/am: FM
gkRMselect init      0                           ; Fm/rm/am: Ring modulation
gkAMselect init      0                           ; Fm/rm/am: AM

gkbrite   init      0                            ; Octave oscillator: Brightness, -4 to 4
gkoctcnt  init      3                            ; Octave oscillator: Width, 2 to 10

gkPDHalfIP init      1                           ; PD half X: Half IP, 1 to 5: Cosine | Saw | Triangle | Square | User

gkPDHalfyIP init      1                          ; PD half Y: Halfy IP, 1 to 5: Sine | Saw | Triangle | Square | User

gkformant =         800                          ; FOF: Formant, 50 to 10000
gkformant portk     gkformant, kporttime
gkbandwidth =         50                         ; FOF: Bandwidth, 1 to 1000
gkbandwidth portk     gkbandwidth, kporttime
gkoctdiv  =         0                            ; FOF: Octave division, 0 to 8
gkoctdiv  portk     gkoctdiv, kporttime
gkFRatio  =         8                            ; FOF: Frequency ratio, 1 to 32
gkFRatio  portk     gkFRatio, kporttime
gkFormOn  init      1                            ; FOF: Form on
gkFOFGain =         1                            ; FOF: Gain, 0.001 to 1
gkFOFGain portk     gkFOFGain, kporttime

gkbits    =         16                           ; Bit depth bits, 0 to 16
gkbits    portk     gkbits, kporttime

gksr_hold =         1                            ; Sample rate hold, 1 to 10000
gksr_hold portk     gksr_hold, kporttime

gkPdclipIP init      1                           ; PD clip: Pdclip IP, 1 to 2: Sine | Phasor
gkPdclipWidth =         0                        ; PD clip: Width, 0 to 1
gkPdclipWidth portk     gkPdclipWidth, kporttime
gkPdclipCenter =         0                       ; PD clip: Center, -1 to 1
gkPdclipCenter portk     gkPdclipCenter, kporttime
gkPdclipBipolar init      2                      ; PD clip: Pdclip bipolar, 1 to 2: Unipolar | Bipolar

gkPShapeAmt =         1.00                       ; Powershape amount, 0.1 to 999
gkPShapeAmt portk     gkPShapeAmt, kporttime

gkClipLimit init      1                          ; Clip: Limit, 0.001 to 2
gkClipMethod init      1                         ; Clip: Method, 1 to 3: B.D.J. | Sine | Tanh
gkClipArg init      0.5                          ; Clip: Arg, 0 to 1
gkClipGain =         1                           ; Clip: Pre-gain, 0.5 to 100
gkClipGain portk     gkClipGain, kporttime
gkClipNorm init      0                           ; Clip: Normalize

          if changed(gksrc)==1 then
Smsg      sprintfk  "visible(%d)", gksrc == 2 ? 1 : 0
          chnset    Smsg, "2"
Smsg      sprintfk  "visible(%d)", gksrc == 3 ? 1 : 0
          chnset    Smsg, "3"
Smsg      sprintfk  "visible(%d)", gksrc == 4 ? 1 : 0
          chnset    Smsg, "4"
Smsg      sprintfk  "visible(%d)", gksrc == 5 ? 1 : 0
          chnset    Smsg, "5"
Smsg      sprintfk  "visible(%d)", gksrc == 6 ? 1 : 0
          chnset    Smsg, "6"
Smsg      sprintfk  "visible(%d)", gksrc == 7 ? 1 : 0
          chnset    Smsg, "7"
Smsg      sprintfk  "visible(%d)", gksrc == 8 ? 1 : 0
          chnset    Smsg, "8"
Smsg      sprintfk  "visible(%d)", gksrc == 9 ? 1 : 0
          chnset    Smsg, "9"
Smsg      sprintfk  "visible(%d)", gksrc == 10 ? 1 : 0
          chnset    Smsg, "10"
Smsg      sprintfk  "visible(%d)", gksrc == 11 ? 1 : 0
          chnset    Smsg, "11"
Smsg      sprintfk  "visible(%d)", gksrc == 12 ? 1 : 0
          chnset    Smsg, "12"
Smsg      sprintfk  "visible(%d)", gksrc == 13 ? 1 : 0
          chnset    Smsg, "13"
Smsg      sprintfk  "visible(%d)", gksrc == 14 ? 1 : 0
          chnset    Smsg, "14"
Smsg      sprintfk  "visible(%d)", gksrc == 15 ? 1 : 0
          chnset    Smsg, "15"
Smsg      sprintfk  "visible(%d)", gksrc == 16 ? 1 : 0
          chnset    Smsg, "16"
          endif

          endin

          instr     2
icps      =         cpsmidinn(p4)
inum      =         p4

kporttime linseg    0, 0.001, 0.05

; SINE
          if i(gksrc)==1 then
asig      poscil    1, icps

; VCO
          elseif i(gksrc)==2 then
gkpw      portk     gkpw, kporttime
iwave     =         (i(gkwave)-1)*2
kVCOharms init      0.5                          ; VCO: Number of harmonics, 0.01 to 0.5
          if changed(kVCOharms)==1 then
          reinit    RESTART_VCO
          endif
RESTART_VCO:
asig      vco2      0.8, icps, iwave, gkpw, 0, i(kVCOharms)

; GBUZZ
          elseif i(gksrc)==3 then
gkpow     portk     gkpow, kporttime
asig      gbuzz     1, icps, gknp, gklp, gkpow, gicos, 0.5

; FM/RM/AM
          elseif i(gksrc)==4 then
          if gkFMselect==1 then
gkFMratio portk     gkFMratio, kporttime
gkFMindex portk     gkFMindex, kporttime
aMod      poscil    gkFMindex*icps, (icps+ gkFMAdd)*gkFMratio
asig      poscil    1, icps + aMod
          elseif gkRMselect==1 then              ; RM modulation
asig      poscil    1, icps
amod      poscil    1, (icps*gkFMratio)+gkFMAdd
asig      *=        amod
          else                                   ; AM modulation
asig      poscil    1, icps
amod      poscil    0.5, (icps*gkFMratio)+gkFMAdd
asig      *=        amod+0.5
          endif
; HSBOSCIL
          elseif i(gksrc)==5 then
ktone     =         0
          if changed(gkoctcnt)==1 then
          reinit    UPDATE
          endif
UPDATE:
kbrite    portk     gkbrite, kporttime
asig      hsboscil  1, 0, kbrite, icps, giwfn, gioctfn, i(gkoctcnt)

; PDHALF(X)
          elseif i(gksrc)==6 then
kPD_amount =         0                           ; PD half X: P distort, -1 to 1
kPD_amount portk     kPD_amount, kporttime
ipolarX   =         1                            ; PD half X: Polar X, 1 to 2: Unipolar | Bipolar
aphsr     phasor    icps
aphsr     pdhalf    aphsr, kPD_amount, ipolarX-1
imaxh     =         sr / (2 * 440.0 * exp(log(2.0) * (inum - 69) / 12)) ; author: Istvan Varga
kswitch   changed   gkPDHalfIP
          if kswitch==1 then
          reinit    PDHALF_INIT
          endif
PDHALF_INIT:
          if i(gkPDHalfIP)==1 then               ; cos
icos      ftgentmp  0, 0, 1024, 11, 1
asig      tablei    aphsr, icos, 1
          elseif i(gkPDHalfIP)==2 then           ; saw
isaw      ftgentmp  0, 0, 1024, 7, 1, 1024, -1
isawBL    ftgentmp  0, 0, 1024, -30, isaw, 1, imaxh
asig      tablei    aphsr, isawBL, 1
asig      *=        0.8
          elseif i(gkPDHalfIP)==3 then           ; tri
itri      ftgentmp  0, 0, 1024, 7, 0, 256, 1, 512, -1, 256, 0
itriBL    ftgentmp  0, 0, 1024, -30, itri, 1, imaxh
asig      tablei    aphsr, itriBL, 1
          elseif i(gkPDHalfIP)==4 then           ; square
isq       ftgentmp  0, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1
isqBL     ftgentmp  0, 0, 1024, -30, isq, 1, imaxh
asig      tablei    aphsr, isqBL, 1
asig      *=        0.8
          elseif i(gkPDHalfIP)==5 then           ; user definable waveform (see instr 0)
asig      tablei    aphsr, giuser, 1
          endif

; PDHALFY
          elseif i(gksrc)==7 then
kPD_amount =         0                           ; PD half Y: P distort, -1 to 2
kPD_amount portk     kPD_amount, kporttime
ipolarY   =         1                            ; PD half Y: Polar Y, 1 to 2: Unipolar | Bipolar
aphsr     phasor    icps
aphsr     pdhalfy   aphsr, kPD_amount, ipolarY-1
imaxh     =         sr / (2 * 440.0 * exp(log(2.0) * (inum - 69) / 12)) ; author: Istvan Varga
kswitch   changed   gkPDHalfyIP
          if kswitch==1 then
          reinit    PDHALFY_INIT
          endif
PDHALFY_INIT:
          if i(gkPDHalfyIP)==1 then              ; sine
asig      tablei    aphsr, gisine, 1
          elseif i(gkPDHalfyIP)==2 then          ; saw
isaw      ftgentmp  0, 0, 1024, 7, 1, 1024, -1
isawBL    ftgentmp  0, 0, 1024, -30, isaw, 1, imaxh
asig      tablei    aphsr, isawBL, 1
asig      *=        0.8
          elseif i(gkPDHalfyIP)==3 then          ; tri
itri      ftgentmp  0, 0, 1024, 7, 0, 256, 1, 512, -1, 256, 0
itriBL    ftgentmp  0, 0, 1024, -30, itri, 1, imaxh
asig      tablei    aphsr, itriBL, 1
          elseif i(gkPDHalfyIP)==4 then          ; square
isq       ftgentmp  0, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1
isqBL     ftgentmp  0, 0, 1024, -30, isq, 1, imaxh
asig      tablei    aphsr, isqBL, 1
asig      *=        0.8
          elseif i(gkPDHalfyIP)==5 then          ; user definable waveform (see instr 0)
asig      tablei    aphsr, giuser, 1
          endif

; FOF
          elseif i(gksrc)==8 then
kformant  =         (gkFormOn==1?gkformant : icps*gkFRatio)
; asig  fof  gkamp, kfund, kform,   gkoct,   gkband,    gkris, gkdur, gkdec, iolaps, ifna, ifnb, itotdur ;[, iphs] [, ifmode] [, iskip
asig      fof       gkFOFGain, icps, kformant, gkoctdiv, gkbandwidth, 0.003, 0.1, 0.007, 3000, gisine, giexp, 3600 ; [, iphs] [, ifmode] [, iskip

; BIT DEPTH
          elseif i(gksrc)==9 then
asig      poscil    1, icps
kvalues   pow       2, gkbits                    ; RAISES 2 TO THE POWER OF kbitdepth. THE OUTPUT VALUE REPRESENTS THE NUMBER OF POSSIBLE VALUES AT THAT PARTICULAR BIT DEPTH
asig      =         (int((asig/0dbfs)*kvalues))/kvalues ; BIT DEPTH REDUCE AUDIO SIGNAL

; SAMPLE RATE
          elseif i(gksrc)==10 then
icps      =         int(icps)
asig      poscil    1, icps
asig      fold      asig, gksr_hold/icps         ; gksr_hold

; PDCLIP
          elseif i(gksrc)==11 then
kSwitch   changed   gkPdclipBipolar, gkPdclipIP  ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                      ; IF A VARIABLE CHANGE INDICATOR IS RECEIVED...
          reinit    PDCLIP_INIT                  ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                                  ; END OF CONDITIONAL BRANCHING
PDCLIP_INIT:                                     ; LABEL
          if i(gkPdclipIP)==1 then
asig      poscil    1, icps
          else
asig      phasor    icps
          endif
; CLIP THE AUDIO SIGNAL USING pdclip
asig      pdclip    asig, gkPdclipWidth, gkPdclipCenter, i(gkPdclipBipolar)-1 ; [, ifullscale]]

; POWERSHAPE
          elseif i(gksrc)==12 then
asig      poscil    1, icps
ifullscale =         0dbfs                       ; DEFINE FULLSCALE AMPLITUDE VALUE
asig      powershape asig, gkPShapeAmt, ifullscale ; CREATE POWERSHAPED SIGNAL

; CLIP
          elseif i(gksrc)==13 then
kSwitch   changed   gkClipLimit, gkClipMethod, gkClipArg, gkClipNorm ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                      ; IF A VARIABLE CHANGE INDICATOR IS RECEIVED...
          reinit    CLIP_INIT                    ; ...BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                                  ; END OF CONDITIONAL BRANCHING
CLIP_INIT:                                       ; LABEL
asig      poscil    1, icps
asig      clip      asig * gkClipGain, i(gkClipMethod), i(gkClipLimit), i(gkClipArg)
          if i(gkClipNorm)==1 then               ; IF NORMALISE IS ON...
asig      =         asig * (1/i(gkClipLimit))
          endif

; HILBERT
          elseif i(gksrc)==14 then
khilbert_sine init      0                        ; Hilbert: Sine output
khilbert_cosine init      0                      ; Hilbert: Cosine output
asig      poscil    1, icps
aCosOut, aSineOut hilbert   asig

          if khilbert_sine==1 then
asig      =         aSineOut
          elseif khilbert_cosine==1 then
asig      =         aCosOut
          endif

; DISTORT1
          elseif i(gksrc)==15 then
asig      poscil    1, icps
kpregain  init      1                            ; Distort 1: Pre-gain, 0.1 to 100
kpostgain init      1                            ; Distort 1: Post-gain, 0.0001 to 3
kshape1   init      0                            ; Distort 1: Shape 1, -2 to 2
kshape2   init      0                            ; Distort 1: Shape 2, -2 to 2
imode     =         1
asig      distort1  asig, kpregain, kpostgain, kshape1, kshape2, imode
; endif

; GRAIN
          elseif i(gksrc)==16 then
kAmp      init      0.3                          ; Synchronous granular synthesis: Amplitude, 0 to 1
kPitch    =         1                            ; Synchronous granular synthesis: Pitch ratio, 0.1 to 500
kPitch    *=        icps
kDens     init      icps
kAmpOff   =         0
kPitchOff init      0                            ; Synchronous granular synthesis: Pitch random, 0 to 1000
kGDur     init      0.01                         ; Synchronous granular synthesis: Duration, 0.001 to 0.5
iGFn      =         gisine
iWFn      =         giHanning
iMGDur    =         1
iGRnd     =         1
asig      grain     kAmp, kPitch, kDens, kAmpOff, kPitchOff, kGDur, iGFn, iWFn, iMGDur, iGRnd
; out  asig
          endif                                  ; (otherwise asig = asig)

aptr      phasor    icps

kphase    init      0                            ; Phase, 0 to 1
kgain     init      1                            ; Gain, 0 to 1
          tablew    asig*kgain, aptr+kphase, giview, 1, 0, 1

          if metro(icps/5)==1 then
          chnset    "tablenumber(1)", "table1"   ; update table display
          endif

          outs      (asig*gklev)*8.5, (asig*gklev)*8.5

krelease  release
          if trigger(krelease,0.5,0)==1 then
          event     "i", 3, 0, 0.1
          endif

          chnmix    asig, "send"
          endin

          instr     3                            ; erase table
          tablecopy giview, giblank
          chnset    "tablenumber(1)", "table1"   ; update table display
          turnoff
          endin

          instr     1000                         ; launches plant popups
klaunch   init      0

kpressed  chnget    "fft_Button"
          if changed(kpressed)==1 then
Smsg      sprintfk  "show(%d), pos(1, 19)", klaunch
          chnset    Smsg, "fftPlant"
          endif
klaunch   =         1

; (FFT display bit borrowed from Rory's example)
asig      chnget    "send"
          chnclear  "send"
kperiod   init      0.01                         ; FFT: Period, 0.01 to 0.5

kwsize    init      2                            ; FFT: Window size, 1 to 8: 256 | 512 | 1024 | 2048 | 4096 | 8192 | 16384 | 32768

kmaxbin   init      2                            ; FFT: Maximum bin, 1 to 6: Win/2 | Win/4 | Win/8 | Win/16 | Win/32 | Win/64

kminbin   init      0                            ; FFT: Minimum bin, 0 to 511
; kFFTGain chnget "FFTGain"
          if changed(kperiod,kwsize,kmaxbin,kminbin)==1 then
          reinit    RESTART_DISPLAY
          endif
RESTART_DISPLAY:
iwsize    =         giwsizes[i(kwsize)-1]

          rireturn
; allows users to toggle the type of display
kChangeDisplay init      1                       ; FFT: View format, 1 to 2: Spectrogram | Lissajous
          if changed:k(kChangeDisplay)==1 then
          if kChangeDisplay==0 then
          chnset    "displaytype(\"spectroscope\")", "fft"
          elseif kChangeDisplay==1 then
          chnset    "displaytype(\"spectrogram\")", "fft"
          else
          chnset    "displaytype(\"waveform\")", "fft"
          endif
          endif

          endin
</CsInstruments>
<CsScore>
i 1    0 40
i 1000 0 40  ; launch pop-up / fft display
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
