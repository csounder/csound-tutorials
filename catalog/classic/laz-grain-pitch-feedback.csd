<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-grain-pitch-feedback.csd: Echoes with a Second Pitch
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; audio buffer table for granular effects processing
giLiveFeedLen =         524288            ; 11.8 seconds buffer at 44.1
giLiveFeedLenSec =         giLiveFeedLen/sr
giLiveFeed ftgen     0, 0, giLiveFeedLen+1, 2, 0

; other tables
giSine    ftgen     0, 0, 65536, 10, 1
giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90
giSigmoRise ftgen     0, 0, 8193, 19, 0.5, 1, 270, 1
giSigmoFall ftgen     0, 0, 8193, 19, 0.5, 1, 90, 1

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
          elseif abs(kold-kval)>0.5 then  ; when phasor restarts
kold      =         kold-1
          reinit    interpolator
          endif
interpolator:
aval      linseg    i(kold), 1/gikr, i(kval), 1/gikr, i(kval)
          rireturn
kold      =         kval
          xout      aval
          endop

; record input to buffer
          instr     1
a1        diskin2   "fox.wav", 1, 0, 1
a1        *=        linseg:k(1, 16, 1, .1, 0, 1, 0)
aFeed     chnget    "partikkelFeedback"
kFeed     =         0.5
a1        =         a1 + (aFeed*kFeed)
kdry      =         0.2
aout      =         a1 * kdry
          outall    aout

iLength   =         ftlen(giLiveFeed)
gkstartFollow tablewa   giLiveFeed, a1, 0
; reset kstart when table is full
gkstartFollow =         (gkstartFollow > (giLiveFeedLen-1) ?
          0         : gkstartFollow)
; update table guard point (for interpolation)
          tablegpw  giLiveFeed

          endin

; grain delay
          instr     2

; grain clock
kGrainRate =         35.0
async     =         0.0

; grain shape
kGrainDur =         2.0
kduration =         (kGrainDur*1000)/kGrainRate

; different pitch for each source waveform
kwavfreq  =         1
kfildur1  =         tableng(giLiveFeed) / sr
kwavekey1 =         1/kfildur1
kwavekey2 =         semitone(-5)/kfildur1
kwavekey3 =         semitone(4)/kfildur1
kwavekey4 =         semitone(9)/kfildur1
awavfm    =         0

; grain delay time, more random deviation
ksamplepos1 =         0
kpos1Deviation randh     0.03, kGrainRate
ksamplepos1 =         ksamplepos1 + kpos1Deviation
; use different delay time for each source waveform
; (actually same audio, but read at different pitch)
ksamplepos2 =         ksamplepos1+0.05
ksamplepos3 =         ksamplepos1+0.1
ksamplepos4 =         ksamplepos1+0.2

; Avoid crossing the record boundary

ksamplepos1 limit     ksamplepos1, (kduration*kwavfreq)/(giLiveFeedLenSec*1000), 1

ksamplepos1 =         (gkstartFollow/giLiveFeedLen) - ksamplepos1
asamplepos1 UpsampPhasor ksamplepos1
asamplepos1 wrap      asamplepos1, 0, 1
ksamplepos2 limit     ksamplepos2, (kduration*kwavfreq)/(giLiveFeedLenSec*1000), 1

ksamplepos2 =         (gkstartFollow/giLiveFeedLen) - ksamplepos2
asamplepos2 UpsampPhasor ksamplepos2
asamplepos2 wrap      asamplepos2, 0, 1
ksamplepos3 limit     ksamplepos3, (kduration*kwavfreq)/(giLiveFeedLenSec*1000), 1

ksamplepos3 =         (gkstartFollow/giLiveFeedLen) - ksamplepos3
asamplepos3 UpsampPhasor ksamplepos3
asamplepos3 wrap      asamplepos3, 0, 1
ksamplepos4 limit     ksamplepos4, (kduration*kwavfreq)/(giLiveFeedLenSec*1000), 1

ksamplepos4 =         (gkstartFollow/giLiveFeedLen) - ksamplepos4
asamplepos4 UpsampPhasor ksamplepos4
asamplepos4 wrap      asamplepos4, 0, 1

; activate all 4 source waveforms
iwaveamptab ftgentmp  0, 0, 32, -2, 0, 0, 1, 1, 1, 1, 0

a1        partikkel kGrainRate, 0, -1, async, 0, -1, giSigmoRise, giSigmoFall, 0, 0.5, kduration, 0.5, -1, kwavfreq, \
                      0.5, -1, -1, awavfm, -1, -1, giCosine, 1, 1, 1, -1, 0, giLiveFeed, giLiveFeed, giLiveFeed, \
                      giLiveFeed, iwaveamptab, asamplepos1, asamplepos2, asamplepos3, asamplepos4, kwavekey1, \
                      kwavekey2, kwavekey3, kwavekey4, 100

; audio feedback in granular processing
aFeed     dcblock   a1
          chnset    aFeed, "partikkelFeedback"

          outall    a1*ampdbfs(-3)

          endin
</CsInstruments>
<CsScore>
i 1 0 22
i 2 0 22
e
</CsScore>
</CsoundSynthesizer>
