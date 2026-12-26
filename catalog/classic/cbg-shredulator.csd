<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-shredulator.csd: Shredulator
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by host

          opcode    SHREDULATOR_LAYER, a, kkkkkkkikkp
kMaxDelay, kDepth, kRate, kGranulation, kTranspose, kTransRand, kTime, iHandle1, kFeedback, kPrePost, iCount xin
kDly1     randomh   0, i(kMaxDelay)*kDepth, kRate, 1   ; delay time
kAmp1     trandom   changed(kDly1), -kGranulation*60, 0
kTranspose1_2 trandom   changed(kDly1), kTranspose-(2*kTranspose*kTransRand), kTranspose
fsigOut   pvsbufread kTime-kDly1, iHandle1             ; read from buffer
fsigGran  pvsgain   fsigOut, ampdbfs(kAmp1)
fScale    pvscale   fsigGran, semitone(kTranspose1_2)
fsigFB    pvsgain   fScale, kFeedback                  ; create feedback signal for next pass
          if kPrePost==1 then
aDly      pvsynth   fsigGran                           ; resynthesise read buffer output
          else
aDly      pvsynth   fScale                             ; resynthesise read buffer output
          endif
          xout      aDly
          endop

          instr     1
kMaxDelay init      3.7                                ; Delay: Maximum delay, 0.1 to 8

kSemitones init      5                                 ; Transpose: Semitones, -12 to 12
kCents    init      0                                  ; Transpose: Cents, -100 to 100
kTransRand init      0.35                              ; Transpose: Randomize, 0 to 1
kDepth    init      0.2                                ; Delay: Depth, 0 to 1
kRate     init      10                                 ; Delay: Rate, 0.1 to 500
kTranspose =         kSemitones + kCents*0.01
kFeedback init      0.5                                ; Delay: Feedback, 0 to 1
kWidth    init      1                                  ; Output: Width, 0 to 1
kDryWetMix init      1                                 ; Output: Dry/wet mix, 0 to 1
kLevel    init      1                                  ; Output: Level, 0 to 1
kFFTindex init      4                                  ; Delay: FFT size, 1 to 6: 128 | 256 | 512 | 1024 | 2048 | 4096

kGranulation init      0.2                             ; Delay: Granulation, 0 to 1
kPrePost  init      2                                  ; Transpose: Pre/post, 1 to 2: Pre | Post

iFFTsizes[] fillarray 128, 256, 512, 1024, 2048, 4096  ; array of FFT size values

; aL        diskin    "JAG.wav",1,0,1                                         ; read in sound file
; aL        poscil    0.4,300
; aR        =        aL
aL        diskin2   "fox.wav", 1, 0, 1                 ; the live input
aR        =         aL

          if changed(kMaxDelay,kFFTindex)==1 then
          reinit    RESTART
          endif
RESTART:

iFFTsize  =         iFFTsizes[i(kFFTindex)-1]          ; retrieve FFT size value from array

fsigInL   pvsanal   aL, iFFTsize, iFFTsize/4, iFFTsize, 1 ; FFT analyse audio
fsigInR   pvsanal   aR, iFFTsize, iFFTsize/4, iFFTsize, 1 ; FFT analyse audio
fsigFB    pvsinit   iFFTsize                           ; initialise feedback signal
fsigMixL  pvsmix    fsigInL, fsigFB                    ; mix feedback with input
fsigMixR  pvsmix    fsigInR, fsigFB                    ; mix feedback with input

iHandle1, kTime pvsbuffer fsigMixL, i(kMaxDelay)       ; create a circular fsig buffer

kLayers   =         1

aDly      SHREDULATOR_LAYER kMaxDelay, kDepth, kRate, kGranulation, kTranspose, kTransRand, kTime, iHandle1, kFeedback, kPrePost, i(kLayers)
aMix      ntrpol    aL, aDly, kDryWetMix               ; dry/wet audio mix
          outs      aMix*kLevel, aMix*kLevel*(1-kWidth)

iHandle2, kTime pvsbuffer fsigMixR, i(kMaxDelay)       ; create a circular fsig buffer
aDly      SHREDULATOR_LAYER kMaxDelay, kDepth, kRate, kGranulation, kTranspose, kTransRand, kTime, iHandle2, kFeedback, kPrePost, i(kLayers)
aMix      ntrpol    aR, aDly, kDryWetMix               ; dry/wet audio mix
          outs      aMix*kLevel*(1-kWidth), aMix*kLevel

          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
