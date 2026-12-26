<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-membrane-partials.csd: Partials of a Box
; Reiner Zorn. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

gaDry     init      0

; instrument will be triggered by keyboard widget
          instr     1

ifrqs     ftgentmp  0, 0, 64, 7, 0, 64, 0
iamps     ftgentmp  0, 0, 64, 7, 0, 64, 0
idamp     ftgentmp  0, 0, 64, 7, 0, 64, 0

iBase     =         cpsmidinn(p4)
iAmp      =         (p5/127*0dbfs)
iVexp     =         1    ; Velocity exp, 0 to 2
iPbrange  =         2    ; P bend range, 0 to 12
kVib      init      0    ; Vibrato, 0 to 1
kFvib     init      5    ; Frequency vibrato, 0.1 to 20
kTrem     init      0    ; Tremolo, 0 to 5
kFtrem    init      5    ; Frequency tremolo, 0.1 to 20
iDim      =         8    ; Dimension, 2 to 8
iSeq1     =         4    ; seq1
iSeq2     =         3    ; Seq 2, 1 to 3: all | 0 | odd
iFexp     =         1    ; Exponent, 0 to 3
iXmode    =         0    ; X mode, 0 to 1: off | on
iXarat    =         0    ; Xarat, -0.99 to 0.99
iArat     =         1    ; Arat, 0.001 to 999
ifdamp    =         0    ; P damp, 0 to 1
iAtt      =         0.02 ; Envelope: Attack, 0.01 to 1
iDec      =         0.5  ; Envelope: Decay, 0 to 1
iXdec     =         0    ; X decay, 0 to 1
iSus      =         0.1  ; Envelope: Sustain, 0 to 1
iRel      =         0.1  ; Envelope: Release, 0 to 5
iRelv     =         1    ; Relv, 0 to 1
iXlow     =         0    ; Low, 0 to 48
iXhigh    =         0    ; High, 0 to 48
iFcent    =         1000 ; Center, 10 to 20000

; print iBase

; During the release phase get release velocity:
kdata2    init      0
krel      release
          if (krel==1)&&(kdata2==0) then
kstatus, kchan, kdata1, kdata2 midiin
kEnvexp   =         1/(1-(1-iRelv)*(kdata2-1)/126)
          endif

; Modify velocity curve (gamma correction):
iAmp      =         iAmp^iVexp

; Appply pitch bend:
kpb       init      0
kBase     =         iBase * 1.059463^kpb

; Calculate the partials:
iIndex1   =         0
iTindex   =         0
isumamp   =         0
          if (iSeq1>1)&&(iSeq2>1) then
iRebase   =         sqrt(1+iArat^2)
          else
iRebase   min       1, iArat
          endif
loop1:
iIndx1    =         ( iSeq1>2 ? 2*iIndex1 : iIndex1 )
iIndx1    =         ( iSeq1>1 ? iIndx1+1 : iIndx1 )
iIndex2   =         0
loop2:
iIndx2    =         ( iSeq2>2 ? 2*iIndex2 : iIndex2 )
iIndx2    =         ( iSeq2>1 ? iIndx2+1 : iIndx2 )
ifreq     =         sqrt ( iIndx1^2 + (iArat*iIndx2)^2 ) / iRebase
ipfreq    =         ifreq*iBase
          if (ifreq>0)&&(ipfreq<=(sr/2)) then
          if (iXmode==0) then
ipamp     =         (ifreq^(-iFexp)) * ((1+(iFcent/ipfreq))^(-iXlow/12)) * ((1+(ipfreq/iFcent))^(-iXhigh/12))
          else
ipamp     =         ((max(1, iIndx1)*max(1, iIndx2))^(-iFexp)) * ((1+(iFcent/ipfreq))^(-iXlow/12)) * ((1+(ipfreq/iFcent))^(-iXhigh/12))
          endif
isumamp   =         isumamp + ipamp^2
          tablew    ifreq, iTindex, ifrqs
          tablew    ipamp, iTindex, iamps
idmp      =         exp ( - (ksmps/sr) * ifdamp * (ipfreq-iBase) )
          tablew    idmp, iTindex, idamp
; print iIndx1, iIndx2, ifreq, ipamp, idmp
iTindex   =         iTindex + 1
          endif
          loop_lt   iIndex2, 1, iDim, loop2
          loop_lt   iIndex1, 1, iDim, loop1
iNpart    =         iTindex

; Dampen higher partials over time:
kindex    =         0
loopk:
kamp1     table     kindex, iamps
kdmp1     table     kindex, idamp
          tablew    kamp1*kdmp1, kindex, iamps
          loop_lt   kindex, 1, iNpart, loopk

; Calculate vibrato and tremolo:
kVibo     lfo       kVib, kFvib
kTremo    lfo       kTrem, kFtrem

; Generate sound:
asig      adsynt2   0.5*iAmp/sqrt(isumamp)*(1.122018^kTremo), kBase*(1.059463^kVibo), -1, ifrqs, iamps, iNpart

; Calculate envelope:
kEnvraw   transegr  0, iAtt, 0, 1, 10-iAtt, (iAtt-10)/(iDec/((iBase/440)^iXdec)), iSus, iRel, -10, 0

; Modify envelope during release phase:
kStartRel init      0
          if krel==0 then
kEnv      =         kEnvraw
          else
          if kEnvraw==0 then
kEnv      =         0
          else
          if kStartRel==0 then
kStartRel =         kEnvraw
          endif
kEnv      =         (kEnvraw/kStartRel)^kEnvexp*kStartRel
          endif
          endif

; If used with reverb:
gaDry     =         gaDry + asig*kEnv

; If used without reverb:
; outs gaDry, gaDry

          endin

; This instrument sets the sliders from MIDI controls and controls the coupling of sliders:

          instr     2

kMvib     init      0    ; Modulator: Modulation vibrato
kMtrem    init      0    ; Modulator: Modulation tremolo
kFcouple  init      0    ; Mfcouple
kFvib     init      5    ; Frequency vibrato, 0.1 to 20
kFtrem    init      5    ; Frequency tremolo, 0.1 to 20
kXarat    init      0    ; Xarat 2, -0.99 to 0.99
kCCarat   init      0    ; Carat
kArat     init      1    ; Arat 2, 0.001 to 999

          if (kMvib!=0) then
kVibm     init      0    ; controller 1, 0 to 1

          endif

          if (kMtrem!=0) then
kTremm    init      0    ; controller 1, 0 to 5

          endif

          if (kFcouple!=0) then
kCfvib    changed   kFvib
          if (kCfvib==1) then

          endif
kCftrem   changed   kFtrem
          if (kCftrem==1) then

          endif
          endif

kCarat    changed   kArat
          if (kCarat==1) then

          endif

          if (kCCarat!=0) then
kXarat    init      0    ; controller 10, -0.99 to 0.99

          endif

kCxarat   changed   kXarat
          if (kCxarat==1) then

          endif

          endin

; This instrument adds the reverb:

          instr     10

kRoom     init      0.9  ; Room size, 0 to 1
kDamp     init      0.35 ; Damping, 0 to 1
kWet      init      0.5  ; Dry/wet, 0 to 1

aLrev, aRrev freeverb  gaDry, gaDry, kRoom, kDamp, sr, 0
kDry      =         1 - kWet
aLtot     =         kDry*gaDry + kWet*aLrev
aRtot     =         kDry*gaDry + kWet*aLrev

          outs      aLtot*.8, aRtot*.8

          clear     gaDry

          endin
</CsInstruments>
<CsScore>
i 2  0 36
i 10 0 36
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
