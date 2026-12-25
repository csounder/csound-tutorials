<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lst-random-walk.csd: Tones on a Random Walk
; Richard Boulanger. From The Csound Catalog: Last Finds. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Frequencies Table
giSolfeggio ftgen     1, 0, 8, -2, 396, 417, 528, 639, 741, 852

          instr     1
; ; GENERATIVE LOGIC: RANDOM WALK
kTrigger  metro     random:k(0.125, 0.25)
kIndex    init      2

          if kTrigger == 1 then
kStep     =         floor(random:k(-1, 2))
kIndex    =         limit(kIndex + kStep, 0, 5)
          endif

kTargetFreq table     kIndex, giSolfeggio
kFreq     portk     kTargetFreq, 2.0

; ; AUDIO GENERATION & SEA LFO
kSeaLFO   oscil     0.3, 0.08
kAmp      =         0.4 + kSeaLFO

kMod      oscil     0.2, 0.2
aSig      vco2      kAmp, kFreq, 2, 0.5 + kMod
aFiltered moogladder aSig, kFreq * 2, 0.3

; ; REAL STANDARD CHORUS (Fixed Syntax)
; Left Channel Variable Delay
aModL     oscil     0.003, 0.5    ; LFO for delay time modulation
aDel1     delayr    0.05          ; Establish 50ms delay line
aChoL     deltapi   0.02 + aModL  ; Read from line with interpolated tap
          delayw    aFiltered     ; Write source audio into the line

; Right Channel Variable Delay
aModR     oscil     0.003, 0.33   ; Slightly different LFO rate for stereo spread
aDel2     delayr    0.05          ; Establish 50ms delay line
aChoR     deltapi   0.02 + aModR  ; Read from line
          delayw    aFiltered     ; Write source audio into the line

; ; REVERB & OUTPUT
aL, aR    reverbsc  aChoL, aChoR, 0.85, 10000

          outs      ((aFiltered * 0.4) + (aL * 0.6))*.67, ((aFiltered * 0.4) + (aR * 0.6))*.67

          endin
</CsInstruments>
<CsScore>
i 1 0 40  ; as long as you like
e
</CsScore>
</CsoundSynthesizer>
