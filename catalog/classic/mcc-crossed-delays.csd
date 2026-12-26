<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-crossed-delays.csd: Two Delays That Feed Each Other
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkDivs[]  fillarray 1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64, 96, 128

          opcode    FreqShifterSimple, a, aki ; SIMPLE FREQUENCY SHIFTER
asig, kfshift, ifn xin               ; READ IN INPUT ARGUMENTS
areal, aimag hilbert   asig          ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
asin      oscili    1, kfshift, ifn, 0
acos      oscili    1, kfshift, ifn, 0.25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
ares      =         (amod1 - amod2)  ; MIX OUTPUTS (INVERTED WITH RESPECT TO EACH OTHER)
          xout      ares             ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

gisine    ftgen     0, 0, 131072, 10, 1

          instr     1
; aSig  diskin2 "808loopMono.wav",1,0,1
; ilen  filelen "808loopMono.wav"
; klen  init ilen

kbpm      chnget    "HOST_BPM"
kClockSource init      1             ; Delays: Clock source, 1 to 2: Cabbage | Host

          if kClockSource==1 then    ; if internal clock source has been chosen...
ktempo    =         60               ; Delays: Tempo, 20 to 500
          else
ktempo    chnget    "bpm"            ; tempo taken from host BPM
ktempo    limit     ktempo, 20, 500  ; limit range of possible tempo values. i.e. a tempo of zero would result in a delay time of infinity.
          endif

aL        diskin2   "fox.wav", 1, 0, 1 ; the live input
aR        =         aL
klen      =         60*2/ktempo

kMix      init      0.5              ; Delays: Mix, 0 to 1
kFeedback init      0.5              ; Delays: Feedback, 0 to 3
kModOnOff init      1                ; Modulation: On
kFreq1    init      200              ; Modulation: Frequency 1, -6000 to 6000
kFreq2    init      333              ; Modulation: Frequency 2, -6000 to 6000
kDiv1     init      4                ; Delays: Subdivision 1, 1 to 14: 1/1 | 1/2 | 1/3 | 1/4 | 1/6 | 1/8 | 1/12 | 1/16 | 1/24 | 1/32 | 1/48 | 1/64 | 1/96 | 1/128
kDiv2     init      3                ; Delays: Subdivision 2, 1 to 14: 1/1 | 1/2 | 1/3 | 1/4 | 1/6 | 1/8 | 1/12 | 1/16 | 1/24 | 1/32 | 1/48 | 1/64 | 1/96 | 1/128
kModType  init      2                ; Modulation: Type, 1 to 2: Ring Mod. | Freq.Shift

aTap1, aTap2 init      0

aBuf      delayr    60*2/20
aTap1     deltapi   klen/gkDivs[kDiv1]
aMod1     poscil    1, kFreq1
          if kModOnOff==1 then
          if kModType==1 then
aTap1     *=        aMod1
          else
aTap1     FreqShifterSimple aTap1, kFreq1, gisine
          endif
          endif
          delayw    aL + (aTap2 * kFeedback)

aBuf      delayr    60*2/20
aTap2     deltapi   klen/gkDivs[kDiv2]
aMod2     poscil    1, kFreq2
          if kModOnOff==1 then
          if kModType==1 then
aTap2     *=        aMod2
          else
aTap2     FreqShifterSimple aTap2, kFreq2, gisine
          endif
          endif
          delayw    aR + (aTap1 * kFeedback)

          if kFeedback>1 then
aTap1     clip      aTap1, 0, 0dbfs, 0dbfs
aTap2     clip      aTap2, 0, 0dbfs, 0dbfs
          endif

kPan1     init      0                ; Output: Pan 1, 0 to 1
kPan2     init      1                ; Output: Pan 2, 0 to 1
kLevel    init      1                ; Output: Level, 0 to 1

aMixL     ntrpol    aL, aTap1*(1-kPan1) + aTap2*(1-kPan2), kMix
aMixR     ntrpol    aR, aTap1*kPan1 + aTap2*kPan2, kMix
          outs      aMixL*kLevel, aMixR*kLevel
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
