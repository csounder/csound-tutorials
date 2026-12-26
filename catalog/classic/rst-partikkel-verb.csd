<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-partikkel-verb.csd: Reverb from Grains
; Øyvind Brandtsegg. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; live input buffer table for granular effects processing
giLiveFeedLen =         131072                                  ; 5.9 seconds buffer at 44.1
giLiveFeedLenSec =         giLiveFeedLen/sr
giLiveFeed ftgen     0, 0, giLiveFeedLen+1, 2, 0

; other tables
giSine    ftgen     0, 0, 65536, 10, 1
giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90
giSigmoRise ftgen     0, 0, 8193, 19, 0.5, 1, 270, 1
giSigmoFall ftgen     0, 0, 8193, 19, 0.5, 1, 90, 1
giSigmoWin ftgen     0, 0, 8193, 19, 1, 0.5, 270, 0.5

; this UDO is needed to upsample the samplepos pointer with interpolation
; simply using interp will give artifacts when the time pointer wraps around (from 1 to 0)
; UpsampPhasor ensures correct interpolation across the wraparound boundary,

gikr      =         kr
          opcode    UpsampPhasor, a, k
kval      xin
          setksmps  1
kold      init      0
          if (abs(kold-kval)<0.5) && (abs(kold-kval)>0) then
          reinit    interpolator
          elseif abs(kold-kval)>0.5 then                        ; when phasor restarts
kold      =         kold-1
          reinit    interpolator
          endif
interpolator:
aval      linseg    i(kold), 1/gikr, i(kval), 1/gikr, i(kval)
          rireturn
kold      =         kval
          xout      aval
          endop

; audio in
          instr     1
a1        diskin2   "fox.wav", 1, 0, 1                          ; the live input
          chnset    a1, "audio_in"
kmix      init      0.7                                         ; Mix, 0 to 1
kdry      =         tonek(sqrt(1-kmix), 1)
aout      =         a1 * kdry
          outs      aout*.068, aout*.068                        ; dry output
          endin

; record input to buffer
          instr     2
a1        chnget    "audio_in"
a0        =         0
          chnset    a0, "audio_in"                              ; clear audio chn

aFeed     chnget    "partikkelFeedback"                         ; audio feedback from partikkel audio output
kFeed     init      0.6                                         ; Feed, 0 to 1.1
a1        =         a1 + (aFeed*kFeed)                          ; mix feedback with live input

; write audio to table
iAudioTable =         giLiveFeed
kstartFollow tablewa   iAudioTable, a1, 0                       ; write audio a1 to table
kstartFollow =         (kstartFollow > giLiveFeedLen ? 0 : kstartFollow) ; reset kstart when table is full
          tablegpw  iAudioTable                                 ; update table guard point (for interpolation)
          chnset    kstartFollow, "kstartFollow"                ; output the buffer position to chn

          endin

; grain delay
          instr     3

; select source waveforms
kwaveform1 =         giLiveFeed
kfildur1  =         tableng(kwaveform1) / sr                    ; length in seconds, for the first source waveform

; grain clock
kGrainRate init      110                                        ; Grain: Rate, 15 to 500
async     =         0.0                                         ; set the sync input to zero (disable external sync)

; grain shape
kGrainDur init      7                                           ; Grain: Duration, 1.5 to 10
kduration =         (kGrainDur*1000)/kGrainRate                 ; grain dur in milliseconds, relative to grain rate

; grain pitch (transpose, or "playback speed")
kwavfreq  init      1.0                                         ; Pitch: Pitch, 0.5 to 2
kpitchmod init      0.005                                       ; Pitch: Modulation, 0 to 0.1
kpitchdev1 randh     kpitchmod, 1, 0.1
kpitchdev2 randh     kpitchmod, 1, 0.2
kpitchdev3 randh     kpitchmod, 1, 0.3
kpitchdev4 randh     kpitchmod, 1, 0.4
kwavekey1 =         (1/kfildur1)*(1+kpitchdev1)                 ; original playback speed of source wave 1
kwavekey2 =         (1/kfildur1)*(1+kpitchdev2)                 ; original playback speed of source wave 2
kwavekey3 =         (1/kfildur1)*(1+kpitchdev3)                 ; original playback speed of source wave 3
kwavekey4 =         (1/kfildur1)*(1+kpitchdev4)                 ; original playback speed of source wave 4
awavfm    =         0                                           ; FM disabled

; samplepos is effectively "grain delay time" when we use the technique as an effect
; samplepos is in the range of 0.0 to 1.0, in fraction of the live input buffer
; the delay time in seconds can be calculated as samplepos*bufferlength

kplaybackspeed init      0.25                                   ; Play rate, 0.01 to 1
koverlaprate init      1.0                                      ; Overlap rate, 0.3 to 1
koverlap  init      0.8                                         ; Overlap, 0.5 to 1
koverlaptrig1 metro     koverlaprate, 0                         ; four metros with quarter phase offset, resetting time pointers for source wave sequentially
koverlaptrig2 metro     koverlaprate, 0.75
koverlaptrig3 metro     koverlaprate, 0.5
koverlaptrig4 metro     koverlaprate, 0.25
ktim      timeinsts
          if koverlaptrig1 > 0 then
          reinit    timepointer1
          endif
          if koverlaptrig2 > 0 then
          reinit    timepointer2
          endif
          if koverlaptrig3 > 0 then
          reinit    timepointer3
          endif
          if koverlaptrig4 > 0 then
          reinit    timepointer4
          endif
timepointer1:
ksamplepos1 line      0, i(kfildur1), 1-i(kplaybackspeed)
itimenv1  divz      i(koverlap), i(koverlaprate), .01
kampwav1  oscil1i   itimenv1*0.1, 1, itimenv1, giSigmoWin
          rireturn
timepointer2:
ksamplepos2 line      0, i(kfildur1), 1-i(kplaybackspeed)
itimenv2  divz      i(koverlap), i(koverlaprate), .01
kampwav2  oscil1i   itimenv1*0.1, 1, itimenv2, giSigmoWin
          rireturn
timepointer3:
ksamplepos3 line      0, i(kfildur1), 1-i(kplaybackspeed)
itimenv3  divz      i(koverlap), i(koverlaprate), .01
kampwav3  oscil1i   itimenv1*0.1, 1, itimenv3, giSigmoWin
          rireturn
timepointer4:
ksamplepos4 line      0, i(kfildur1), 1-i(kplaybackspeed)
itimenv4  divz      i(koverlap), i(koverlaprate), .01
kampwav4  oscil1i   itimenv1*0.1, 1, itimenv4, giSigmoWin
          rireturn

ktimedev_ms init      12                                        ; Time deviation, 0 to 300
ktimedev  =         ktimedev_ms/(giLiveFeedLenSec*1000)
kdevpos1  rnd31     ktimedev, 1
kdevpos2  rnd31     ktimedev, 1
kdevpos3  rnd31     ktimedev, 1
kdevpos4  rnd31     ktimedev, 1

ksamplepos1 =         ksamplepos1+kdevpos1
ksamplepos2 =         ksamplepos2+kdevpos2
ksamplepos3 =         ksamplepos3+kdevpos3
ksamplepos4 =         ksamplepos4+kdevpos4

; if samplepos is close to zero, see to it that grain playback does not cross the record pointer border,
; as this will delay the (live feed) sound for the length of a livefeed sample buffer.
; Crossing the record boundary will also create discontinuities (clicks, pops), so we normally want to avoid that
; So, check grain duration and transpose, limit samplepos accordingly

ksamplepos1 limit     ksamplepos1, (kduration*kwavfreq)/(giLiveFeedLenSec*1000), 1
ksamplepos2 limit     ksamplepos2, (kduration*kwavfreq)/(giLiveFeedLenSec*1000), 1
ksamplepos3 limit     ksamplepos3, (kduration*kwavfreq)/(giLiveFeedLenSec*1000), 1
ksamplepos4 limit     ksamplepos4, (kduration*kwavfreq)/(giLiveFeedLenSec*1000), 1

; make samplepos follow the record pointer instead of staying at a stationary value, makes live follow samplepos into "grain delay time"
kstartFollow chnget    "kstartFollow"                           ; the current buffer write position for live follow mode
ksamplepos1 =         (kstartFollow/giLiveFeedLen) - ksamplepos1 ; move samplepos in parallel with the write pointer for the input buffer
asamplepos1 UpsampPhasor ksamplepos1                            ; upsample with interpolation and conditional on phase reset
asamplepos1 wrap      asamplepos1, 0, 1                         ; wraparound on over- or undershoot
ksamplepos2 =         (kstartFollow/giLiveFeedLen) - ksamplepos2 ; as above for source wave 2
asamplepos2 UpsampPhasor ksamplepos2
asamplepos2 wrap      asamplepos2, 0, 1
ksamplepos3 =         (kstartFollow/giLiveFeedLen) - ksamplepos3 ; as above for source wave 3
asamplepos3 UpsampPhasor ksamplepos3
asamplepos3 wrap      asamplepos3, 0, 1
ksamplepos4 =         (kstartFollow/giLiveFeedLen) - ksamplepos4 ; as above for source wave 4
asamplepos4 UpsampPhasor ksamplepos4
asamplepos4 wrap      asamplepos4, 0, 1

; pitch masking tables
iwavfreqstarttab ftgentmp  0, 0, 16, -2, 0, 2, 1, 1, 1          ; start freq scalers, per grain
iwavfreqendtab ftgentmp  0, 0, 16, -2, 0, 2, 1, 1, 1            ; end freq scalers, per grain

; channel masking table, output routing for individual grains (zero based, a value of 0.0 routes to output 1)
ichannelmasks ftgentmp  0, 0, 16, -2, 0, 1, 0, 1

; channel masking table, output routing for individual grains (zero based, a value of 0.0 routes to output 1)
ichannelmasks ftgentmp  0, 0, 16, -2, 0, 1, 0, 1

; wave masking
iwaveamptab ftgentmp  0, 0, 32, -2, 0, 0, 1, 0, 0, 0, 0         ; source waveform amps specified per grain

; write to wave mix mask table
          tablew    kampwav1, 2, iwaveamptab
          tablew    kampwav2, 3, iwaveamptab
          tablew    kampwav3, 4, iwaveamptab
          tablew    kampwav4, 5, iwaveamptab

a1, a2    partikkel kGrainRate, 0, -1, async, 0, -1, giSigmoRise, giSigmoFall, 0, 0.5, kduration, 1, -1, kwavfreq, \
                      0.5, iwavfreqstarttab, iwavfreqendtab, awavfm, -1, -1, giCosine, 1, 1, 1, ichannelmasks, 0, \
                      kwaveform1, kwaveform1, kwaveform1, kwaveform1, iwaveamptab, asamplepos1, asamplepos2, \
                      asamplepos3, asamplepos4, kwavekey1, kwavekey2, kwavekey3, kwavekey4, 100

klocut    init      100                                         ; Low cut, 20 to 3000
a1        butterhp  a1, klocut
a2        butterhp  a2, klocut

; audio feedback in granular processing
aFeed     dcblock   (a1+a2)*0.7
fsig      pvsanal   aFeed, 1024, 256, 1024, 1
kshift    init      0.0                                         ; Warp shift, -500 to 500
kscale    init      1.0                                         ; Warp scale, 0.5 to 2
kwarp     init      0.0                                         ; Warp mix, 0 to 1
ftps      pvswarp   fsig, kscale, kshift
awarp     pvsynth   ftps
aFeed     =         (aFeed*sqrt(1-kwarp))+(awarp*sqrt(kwarp))
kHFdamp   init      10000                                       ; H fdamp, 300 to 15000
aFeed     butterlp  aFeed, kHFdamp
kfeedadjust =         sqrt((divz(1, kGrainDur, 1)*5))*divz(1, sqrt(koverlap), 1) * pow(limit((ktimedev_ms+5)/7, 0, 1), 1.2) * 0.87
aFeed     =         aFeed*kfeedadjust                           ; empirical adjustment feedback scaling according to grain overlap, time deviation etc, to approach endless reverb when feedback = 1.0 in instr 2
          chnset    aFeed, "partikkelFeedback"
kmix      init      0.7                                         ; Mix, 0 to 1
krevbAmp  =         tonek(sqrt(kmix), 1)
          outs      (a1*krevbAmp)*.068, (a2*krevbAmp)*.068

          endin
</CsInstruments>
<CsScore>
;   start dur source
i 1 0     36  1  ; audio in
i 2 0     36  ; record live input
i 3 0     36  ; granular reverb
</CsScore>
</CsoundSynthesizer>
