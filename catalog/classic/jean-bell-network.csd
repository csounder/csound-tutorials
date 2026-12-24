<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-bell-network.csd: The Sounds of the Old Telephone Network
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_scene_bell_mf, a, S
Skey      xin

; Set up basic variables
kFreq1    init      0
kFreq2    init      0

; Set up ftables with the necessary frequencies
iFreq1    ftgenonce 0, 0, 13, -2, 1100, 1300, 700, 700, 900, 700, 900, 1100, 700, 900, 1100, 1300, 1500
iFreq2    ftgenonce 0, 0, 13, -2, 1700, 1700, 900, 1100, 1100, 1300, 1300, 1300, 1500, 1500, 1500, 1500, 1700

; Create a sine wave
iSine     ftgenonce 0, 0, 32768, 10, 1

; Check key and set frequencies
          if (strcmp(Skey, "KP") == 0) then
kFreq1    table     0, iFreq1, 0
kFreq2    table     0, iFreq2, 0
          elseif (strcmp(Skey, "KP2") == 0) then
kFreq1    table     1, iFreq1, 0
kFreq2    table     1, iFreq2, 0
          elseif (strcmp(Skey, "1") == 0) then
kFreq1    table     2, iFreq1, 0
kFreq2    table     2, iFreq2, 0
          elseif (strcmp(Skey, "2") == 0) then
kFreq1    table     3, iFreq1, 0
kFreq2    table     3, iFreq2, 0
          elseif (strcmp(Skey, "3") == 0) then
kFreq1    table     4, iFreq1, 0
kFreq2    table     4, iFreq2, 0
          elseif (strcmp(Skey, "4") == 0) then
kFreq1    table     5, iFreq1, 0
kFreq2    table     5, iFreq2, 0
          elseif (strcmp(Skey, "5") == 0) then
kFreq1    table     6, iFreq1, 0
kFreq2    table     6, iFreq2, 0
          elseif (strcmp(Skey, "6") == 0) then
kFreq1    table     7, iFreq1, 0
kFreq2    table     7, iFreq2, 0
          elseif (strcmp(Skey, "7") == 0) then
kFreq1    table     8, iFreq1, 0
kFreq2    table     8, iFreq2, 0
          elseif (strcmp(Skey, "8") == 0) then
kFreq1    table     9, iFreq1, 0
kFreq2    table     9, iFreq2, 0
          elseif (strcmp(Skey, "9") == 0) then
kFreq1    table     10, iFreq1, 0
kFreq2    table     10, iFreq2, 0
          elseif (strcmp(Skey, "0") == 0) then
kFreq1    table     11, iFreq1, 0
kFreq2    table     11, iFreq2, 0
          elseif (strcmp(Skey, "ST") == 0) then
kFreq1    table     12, iFreq1, 0
kFreq2    table     12, iFreq2, 0
          endif

; Set up volume envelope
          if ((strcmp(Skey, "KP") == 0) || (strcmp(Skey, "KP2") == 0)) then
kAmpEnv   linseg    .5, .11, .5, 0, 0, .055, 0
          else
kAmpEnv   linseg    .5, .055, .5, 0, 0, .055, 0
          endif

; Create the audio signals
aFreq1    oscil     1, kFreq1, iSine
aFreq2    oscil     1, kFreq2, iSine
aOut      =         (aFreq1 + aFreq2) * kAmpEnv

          xout      aOut
          endop

          opcode    m_scene_bell_noise, a, kkkk
kBleed, kBass, kBuzz, kType xin

; Generate a sine wave
isine     ftgenonce 0, 0, 32768, 10, 1

; Initialise audio output signal
aOut      init      0

          if (kType == 0) then    ; local
; Set up basic variables from parameters
kBleedVolume =         .05 * kBleed
kBassVolume linlin    kBass, 0.1, 0.3
kBuzzVolume linlin    kBuzz, .1, .22
kHissVolume linlin    kBuzz, .03, .07
kBuzzHp   linlin    kBuzz, 3840, 5760

; Trunk bleed
aBleed1   oscil     kBleedVolume, 1540, isine
aBleed2   oscil     kBleedVolume, 1530, isine

; L ine buzzing
aBuzzLow  buzz      kBassVolume, 120, 2, isine
aBuzzHigh mpulse    kBuzzVolume, 1/120

; Hissing
aResNoise wguide1   fractalnoise(kHissVolume, 0), 120, 3840, .7

; Combine the signals and apply filtering
aHighpass butterhp  (aResNoise + aBuzzHigh + aBleed1 + aBleed2), kBuzzHp
aHighpassBuzz butterhp  aBuzzLow, 120
aLowpass  butterlp  aHighpass, 9000
aOut      =         aLowpass + aHighpassBuzz
          else                    ; long distance
kHighpass linlin    kBass, 3200, 1600
kBleedVolume linlin    kBleed, .02, .1
kBuzzVolume linlin    kBuzz, .05, .15
kBeepVolume linlin    kBleed, 0, .25

; Create noise/hiss
aNoise    fractalnoise .25, 1

; Bleed of the 2600Hz whistle
aBleed    oscili    kBleedVolume, 2600, isine

; Buzzing derived from the noise
aBuzz     wguide1   aNoise*kBuzzVolume, 120, 4000, .8

; Bleed from other ringing tone(s)
kGate     loopseg   .2, 0, 0, kBeepVolume, 1, kBeepVolume, 0, 0, 4, 0
aModulator vco2      1, 40, 4, .1
aBeep     oscil     aModulator*kGate, 420, isine

; Filter all signals
aBandpass zdf_2pole (aNoise + aBuzz + aBleed + aBeep), 1600, 3, 2
aLowpass  zdf_2pole aBandpass, 2000, .5, 0
aOut      zdf_2pole aLowpass, kHighpass, .5, 1

          endif

; Output the audio
          xout      aOut
          endop

          opcode    m_scene_bell_pd, a, kkk
kDigit, kQuality, kStyle xin

; Calculate values from parameters
kLowpassFreq linlin    kQuality, 2000, 8000

; Set up volume envelope matching the dialed digit
          if (i(kDigit) == 0) then
iLength   =         1
          else
iLength   =         i(kDigit) * .1
          endif

          if (iLength > p3) then  ; not enough time
          xtratim   (iLength - p3)
          endif

; Set pulse tone and adjust maximum volume
          if (i(kStyle) == 0) then
iShape    =         2
iVolume   =         .53
          else
iShape    =         4
iVolume   =         1.3
          endif

kAmpEnv   linseg    iVolume, (iLength - .001), iVolume, .001, 0

; Set up ftable for the pulse gating and the gate
iPuls     ftgenonce 0, 0, 4096, 7, 1, 511, 1, 1, 0, 3584, 0
kGate     oscil     .9, 10, iPuls
aPuls     vco2      kGate*kAmpEnv, 60, iShape, .05
aLowpass  butterlp  aPuls, kLowpassFreq
aOut      butterhp  aLowpass, 200
          xout      aOut
          endop

          opcode    m_scene_bell_phone, a, akk
aInput, kBandwidth, kQuality xin

; Create a sine wave
iSine     ftgenonce 0, 0, 32768, 10, 1

; Calculate values from parameters
kHighpass linlin    kBandwidth, 2500, 500
kLowpass  linlin    kBandwidth, 500, 4000
kVolume   linlin    kBandwidth, 10, 1
kDipFreq  linlin    kQuality, 1600, 800
kDipLevel linlin    kQuality, .9, -.7
kDistort  linlin    kQuality, .5, 0

; Distort the signal
aDistort  distort   aInput, kDistort, iSine

; Highpass filter the input
aHighpass zdf_2pole aDistort*kVolume, kHighpass, 1, 1
aLowpass  zdf_2pole aHighpass, kLowpass, 1, 0
aPeak     pareq     aLowpass, kDipFreq, kDipLevel, .4

aOut      limit     aPeak, -1, 1

          xout      aOut
          endop

          opcode    m_scene_bell_tone, a, S
Stone     xin

; Generate a sine wave
iSine     ftgenonce 0, 0, 32768, 10, 1

          if (strcmp(Stone, "dial") == 0) then
aModulator vco2      1, 120, 4, .07
aOut      oscil     aModulator, 600, iSine
          elseif (strcmp(Stone, "ring") == 0) then
kGate     loopseg   1/6, 0, 0, 1, 2, 1, 0, 0, 4, 0, 0
aModulator vco2      1, 40, 4, .1
aOut      oscil     kGate*aModulator, 420, iSine
          elseif (strcmp(Stone, "busy") == 0) then
kGate     loopseg   1, 0, 0, 1, .5, 1, 0, 0, .5, 0, 0
aModulator vco2      1, 120, 4, .07
aOut      oscil     kGate*aModulator, 600, iSine
          elseif (strcmp(Stone, "con") == 0) then
kGate     linseg    1, .02, 1, 0, 0
aOut      oscili    kGate, 2600, iSine
          elseif (strcmp(Stone, "click") == 0) then
kGate     linseg    .2, .01, .2, 0, 0
aNoise    fractalnoise kGate, 2
aOut      butterlp  aNoise, 1000
          endif

; Output
          xout      aOut
          endop

; Produce a single multifrequency tone, these were used for internal network
; routing purposes
; p4 = iTone, p5 = SoutputChannel
          instr     Play_MF
iTone     init      p4
Schannel  strget    p5

          if iTone == 0 then
aTone     m_scene_bell_mf "0"
          elseif iTone == 1 then
aTone     m_scene_bell_mf "1"
          elseif iTone == 2 then
aTone     m_scene_bell_mf "2"
          elseif iTone == 3 then
aTone     m_scene_bell_mf "3"
          elseif iTone == 4 then
aTone     m_scene_bell_mf "4"
          elseif iTone == 5 then
aTone     m_scene_bell_mf "5"
          elseif iTone == 6 then
aTone     m_scene_bell_mf "6"
          elseif iTone == 7 then
aTone     m_scene_bell_mf "7"
          elseif iTone == 8 then
aTone     m_scene_bell_mf "8"
          elseif iTone == 9 then
aTone     m_scene_bell_mf "9"
          elseif iTone == 10 then
aTone     m_scene_bell_mf "KP"
          elseif iTone == 11 then
aTone     m_scene_bell_mf "KP2"
          elseif iTone == 12 then
aTone     m_scene_bell_mf "ST"
          endif
          chnmix    aTone*.01, Schannel
          endin

; Dial multiple MF tones (see Play_mf for details)
; p4 = iToneLength, p5 = iInterval, p6 = SoutputChannel
          instr     Dial_mf
iInterval init      p5
          if p4 >= (iInterval * .9) then
iLength   init      iInterval * .9
          else
iLength   init      p4
          endif
Schannel  strget    p6

; Set up random number generator
kTrigger  metro     1/iInterval
kRandom   randh     6.5, 1/iInterval
kMFIndex  init      0

          if kTrigger != 0 then
kMFIndex  =         int(kRandom + 6.5)
          schedulek "Play_MF", 0, iLength, kMFIndex, Schannel
          endif
          endin

; Play a progress tone
; p4 = Stone, p5 = Schannel
          instr     Play_Tone
Stone     init      p4
Schannel  strget    p5
aTone     m_scene_bell_tone Stone
          chnmix    aTone*.4, Schannel
          endin

; Dial one digit (with pulse dial)
; p4 = iDigit, p5 = Schannel
          instr     Play_pd
iDigit    init      p4
Schannel  strget    p5

aTone     m_scene_bell_pd iDigit, .5, 1
          chnmix    aTone*.7, Schannel
          endin

; Dial a Number based, on an ftable
; p4 = iNumberFt, p5 = Schannel
          instr     Dial_pd
iNumberFt init      p4
Schannel  strget    p5
iDigits   =         ftlen(iNumberFt)

; Dial the number
iIndex    init      0
          while iIndex < iDigits do
iCurDigit tab_i     iIndex, iNumberFt, 0
          schedule  "Play_pd", (iIndex * 1.1), 1.1, iCurDigit, Schannel
iIndex    +=        1
          od
          turnoff
          endin

; Play general line noise
; p4 = iType, p5 = Schannel
          instr     Play_noise
iType     init      p4
Schannel  strget    p5

aTone     m_scene_bell_noise .5, .1, .8, iType
          chnmix    aTone*.5, Schannel
          endin

; Play audiofile
; p4 = SaudioFile, p5 = iVolume, p6 = Schannel
          instr     PlayFile
Sfile     init      p4
iVolume   init      p5
Schannel  strget    p6

aSound    soundin   Sfile
          chnmix    aSound*iVolume, Schannel
          endin

; Play a channel unprocessed
; p4 = Schannel
          instr     Play
Schannel  init      p4

aSound    chnget    Schannel
          chnclear  Schannel
          outs      aSound*.85, aSound*.85
          endin

; Play a channel through a phone speaker
; p4 = Schannel
          instr     Play_phone
Schannel  init      p4

aSound    chnget    Schannel
          chnclear  Schannel
aOut      m_scene_bell_phone aSound, .5, .5
          outs      aOut*.85, aOut*.85
          endin
</CsInstruments>
<CsScore>
f 1 0 -11 -2 0 8 0 0 1 5 0 7 0 9 0

i "Play_phone" 0    -1   "Phone"
i "Play"       0    -1   "Clean"
i "Play_noise" 0    7.4  0          "Phone"
i "Play_Tone"  7.4  .1   "click"    "Phone"
i "Play_noise" 7.5  43.8 1          "Phone"
i "Play_Tone"  0    3    "dial"     "Phone"
i "Dial_pd"    3    .1   1          "Phone"
i "Dial_mf"    7    7    .1         .12     "Phone"
i "Play_Tone"  15.2 .1   "click"    "Phone"
i "Play_Tone"  15.3 12   "ring"     "Phone"
i "Play_Tone"  27.3 .1   "con"      "Phone"
i "PlayFile"   27.4 1.9  "out1.wav" .8      "Phone"
i "PlayFile"   29.3 2.5  "out2.wav" .8      "Clean"
i "PlayFile"   31.8 4.4  "out3.wav" .8      "Phone"
i "PlayFile"   36.2 10.2 "out4.wav" .8      "Clean"
i "PlayFile"   46.4 2.4  "out5.wav" .8      "Phone"
i "PlayFile"   48.8 2.3  "out6.wav" .8      "Clean"
i "Play_Tone"  51.1 .1   "con"      "Phone"
i "Play_Tone"  51.3 8    "busy"     "Phone"
i "Play_noise" 51.3 8    0          "Phone"
e
</CsScore>
</CsoundSynthesizer>
