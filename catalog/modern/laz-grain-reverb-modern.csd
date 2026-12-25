<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-grain-reverb-modern.csd: Reverb Made of Grains
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// audio buffer table for granular effects processing
giLiveFeedLen =         524288            // 11.8 seconds buffer at 44.1
giLiveFeedLenSec =         giLiveFeedLen/sr
giLiveFeed ftgen     0, 0, giLiveFeedLen+1, 2, 0

// other tables
giSine    ftgen     0, 0, 65536, 10, 1
giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90
giSigmoRise ftgen     0, 0, 8193, 19, 0.5, 1, 270, 1
giSigmoFall ftgen     0, 0, 8193, 19, 0.5, 1, 90, 1
giSigmoWin ftgen     0, 0, 8193, 19, 1, 0.5, 270, 0.5

// this UDO is needed to upsample the samplepos pointer with interpolation
// simply using interp will give artifacts when the time pointer wraps around (from 1 to 0)
// UpsampPhasor ensures correct interpolation across the wraparound boundary,

gikr      =         kr
          opcode    UpsampPhasor, a, k
kval      xin
          setksmps  1
kold      init      0
          if (abs(kold-kval)<0.5) && (abs(kold-kval)>0) then
          reinit    interpolator
          elseif abs(kold-kval)>0.5 then  // when phasor restarts
kold      =         kold-1
          reinit    interpolator
          endif
interpolator:
aval      linseg    i(kold), 1/gikr, i(kval), 1/gikr, i(kval)
          rireturn
kold      =         kval
          xout      aval
          endop

// record input to buffer
          instr     1
a1        diskin2   "fox.wav", 1, 0, 1
a1        *=        linseg:k(1, 16, 1, .1, 0, 1, 0)
aFeed     chnget    "partikkelFeedback"
kFeed     =         0.7
a1        =         a1 + (aFeed*kFeed)
kdry      =         0.8
aout      =         a1 * kdry
          outs      aout*.72, aout*.72

iLength   =         ftlen(giLiveFeed)
gkstartFollow tablewa   giLiveFeed, a1, 0
// reset kstart when table is full
gkstartFollow =         (gkstartFollow > (giLiveFeedLen-1) ?
          0         : gkstartFollow)
// update table guard point (for interpolation)
          tablegpw  giLiveFeed

          endin

// grain reverb
          instr     2

// grain clock
kGrainRate =         110.0
async     =         0.0

// grain shape
kGrainDur =         12.0
kduration =         (kGrainDur*1000)/kGrainRate

// same pitch for all source waveforms
kwavfreq  =         1
kfildur1  =         tableng(giLiveFeed) / sr
kpitchmod =         0.005

kpitchdev1 randh     kpitchmod, 1, 0.1
kwavekey1 =         1/kfildur1*(1+kpitchdev1)
kpitchdev2 randh     kpitchmod, 1, 0.1
kwavekey2 =         1/kfildur1*(1+kpitchdev2)
kpitchdev3 randh     kpitchmod, 1, 0.1
kwavekey3 =         1/kfildur1*(1+kpitchdev3)
kpitchdev4 randh     kpitchmod, 1, 0.1
kwavekey4 =         1/kfildur1*(1+kpitchdev4)

awavfm    =         0

// grain delay time,
// gradually increasing delay time
// to create slowdown effect.
kplaybackspeed =         0.25             // slow down
koverlaprate =         0.8                // overlap rate
koverlap  =         1                     // amount of overlap between layers

// four overlapping windows of slowdown effect,
// fading in and out,
// reset delay time to zero on window boundaries

koverlaptrig1 metro     koverlaprate, 0.0
          if koverlaptrig1 > 0 then
          reinit    timepointer1
          endif
timepointer1:
ksamplepos1 line      0, i(kfildur1), 1-i(kplaybackspeed)
itimenv1  divz      i(koverlap), i(koverlaprate), .01
kampwav1  oscil1i   itimenv1*0.1, 1, itimenv1, giSigmoWin
          rireturn
koverlaptrig2 metro     koverlaprate, 0.25
          if koverlaptrig2 > 0 then
          reinit    timepointer2
          endif
timepointer2:
ksamplepos2 line      0, i(kfildur1), 1-i(kplaybackspeed)
itimenv2  divz      i(koverlap), i(koverlaprate), .01
kampwav2  oscil1i   itimenv2*0.1, 1, itimenv2, giSigmoWin
          rireturn
koverlaptrig3 metro     koverlaprate, 0.50
          if koverlaptrig3 > 0 then
          reinit    timepointer3
          endif
timepointer3:
ksamplepos3 line      0, i(kfildur1), 1-i(kplaybackspeed)
itimenv3  divz      i(koverlap), i(koverlaprate), .01
kampwav3  oscil1i   itimenv3*0.1, 1, itimenv3, giSigmoWin
          rireturn
koverlaptrig4 metro     koverlaprate, 0.75
          if koverlaptrig4 > 0 then
          reinit    timepointer4
          endif
timepointer4:
ksamplepos4 line      0, i(kfildur1), 1-i(kplaybackspeed)
itimenv4  divz      i(koverlap), i(koverlaprate), .01
kampwav4  oscil1i   itimenv4*0.1, 1, itimenv4, giSigmoWin
          rireturn

ktimedev  =         12/(giLiveFeedLenSec*1000)

kdevpos1  rnd31     ktimedev, 1
ksamplepos1 =         ksamplepos1+kdevpos1
kdevpos2  rnd31     ktimedev, 1
ksamplepos2 =         ksamplepos2+kdevpos2
kdevpos3  rnd31     ktimedev, 1
ksamplepos3 =         ksamplepos3+kdevpos3
kdevpos4  rnd31     ktimedev, 1
ksamplepos4 =         ksamplepos4+kdevpos4

// Avoid crossing the record boundary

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

// pitch masking tables
iwavfreqstarttab ftgentmp  0, 0, 16, -2, 0, 2, 1, 1, 2
iwavfreqendtab ftgentmp  0, 0, 16, -2, 0, 2, 1, 1, 2

// channel masking table, send grains alternating to
// left and right output, for stereo reverb
ichannelmasks ftgentmp  0, 0, 16, -2, 0, 1, 0, 1

// activate all 4 source waveforms
iwaveamptab ftgentmp  0, 0, 32, -2, 0, 0, 1, 1, 1, 1, 0

// write amp envelope for overlapping
// slowdown windows to wave mix mask table
          tablew    kampwav1, 2, iwaveamptab
          tablew    kampwav2, 3, iwaveamptab
          tablew    kampwav3, 4, iwaveamptab
          tablew    kampwav4, 5, iwaveamptab

a1, a2    partikkel kGrainRate, 0, -1, async, 0, -1, giSigmoRise, giSigmoFall, 0, 0.5, kduration, 1, -1, kwavfreq, \
                      0.5, iwavfreqstarttab, iwavfreqendtab, awavfm, -1, -1, giCosine, 1, 1, 1, ichannelmasks, 0, \
                      giLiveFeed, giLiveFeed, giLiveFeed, giLiveFeed, iwaveamptab, asamplepos1, asamplepos2, \
                      asamplepos3, asamplepos4, kwavekey1, kwavekey2, kwavekey3, kwavekey4, 100

// audio feedback in granular processing
aFeed     dcblock   a1
aFeed     butterlp  aFeed, 8000
// empirical adjustment of feedback scaling for stability
aFeed     =         aFeed*0.6
          chnset    aFeed, "partikkelFeedback"

          outs      (a1*ampdbfs(-6))*.72, (a2*ampdbfs(-6))*.72

          endin
</CsInstruments>
<CsScore>
i 1 0 22
i 2 0 22
e
</CsScore>
</CsoundSynthesizer>
