<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-partikkel-verb-modern.csd: Reverb from Grains
// Øyvind Brandtsegg. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// live input buffer table for granular effects processing
gLiveFeedLen@global:i = 131072                            // 5.9 seconds buffer at 44.1
gLiveFeedLenSec@global:i = gLiveFeedLen / sr
gLiveFeed@global:i = ftgen(0, 0, gLiveFeedLen + 1, 2, 0)

// other tables
gSine@global:i = ftgen(0, 0, 65536, 10, 1)
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)
gSigmoRise@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 270, 1)
gSigmoFall@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 90, 1)
gSigmoWin@global:i = ftgen(0, 0, 8193, 19, 1, 0.5, 270, 0.5)

// this UDO is needed to upsample the samplepos pointer with interpolation
// simply using interp will give artifacts when the time pointer wraps around (from 1 to 0)
// UpsampPhasor ensures correct interpolation across the wraparound boundary,

gikr@global:i = kr
opcode UpsampPhasor(kval:k):a
  setksmps 1
  old:k init 0
  if (abs(old - kval) < 0.5) && (abs(old - kval) > 0) then
  reinit interpolator
  elseif abs(old - kval) > 0.5 then                       // when phasor restarts
  old = old - 1
  reinit interpolator
  endif
interpolator:
  aval:a = linseg:a(i(old), 1 / gikr, i(kval), 1 / gikr, i(kval))
  rireturn
  old = kval
  xout aval
endop

// audio in
instr 1
  a1:a = diskin2:a("fox.wav", 1, 0, 1)                    // the live input
  chnset a1, "audio_in"
  mix:k init 0.7                                          // Mix, 0 to 1
  dry:k = tonek(sqrt(1 - mix), 1)
  aout:a = a1 * dry
  outs aout * 0.068, aout * 0.068                         // dry output
endin

// record input to buffer
instr 2
  a1:a = chnget:a("audio_in")
  a0:a = a(0)
  chnset a0, "audio_in"                                   // clear audio chn

  aFeed:a = chnget:a("partikkelFeedback")                 // audio feedback from partikkel audio output
  kFeed:k init 0.6                                        // Feed, 0 to 1.1
  a1 = a1 + (aFeed * kFeed)                               // mix feedback with live input

  // write audio to table
  AudioTable:i = gLiveFeed
  startFollow:k = tablewa(AudioTable, a1, 0)              // write audio a1 to table
  startFollow = (startFollow > gLiveFeedLen ? 0 : startFollow) // reset kstart when table is full
  tablegpw AudioTable                                     // update table guard point (for interpolation)
  chnset startFollow, "kstartFollow"                      // output the buffer position to chn

endin

// grain delay
instr 3

  // select source waveforms
  waveform1:k = gLiveFeed
  fildur1:k = tableng(waveform1) / sr                     // length in seconds, for the first source waveform

  // grain clock
  GrainRate:k init 110                                    // Grain: Rate, 15 to 500
  sync:a = a(0.0)                                         // set the sync input to zero (disable external sync)

  // grain shape
  GrainDur:k init 7                                       // Grain: Duration, 1.5 to 10
  duration:k = (GrainDur * 1000) / GrainRate              // grain dur in milliseconds, relative to grain rate

  // grain pitch (transpose, or "playback speed")
  wavfreq:k init 1.0                                      // Pitch: Pitch, 0.5 to 2
  pitchmod:k init 0.005                                   // Pitch: Modulation, 0 to 0.1
  pitchdev1:k = randh:k(pitchmod, 1, 0.1)
  pitchdev2:k = randh:k(pitchmod, 1, 0.2)
  pitchdev3:k = randh:k(pitchmod, 1, 0.3)
  pitchdev4:k = randh:k(pitchmod, 1, 0.4)
  wavekey1:k = (1 / fildur1) * (1 + pitchdev1)            // original playback speed of source wave 1
  wavekey2:k = (1 / fildur1) * (1 + pitchdev2)            // original playback speed of source wave 2
  wavekey3:k = (1 / fildur1) * (1 + pitchdev3)            // original playback speed of source wave 3
  wavekey4:k = (1 / fildur1) * (1 + pitchdev4)            // original playback speed of source wave 4
  wavfm:a = a(0)                                          // FM disabled

  // samplepos is effectively "grain delay time" when we use the technique as an effect
  // samplepos is in the range of 0.0 to 1.0, in fraction of the live input buffer
  // the delay time in seconds can be calculated as samplepos*bufferlength

  playbackspeed:k init 0.25                               // Play rate, 0.01 to 1
  overlaprate:k init 1.0                                  // Overlap rate, 0.3 to 1
  overlap:k init 0.8                                      // Overlap, 0.5 to 1
  overlaptrig1:k = metro(overlaprate, 0)                  // four metros with quarter phase offset, resetting time pointers for source wave sequentially
  overlaptrig2:k = metro(overlaprate, 0.75)
  overlaptrig3:k = metro(overlaprate, 0.5)
  overlaptrig4:k = metro(overlaprate, 0.25)
  tim:k = timeinsts()
  if overlaptrig1 > 0 then
  reinit timepointer1
  endif
  if overlaptrig2 > 0 then
  reinit timepointer2
  endif
  if overlaptrig3 > 0 then
  reinit timepointer3
  endif
  if overlaptrig4 > 0 then
  reinit timepointer4
  endif
timepointer1:
  ksamplepos1:k = line:k(0, i(fildur1), 1 - i(playbackspeed))
  timenv1:i = divz:i(i(overlap), i(overlaprate), 0.01)
  ampwav1:k = oscil1i(timenv1 * 0.1, 1, timenv1, gSigmoWin)
  rireturn
timepointer2:
  ksamplepos2:k = line:k(0, i(fildur1), 1 - i(playbackspeed))
  timenv2:i = divz:i(i(overlap), i(overlaprate), 0.01)
  ampwav2:k = oscil1i(timenv1 * 0.1, 1, timenv2, gSigmoWin)
  rireturn
timepointer3:
  ksamplepos3:k = line:k(0, i(fildur1), 1 - i(playbackspeed))
  timenv3:i = divz:i(i(overlap), i(overlaprate), 0.01)
  ampwav3:k = oscil1i(timenv1 * 0.1, 1, timenv3, gSigmoWin)
  rireturn
timepointer4:
  ksamplepos4:k = line:k(0, i(fildur1), 1 - i(playbackspeed))
  timenv4:i = divz:i(i(overlap), i(overlaprate), 0.01)
  ampwav4:k = oscil1i(timenv1 * 0.1, 1, timenv4, gSigmoWin)
  rireturn

  timedev_ms:k init 12                                    // Time deviation, 0 to 300
  timedev:k = timedev_ms / (gLiveFeedLenSec * 1000)
  devpos1:k = rnd31:k(timedev, 1)
  devpos2:k = rnd31:k(timedev, 1)
  devpos3:k = rnd31:k(timedev, 1)
  devpos4:k = rnd31:k(timedev, 1)

  ksamplepos1 = ksamplepos1 + devpos1
  ksamplepos2 = ksamplepos2 + devpos2
  ksamplepos3 = ksamplepos3 + devpos3
  ksamplepos4 = ksamplepos4 + devpos4

  // if samplepos is close to zero, see to it that grain playback does not cross the record pointer border,
  // as this will delay the (live feed) sound for the length of a livefeed sample buffer.
  // Crossing the record boundary will also create discontinuities (clicks, pops), so we normally want to avoid that
  // So, check grain duration and transpose, limit samplepos accordingly

  ksamplepos1 = limit:k(ksamplepos1, (duration * wavfreq) / (gLiveFeedLenSec * 1000), 1)
  ksamplepos2 = limit:k(ksamplepos2, (duration * wavfreq) / (gLiveFeedLenSec * 1000), 1)
  ksamplepos3 = limit:k(ksamplepos3, (duration * wavfreq) / (gLiveFeedLenSec * 1000), 1)
  ksamplepos4 = limit:k(ksamplepos4, (duration * wavfreq) / (gLiveFeedLenSec * 1000), 1)

  // make samplepos follow the record pointer instead of staying at a stationary value, makes live follow samplepos into "grain delay time"
  startFollow:k = chnget:k("kstartFollow")                // the current buffer write position for live follow mode
  ksamplepos1 = (startFollow / gLiveFeedLen) - ksamplepos1 // move samplepos in parallel with the write pointer for the input buffer
  asamplepos1:a = UpsampPhasor(ksamplepos1)               // upsample with interpolation and conditional on phase reset
  asamplepos1 = wrap:a(asamplepos1, 0, 1)                 // wraparound on over- or undershoot
  ksamplepos2 = (startFollow / gLiveFeedLen) - ksamplepos2 // as above for source wave 2
  asamplepos2:a = UpsampPhasor(ksamplepos2)
  asamplepos2 = wrap:a(asamplepos2, 0, 1)
  ksamplepos3 = (startFollow / gLiveFeedLen) - ksamplepos3 // as above for source wave 3
  asamplepos3:a = UpsampPhasor(ksamplepos3)
  asamplepos3 = wrap:a(asamplepos3, 0, 1)
  ksamplepos4 = (startFollow / gLiveFeedLen) - ksamplepos4 // as above for source wave 4
  asamplepos4:a = UpsampPhasor(ksamplepos4)
  asamplepos4 = wrap:a(asamplepos4, 0, 1)

  // pitch masking tables
  wavfreqstarttab:i = ftgentmp(0, 0, 16, -2, 0, 2, 1, 1, 1) // start freq scalers, per grain
  wavfreqendtab:i = ftgentmp(0, 0, 16, -2, 0, 2, 1, 1, 1) // end freq scalers, per grain

  // channel masking table, output routing for individual grains (zero based, a value of 0.0 routes to output 1)
  channelmasks:i = ftgentmp(0, 0, 16, -2, 0, 1, 0, 1)

  // channel masking table, output routing for individual grains (zero based, a value of 0.0 routes to output 1)
  channelmasks = ftgentmp(0, 0, 16, -2, 0, 1, 0, 1)

  // wave masking
  waveamptab:i = ftgentmp(0, 0, 32, -2, 0, 0, 1, 0, 0, 0, 0) // source waveform amps specified per grain

  // write to wave mix mask table
  tablew ampwav1, 2, waveamptab
  tablew ampwav2, 3, waveamptab
  tablew ampwav3, 4, waveamptab
  tablew ampwav4, 5, waveamptab

  a1:a, a2:a partikkel GrainRate, 0, -1, sync, 0, -1, gSigmoRise, gSigmoFall, 0, 0.5, duration, 1, -1, wavfreq, 0.5, wavfreqstarttab, wavfreqendtab, wavfm, -1, -1, gCosine, 1, 1, 1, channelmasks, 0, waveform1, waveform1, waveform1, waveform1, waveamptab, asamplepos1, asamplepos2, asamplepos3, asamplepos4, wavekey1, wavekey2, wavekey3, wavekey4, 100

  locut:k init 100                                        // Low cut, 20 to 3000
  a1 = butterhp(a1, locut)
  a2 = butterhp(a2, locut)

  // audio feedback in granular processing
  Feed:a = dcblock((a1 + a2) * 0.7)
  fsig:f = pvsanal(Feed, 1024, 256, 1024, 1)
  shift:k init 0.0                                        // Warp shift, -500 to 500
  kscale:k init 1.0                                       // Warp scale, 0.5 to 2
  kwarp:k init 0.0                                        // Warp mix, 0 to 1
  ftps:f = pvswarp(fsig, kscale, shift)
  awarp:a = pvsynth(ftps)
  Feed = (Feed * sqrt(1 - kwarp)) + (awarp * sqrt(kwarp))
  HFdamp:k init 10000                                     // H fdamp, 300 to 15000
  Feed = butterlp(Feed, HFdamp)
  feedadjust:k = sqrt((divz(1, GrainDur, 1) * 5)) * divz(1, sqrt(overlap), 1) * pow(limit((timedev_ms + 5) / 7, 0, 1), 1.2) * 0.87
  Feed = Feed * feedadjust                                // empirical adjustment feedback scaling according to grain overlap, time deviation etc, to approach endless reverb when feedback = 1.0 in instr 2
  chnset Feed, "partikkelFeedback"
  mix:k init 0.7                                          // Mix, 0 to 1
  revbAmp:k = tonek(sqrt(mix), 1)
  outs (a1 * revbAmp) * 0.068, (a2 * revbAmp) * 0.068

endin
</CsInstruments>
<CsScore>
//  start dur source
i 1 0     36  1  // audio in
i 2 0     36  // record live input
i 3 0     36  // granular reverb
</CsScore>
</CsoundSynthesizer>
