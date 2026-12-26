<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-vibraphone.csd: Vibraphone
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; initial position of controller

; UDO that defines a single mode partial (recursive according to members in function table)
          opcode    ModePartial, a, aiikio
aImp, iCPS, iBSus, kSus, iRatios, iCount xin                    ; read in variables
iCPSL     =         iCPS * table:i(iCount, iRatios)             ; derive freq value for this partial
iQL       =         table:i(iCount, iRatios+1)*2                ; derive Q value for this partial
idBL      =         table:i(iCount, iRatios+2)                  ; derive dB value for this partial

aMode     mode      aImp*ampdbfs(idBL), iCPSL, iQL * kSus * iBSus ; create mode filter
          if iCount < ftlen(iRatios) then                       ; if more partials are needed...
aMix      ModePartial aImp, iCPS, iBSus, kSus, iRatios, iCount+1 ; conditionally call UDO again
          endif
          xout      aMode + aMix                                ; mix subsequent partials with partials form this recursion and send back to caller instrument
          endop

; function tables containing modal ratios, Q values and dB values
; Must be in this order: Ratios, Qs, Amps(dBs)
; Must all contain the same number of members
giVibesRatios ftgen     0, 0, 0, -2, 174.614/174.614, 523.842/174.614, 698.456/174.614, 1966/174.614, 3477/174.614, \
                      3687/174.614, 4641/174.614, 5818/174.614, 6651/174.614, 8888/174.614, 11387/174.614
giVibesQs ftgen     0, 0, 0, -2, 3000, 3000, 2000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000
giVibesdBs ftgen     0, 0, 0, -2, -15, -30, -18, -11, -25, -19, -20, -22, -25, -26, -27

; damper pedal envelope
giEnv     ftgen     0, 0, 4096, 16, 0, 128, 4, 1, 4096-128, -4, 0

          instr     1

iCPS      =         cpsmidinn(p4)                               ; read in MIDI note pitch in cycles per second
iVel      =         1*(p5/127)                                  ; read in MIDI velocity

; Mallet
iMalletMix =         2                                          ; Mallet: Prominence, 0 to 4
iVel      =         iVel * 0.8 + 0.2                            ; map velocity range
iMSize    =         2 ^ ( (0.5 * 2) - 1)                        ; read in mallet size widget and remap the value
kEnv      expon     1, 0.01 * iMSize, 0.001                     ; a quickly decaying amplitude envelope for the impulse sound
aImp      rand      kEnv * iVel ^ 2 * 0.3 * ampdbfs(rnd:i(3))   ; generate some noise
aImp      buthp     aImp, iCPS * 0.5                            ; remove some low frequencies
iMHardness =         0.75                                       ; Mallet: Hardness, 0 to 1
iCF       =         (iMHardness*5) + 7.5 + rnd:i(0.5)           ; lowpass filter cutoff frequency for mallet sound, controls nature of mallet/beater
aImp      butlp     aImp * ampdbfs((1-iMHardness)*16), cpsoct(iCF) * iVel ^ 3 ; remove high frequencies according to the note velocity

; Pedal Damper Noise
kRMS      init      0
          if trigger:k(release:k(),0.5,0)==1 then
kRelRMS   =         kRMS
          endif
iPTime    =         0.1                                         ; Pedal: Time, 0.01 to 0.2
iPMix     =         1                                           ; Pedal: Noise, 0 to 4
aRelIndx  linsegr   0, iPTime, 1
aRelEnv   tablei    aRelIndx, giEnv, 1, 0, 0
aRel      rand      aRelEnv
aRel      butlp     aRel, 200
aRel      buthp     aRel, 80
aRel      *=        kRelRMS * iPMix

; Bars
iBSus     =         0                                           ; Bars: Sustain, -2 to 2
iBSus     =         2^iBSus
iBRel     =         0.01                                        ; Bars: Release, 0.005 to 0.05
kBLev     init      1                                           ; Bars: Level, 0 to 2
kSus      linsegr   1, 0.1, iBRel                               ; damping upon note release
          xtratim   (174.614*iBRel*iBSus)/(iCPS*0.01) + 0.1     ; extend duration to allow note releases to complete
; call mode partials... (a recursive UDO)
aMix      ModePartial aImp + aRel, iCPS, iBSus, kSus, giVibesRatios
aMix      +=        aImp * iMalletMix                           ; mix in the mallet sound
aMix      *=        a(kBLev)
kRMS      rms       aMix

; slightly pan notes according to their note number
iPan      =         (p4 / 127) * 0.7 + 0.15
aL        =         aMix * (1 - iPan)
aR        =         aMix * iPan

; send some signal to the reverb instrument
          chnmix    aL, "SendL"                                 ; some some signal to the reverb instrument using a named 'channel'
          chnmix    aR, "SendR"

          endin

          instr     2                                           ; vibrato, reverb and audio output
; read in sent audio
aL        chnget    "SendL"
aR        chnget    "SendR"
; clear channels
          chnclear  "SendL"
          chnclear  "SendR"

; modulation controller (mod wheel)
kVibrato  =         0                                           ; Vibrato: Vibrato, 0 to 1
kVDepth   init      0.5                                         ; Vibrato: Depth, 0.2 to 1
kVRate    init      4.2                                         ; Vibrato: Rate, 0.5 to 11

kMod      init      0                                           ; controller 1, 0 to 1
          if changed:k(kMod)==1 then
          chnset    kMod, "Vibrato"
          endif
; smooth changes made to the mod wheel
kVibrato  port      kVibrato, 0.05, 0
; modulation (Vibrato function
aMod      poscil    kVibrato, kVRate*kVibrato
aTrm      =         (aMod*kVDepth) + 1
aL        *=        aTrm
aR        *=        aTrm

; Doppler
kDep      =         0.0001
aDop      =         (aMod*kDep) + kDep + ksmps/sr

aBufL     delayr    ksmps/sr + 0.001
aTapL     deltapi   aDop
          delayw    aL

aBufR     delayr    ksmps/sr + 0.001
aTapR     deltapi   aDop
          delayw    aR

          outs      aTapL*2.4, aTapR*2.4

; reverb
kRDist    init      0.6                                         ; Room: Distance, 0 to 1
kRSize    init      0.4                                         ; Room: Size, 0.3 to 0.7
kRColour  init      3000                                        ; Room: Colour, 500 to 8000

aL, aR    reverbsc  aTapL * kRDist, aTapR * kRDist, kRSize, kRColour ; stereo reverb
          outs      aL*2.4, aR*2.4

          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...
i 2 0 36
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
