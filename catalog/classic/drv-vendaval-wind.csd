<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-vendaval-wind.csd: Vendaval
; Caio Jiacomini. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

          instr     Wooing
; CHNGET CHANNELS
kWooingVolume =         1           ; Wooing, 0 to 1
kCenterFrequency =         700      ; Wooing: Frequency, 200 to 1500
kWooingRangeMultiplier =         1  ; Wooing: Range, 1 to 5
kRateIntensity =         1          ; Wooing: Rate, 0.5 to 3
kBandwidth =         25             ; Wooing: Bandwidth, 1 to 100
kResonance =         0              ; Wooing: Resonance, 0 to 1

; PORTK
kWooingVolume portk     kWooingVolume, 0.02
kCenterFrequency portk     kCenterFrequency, 0.02
kBandwidth portk     kBandwidth, 0.02

; RANDOMIZATION
kWooing   jspline   75 * kWooingRangeMultiplier, .4 * kRateIntensity, 1.5 * kRateIntensity
kVolume   =         (kWooing/13)
kVolume   =         ampdb(kVolume)
kVolume   limit     kVolume, 1, 3

; BODY
aNoise    pinker
aNoiseBp  butterbp  aNoise, kCenterFrequency + kWooing, kBandwidth
aNoiseLp  moogladder aNoiseBp, kCenterFrequency + kWooing + kBandwidth, kResonance
aNoiseBalanced balance   aNoiseLp, aNoiseBp

aWooing   =         (aNoiseBalanced * kVolume) * kWooingVolume
          chnmix    aWooing, "GlobalMix"

          endin

          instr     Background
; CHNGET CHANNELS
kBackgroundVolume =         1       ; Background: Volume, 0 to 1
kBandwidth =         100            ; Background: Bandwidth, 100 to 250
kCenterFrequency =         400      ; Background: Frequency, 250 to 800
kJitterRangeMultiplier =         0.05 ; Background: Range, 1 to 3
kRateMultiplier =         1         ; Background: Rate, 0.5 to 3
kResonance =         0              ; Background: Resonance, 0 to 1

; PORTK
kBackgroundVolume portk     kBackgroundVolume, 0.02
kBandwidth portk     kBandwidth, 0.02
kCenterFrequency portk     kCenterFrequency, 0.02
kResonance portk     kResonance, 0.02

; RANDOMIZATION
kJitter   jspline   100 * kJitterRangeMultiplier, .2 * kRateMultiplier, 2 * kRateMultiplier
kVolume   =         (kJitter/13.1)
kVolume   =         ampdb(kVolume)
kVolume   limit     kVolume, 0.8, 1.4

; BODY
aNoise    noise     1, 0
aNoiseBp  butterbp  aNoise, kCenterFrequency + kJitter, kBandwidth
aNoiseLp  moogladder aNoiseBp, kCenterFrequency + kBandwidth + kJitter, kResonance
aNoiseBalanced balance   aNoiseLp, aNoiseBp

aBackground =         (aNoiseBalanced * kVolume) * kBackgroundVolume
          chnmix    aBackground, "GlobalMix"
          endin

          instr     Gusts
; CHNGET CHANNELS
kGustsVolume =         1            ; Gusts: Volume, 0 to 1
kFrequency =         400            ; Gusts: Frequency, 300 to 700
kRange    =         1.5             ; Gusts: Range, 1 to 4
kRate     =         1               ; Gusts: Rate, 0.5 to 3
kBandwidth =         100            ; Gusts: Bandwidth, 150 to 350
kResonance =         0              ; Gusts: Resonance, 0 to 1

; PORTK SMOOTHING
kGustsVolume portk     kGustsVolume, 0.02
kFrequency portk     kFrequency, 0.02
kBandwidth portk     kBandwidth, 0.02

; RANDOMIZATION
kJitter1  jspline   100 * kRange, 1 * kRate, 3 * kRate
kVolume   =         (kJitter1/30)
kVolume   =         ampdb(kVolume)
kVolume   limit     kVolume, 0.8, 1.3

kJitter2  jspline   .3, .4 * kRate, 1 * kRate
kLfo      lfo       .3, kJitter2 + .4, 4 ; kcps is a random value between .1 to .4

; BODY
aNoise    pinkish   1, 0, 4
aNoiseBp  butterbp  aNoise, (kFrequency + kJitter1) * kLfo, kBandwidth
aNoiseLp  moogladder aNoiseBp, kFrequency + kBandwidth + kJitter1, kResonance
aNoiseBalance balance   aNoiseLp, aNoiseBp

aGusts    =         (aNoiseBalance * kVolume) * kGustsVolume
          chnmix    aGusts, "GlobalMix"
          endin

          instr     Rumble
; CHNGET CHANNELS
kRumbleVolume =         0           ; Rumble volume, 0 to 1
kRumbleDistortion =         0       ; Distortion, 0 to 1
kRumbleCutoff =         200         ; Rumble cutoff, 60 to 200

; PORTK SMOOTHING
kRumbleVolume portk     kRumbleVolume, 0.02
kRumbleDistortion portk     kRumbleDistortion, 0.02
kRumbleCutoff portk     kRumbleCutoff, 0.02

; BODY
aNoise    pinker
aLp       lpf18     aNoise, kRumbleCutoff, 0, kRumbleDistortion

aRumble   =         aLp * kRumbleVolume
          chnmix    aRumble, "GlobalMix"
          endin

          instr     Mixer
; CHNGET CHANNELS
kGlobalVolume =         1           ; Global volume, 0 to 1
kGlobalCutoff =         10000       ; Global cutoff, 0 to 10000
aGlobalMix chnget    "GlobalMix"

; PORTK SMOOTHING
kGlobalVolume portk     kGlobalVolume, 0.02
kGlobalCutoff portk     kGlobalCutoff, 0.1

; BODY
aGlobalLp butterlp  aGlobalMix, kGlobalCutoff

aMixerSum =         aGlobalLp * kGlobalVolume
aMixerLimiter compress  aMixerSum, aMixerSum, -1, 87, 87, 100, 0.01, 0.01, .5
          chnmix    aMixerLimiter, "MixerOut"

          endin

          instr     Reverb
; CHNGET CHANNELS
kReverbMix =         0.2            ; Mix, 0 to 1
kReverbSize =         0.7           ; Size, 0 to 1
aMixerOut chnget    "MixerOut"

; PORTK SMOOTHING
kReverbMix portk     kReverbMix, 0.02
kReverbSize portk     kReverbSize, 0.02

; BODY
aDryHp    butterhp  aMixerOut, 150
aVerbL, aVerbR reverbsc  aDryHp, aDryHp, kReverbSize, 4000, 44100, 5

aOutL     ntrpol    aDryHp, aVerbL, kReverbMix
aOutR     ntrpol    aDryHp, aVerbR, kReverbMix
          chnmix    aOutL, "OutL"
          chnmix    aOutR, "OutR"

          endin

          instr     Master
; CHNGET CHANNELS
iAttackTime =         2             ; Envelope: Attack, 0.1 to 10
iDecayTime =         1              ; Envelope: Decay, 0.1 to 10
iSustainLevel =         1           ; Envelope: Sustain, 0 to 1
iReleaseTime =         2            ; Envelope: Release, 0.1 to 10

aOutL     chnget    "OutL"
aOutR     chnget    "OutR"

; BODY
aEnv      madsr     iAttackTime, iDecayTime, iSustainLevel, iReleaseTime
          outs      (aOutL * aEnv)*4.5, (aOutR * aEnv)*4.5

; CHANNEL CLEARING
          chnclear  "GlobalMix"
          chnclear  "MixerOut"
          chnclear  "OutL"
          chnclear  "OutR"

          endin
</CsInstruments>
<CsScore>
i "Wooing"     0 40
i "Background" 0 40
i "Gusts"      0 40
i "Rumble"     0 40
i "Mixer"      0 40
i "Reverb"     0 40
i "Master"     0 40
e
</CsScore>
</CsoundSynthesizer>
