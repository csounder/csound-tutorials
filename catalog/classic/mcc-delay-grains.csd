<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-delay-grains.csd: Every Grain with Its Own Delay
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2013)

; window functions
giwfn1    ftgen     0, 0, 131072, 9, .5, 1, 0             ; HALF SINE
giwfn2    ftgen     0, 0, 131072, 7, 0, 3072, 1, 128000, 0 ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn3    ftgen     0, 0, 131072, 16, 0, 3072, 0, 1, 128000, -2, 0 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn4    ftgen     0, 0, 131072, 7, 0, 3536, 1, 124000, 1, 3536, 0 ; GATE - WITH ANTI-CLICK RAMP UP AND RAMP DOWN SEGMENTS
giwfn5    ftgen     0, 0, 131072, 7, 0, 128000, 1, 3072, 0 ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn6    ftgen     0, 0, 131072, 5, .001, 128000, 1, 3072, 0.001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn7    ftgen     0, 0, 131072, 20, 2, 1                ; HANNING WINDOW
giwindows ftgen     0, 0, 8, -2, giwfn7, giwfn1, giwfn2, giwfn3, giwfn4

giBufL    ftgen     0, 0, 1048576, -2, 0                  ; function table used for storing audio
giBufR    ftgen     0, 0, 1048576, -2, 0                  ; function table used for storing audio

gigaussian ftgen     0, 0, 4096, 20, 6, 1, 1              ; a gaussian distribution

gaGMixL, gaGMixR init      0                              ; initialise stereo grain signal

          instr     1                                     ; grain triggering instrument
kGSize1   init      0.01                                  ; Set 1: G size, 0.005 to 2
kGSize2   init      0.01                                  ; Set 2: G size, 0.005 to 2
kDens     init      50                                    ; Density, 0.2 to 2000
kDly1     init      0.01                                  ; Set 1: Delay, 0 to 5
kDly2     init      0.01                                  ; Set 2: Delay, 0 to 5
kTrns1    init      0                                     ; Set 1: Transpose, -12 to 12
kTrns2    init      0                                     ; Set 2: Transpose, -12 to 12
kPanSpread init      0.5                                  ; Pan spread, 0 to 1
kAmpSpread init      0.5                                  ; Amplitude: Spread, 0 to 1
kFiltSpread init      0.5                                 ; Filter spread, 0 to 1
kreverse  init      0                                     ; Reversal probability, 0 to 1
kampdecay init      0.5                                   ; Amplitude: Decay, 0 to 1
kwindow   init      1                                     ; Window, 1 to 5: Hanning | Half Sine | Decay 1 | Decay 2 | Gate
kDlyDst   init      1                                     ; Delay distribution, 1 to 3: Exp. | Lin. | Log
kmix      init      1                                     ; Mix, 0 to 1
klevel    init      1                                     ; Level, 0 to 2

aL        diskin2   "fox.wav", 1, 0, 1                    ; the live input
aR        =         aL
          outs      aL*klevel*(1-kmix), aR*klevel*(1-kmix)

; WRITE TO BUFFER TABLES
ilen      =         ftlen(giBufL)                         ; table length (in samples)
aptr      phasor    sr/ilen                               ; phase pointer used to write to table
aptr      =         aptr*ilen                             ; rescale pointer according to table size
          tablew    aL, aptr, giBufL                      ; write audio to table
          tablew    aR, aptr, giBufR                      ; write audio to table
kptr      downsamp  aptr                                  ; downsamp pointer to k-rate

ktrig     metro     kDens                                 ; grain trigger

; GRAIN SIZE
kGSize    random    0, 1                                  ; random value 0 - 1
; kGSize expcurve kGSize,50 ; exponentially redistribute range 0 - 1
kMinGSize min       kGSize1, kGSize2                      ; find minimum grain size limit
kMaxGSize max       kGSize1, kGSize2                      ; find maximum grain size limit
kGSize    scale     kGSize, kMaxGSize, kMinGSize          ; rescale random value according to minimum and maximum limits

; DELAY TIME
kDly      random    0, 1                                  ; uniform random value 0 - 1
          if kDlyDst=1 then                               ; if delay time distribution is exponential
kDly      expcurve  kDly, 100                             ; exponential distrubution range 0 - 1
          elseif kDlyDst=3 then                           ; .. or if logarithmic
kDly      logcurve  kDly, 100                             ; exponential distrubution range 0 - 1
          endif                                           ; (other linear so do not alter)
          if kDly1=kDly2 then
kMinDly   =         kDly1                                 ; delays can't be the same value!!
kMaxDly   =         kDly2+0.001
          else
kMinDly   min       kDly1, kDly2                          ; find minimum delay time limit
kMaxDly   max       kDly1, kDly2                          ; find maximum delay time limit
          endif

ioffset   =         1/sr                                  ; delay offset (can't read at same location as write pointer!)
kDly      scale     kDly, kMaxDly, kMinDly                ; distribution rescaled to match the user defined limits

; CALL GRAIN
; p1 p2         p3     p4   p5         p6       p7   p8              p9             p10       p11         p12     p13        p14         p15    p16
          schedkwhen ktrig, 0, 0, 2, kDly+0.0001, kGSize, kptr, kPanSpread, kreverse, kDly, kMinDly+ioffset, \
                      kMaxDly+0.0001, kampdecay, klevel*kmix, kwindow, kAmpSpread, kFiltSpread, kTrns1, \
                      kTrns2 ; call grain instrument
          endin

          instr     2                                     ; grain instrument
iGStart   =         p4                                    ; grain start position (in samples)
ispread   =         p5                                    ; random panning spread
ireverse  =         (rnd(1)>p6?1 : -1)                      ; decide fwd/bwd status
iwindow   table     p12-1, giwindows                      ; amplitude envelope shape for this grain

; AMPLITUDE CONTROL
idly      =         p7                                    ; delay time
iMinDly   =         p8                                    ; minimum delay
iMaxDly   =         p9                                    ; maximum delay
iampdecay =         p10                                   ; amount of delaytime->amplitude attenuation
ilevel    =         p11                                   ; grain output level
iAmpSpread =         p13
iFiltSpread =         p14

iRto      divz      idly-iMinDly, iMaxDly-iMinDly, 0      ; create delay:amplitude ration (safely)
iamp      =         (1 - iRto) ^ 2                        ; invert range
iamp      ntrpol    1, iamp, iampdecay                    ; mix flat amplitude to scaled amplitude according to user setting
iRndAmp   random    1-iAmpSpread, 1                       ; random amplitude value for this grain
iamp      =         iamp*iRndAmp                          ; apply random amplitude

; TRANSPOSITION
iTrns     random    p15, p16
iRto      =         semitone(iTrns)
          if iRto>1 then
iStrtOS   =         (iRto-1)  * sr * p3
          else
iStrtOS   =         0
          endif

aline     line      iGStart-iStrtOS, p3, iGStart-iStrtOS+(p3*iRto*sr*ireverse) ; grain pointer
aenv      oscili    iamp, 1/p3, iwindow                   ; amplitude envelope
aL        tablei    aline, giBufL, 0, 0, 1                ; read audio from table
aR        tablei    aline, giBufR, 0, 0, 1                ; read audio from table

          if iFiltSpread>0 then
iRndCfOct random    14-(iFiltSpread*10), 14
iRndCf    =         cpsoct(iRndCfOct)
aL        butlp     aL, iRndCf
aR        butlp     aR, iRndCf
          endif

ipan      random    0.5-(ispread*0.5), 0.5+(ispread*0.5)  ; random pan position for this grain
gaGMixL   =         gaGMixL + (aL*aenv*ipan*ilevel)       ; left channel mix added to global variable
gaGMixR   =         gaGMixR + (aR*aenv*(1-ipan)*ilevel)   ; right channel mix added to global variable
          endin

          instr     3                                     ; output instrument (always on)
          outs      gaGMixL, gaGMixR                      ; send global audio signals to output
          clear     gaGMixL, gaGMixR                      ; clear global audio variables
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; read audio, write to buffers, call grains.
i 3 0 36  ; output
</CsScore>
</CsoundSynthesizer>
