<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-long-morph-modern.csd: Particles: a Long Morph
// Oeyvind Brandtsegg. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// globals

// ftables

// load audio files
gStruglKor@global:i = ftgen(0, 0, 0, 1, "StruglKor.wav", 0, 0, 0) // soundfile
gChoir@global:i = ftgen(0, 0, 0, 1, "Choir3_F3.wav", 0, 0, 0) // soundfile
gCello@global:i = ftgen(0, 0, 0, 1, "Cello.wav", 0, 0, 0) // soundfile
gVibLine@global:i = ftgen(0, 0, 0, 1, "VibLineDistTone2.wav", 0, 0, 0) // soundfile

// classic waveforms
gSine@global:i = ftgen(0, 0, 65537, 10, 1)                // sine wave
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)         // cosine wave
gTri@global:i = ftgen(0, 0, 8193, 7, 0, 2048, 1, 4096, -1, 2048, 0) // triangle wave

// grain envelope tables
gSigmoRise@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 270, 1) // rising sigmoid
gSigmoFall@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 90, 1) // falling sigmoid
gExpFall@global:i = ftgen(0, 0, 8193, 5, 1, 8193, 0.00001) // exponential decay
gTriangleWin@global:i = ftgen(0, 0, 8193, 7, 0, 4096, 1, 4096, 0) // triangular window

// user defined opcode, asynchronous clock
opcode probabilityClock(dens:k):a
  setksmps 1
  krand:k = rnd31:k(1, 1)
  krand = (krand * 0.5) + 0.5
  ktrig:k = (krand < dens / kr ? 1 : 0)
  atrig:a = upsamp(ktrig)
  xout atrig
endop

// partikkel instr
instr 1

  morftime:k = timeinsts()                                // use instrument running time as the morphin "index"

  // setup of source waveforms
  // (needs to be done first, because grain pitch and time pointer depends on source waveform lengths)

  // source waveform selection automation
  waveform1:k = (morftime < 30 ? gStruglKor : gSine)
  wave1Single:k = (morftime < 30 ? 0 : 1)
  waveform2:k = (morftime < 51 ? gSine : gChoir)
  wave2Single:k = (morftime < 51 ? 1 : 0)
  waveform3:k = (morftime < 51 ? gSine : gCello)
  wave3Single:k = (morftime < 51 ? 1 : 0)
  waveform4:k = (morftime < 51 ? gSine : gVibLine)
  wave4Single:k = (morftime < 51 ? 1 : 0)

  waveform1 = (morftime > 49 ? gStruglKor : waveform1)
  wave1Single = (morftime > 49 ? 0 : wave1Single)

  // get source waveform length (used when calculating transposition and time pointer)
  filen1:k = tableng:k(waveform1)                         // get length of the first source waveform
  filen2:k = tableng:k(waveform2)                         // same as above, for source waveform 2
  filen3:k = tableng:k(waveform3)                         // same as above, for source waveform 3
  filen4:k = tableng:k(waveform4)                         // same as above, for source waveform 4
  fildur1:k = filen1 / sr                                 // length in seconds, for the first source waveform
  fildur2:k = filen2 / sr                                 // same as above, for source waveform 2
  fildur3:k = filen3 / sr                                 // same as above, for source waveform 3
  fildur4:k = filen4 / sr                                 // same as above, for source waveform 4

  // original pitch for each waveform, use if they should be transposed individually
  // can also be used as a "cycles per second" parameter for single cycle waveforms (assuming that the kwavfreq parameter has a value of 1.0)
  wavekey1:k = linseg:k(1, 30, 1, 4, 600, 3, 600, 2, 400, 11, 400, 0, 1)
  wavekey2:k = linseg:k(440, 30, 440, 4, 1040, 3, 1040, 2, 1620, 12, 1620, 1, semitone(-5))
  wavekey3:k = linseg:k(440, 30, 440, 4, 2250, 3, 2250, 2, 2400, 12, 2400, 1, semitone(10))
  wavekey4:k = linseg:k(440, 30, 440, 4, 2450, 3, 2450, 2, 2800, 12, 2800, 1, semitone(-3))

  // set original key dependant on waveform length (only for sampled waveforms, not for single cycle waves)
  wavekey1 = (wave1Single > 0 ? wavekey1 : wavekey1 / fildur1)
  wavekey2 = (wave2Single > 0 ? wavekey2 : wavekey2 / fildur2)
  wavekey3 = (wave3Single > 0 ? wavekey3 : wavekey3 / fildur3)
  wavekey4 = (wave4Single > 0 ? wavekey4 : wavekey4 / fildur4)

  // time pointer (phase). This can be independent for each source waveform.
  isamplepos1:i = 0                                       // initial phase for wave source 1
  isamplepos2:i = 0                                       // initial phase for wave source 2
  isamplepos3:i = 0                                       // initial phase for wave source 3
  isamplepos4:i = 0                                       // initial phase for wave source 4

  TimeRate:k = 1                                          // time pointer rate
  asamplepos1:a = phasor:a(TimeRate / fildur1)            // phasor from 0 to 1, scaled to the length of the first source waveform
  asamplepos2:a = phasor:a(TimeRate / fildur2)            // same as above, scaled for source wave 2
  asamplepos3:a = phasor:a(TimeRate / fildur3)            // same as above, scaled for source wave 3
  asamplepos4:a = phasor:a(TimeRate / fildur4)            // same as above, scaled for source wave 4

  // mix initial phase and moving phase value (moving phase only for sampled waveforms, single cycle waveforms use static samplepos)
  asamplepos1 = asamplepos1 * (1 - wave1Single) + isamplepos1
  asamplepos2 = asamplepos2 * (1 - wave2Single) + isamplepos2
  asamplepos3 = asamplepos3 * (1 - wave3Single) + isamplepos3
  asamplepos4 = asamplepos4 * (1 - wave4Single) + isamplepos4

  // other granular synthesis parameters

  // amplitude
  kdb:k = linseg:k(-3, 8, -3, 4, -10, 2.5, 0, 0.5, -2, 10, -2, 3, -6, 2, -6, 1.3, -2, 1.5, -5, 4, -2)

  amp:k = ampdbfs(kdb)                                    // output amplitude
  fade:k = expseg:k(1, 56, 1, 0.4, 0.001)                 // fade out at end
  amp = amp * fade

  // grain rate
  kGrainRate:k = linseg:k(12, 7, 12, 3, 8, 2, 60, 5, 110, 22, 110, 2, 14)

  // sync
  devAmount:k = linseg:k(0, 42, 0, 4, 1, 2, 1, 2, 0)
  sync:a = probabilityClock(kGrainRate)                   // asynchronous clock
  sync = sync * devAmount                                 // Balance the weight of the sync pulse
  agrainrate:a = kGrainRate * (1 - devAmount)             // ... with the rate of the internal clock

  // grain rate FM
  GrFmFreq:k = kGrainRate / 4                             // FM freq for modulating the grainrate
  GrFmIndex:k = 0.0                                       // FM index for modulating the grainrate (normally kept in a 0.0 to 1.0 range)
  GrFmWave:i = gSine                                      // FM waveform, for modulating the grainrate
  GrFmSig:a = oscil:a(GrFmIndex, GrFmFreq, GrFmWave)      // audio signal for frequency modulation of grain rate
  agrainrate = kGrainRate + (GrFmSig * kGrainRate)        // add the modulator signal to the grain rate signal

  // distribution
  distribution:k = 0.0                                    // grain random distribution in time
  disttab:i = ftgentmp(0, 0, 16, 16, 1, 16, -10, 0)       // probability distribution for random grain masking

  // grain shape
  GrainDur:k = linseg:k(2.5, 2, 2.5, 5, 1.0, 5, 5.0, 4, 1.0, 1, 0.8, 5, 0.2, 10, 0.8, 7, 0.8, 3, 0.1, 5, 0.1, 1, 0.2, 2, 0.3, 3, 2.5)
  duration:k = (GrainDur * 1000) / kGrainRate             // grain dur in milliseconds, relative to grain rate

  env_attack:i = gSigmoRise                               // grain attack shape (from table)
  env_decay:i = gSigmoFall                                // grain decay shape (from table)
  sustain_amount:k = linseg:k(0, 16, 0, 2, 0.9, 12, 0.9, 5, 0.2)
  a_d_ratio:k = linseg:k(0.5, 30, 0.5, 5, 0.25, 4, 0.25, 3, 0.1, 7, 0.1, 1, 0.5)

  env2amt:k = linseg:k(0, 30, 0, 5, 0.5)

  env2tab:i = gExpFall                                    // secondary grain shape (from table), enveloping the whole grain if used

  // grain pitch (transpose, or "playback speed")
  wavfreq:k = 1                                           // transposition factor (playback speed) of audio inside grains,

  // pitch sweep
  sweepshape:k = 0.75
  wavfreqstarttab:i = ftgentmp(0, 0, 16, -2, 0, 0, 1)     // start freq scalers, per grain
  wavfreqendtab:i = ftgentmp(0, 0, 16, -2, 0, 0, 1)       // end freq scalers, per grain

  StartFreq:k = randh:k(1, kGrainRate)                    // random start frequency multiplier
  SweepAmount:k = linseg:k(0, 7, 0, 3, 1, 1, 1, 4, 0)
  StartFreq = 1 + (StartFreq * SweepAmount)               // offset, center multiplier at 1
  tablew StartFreq, 2, wavfreqstarttab                    // write start freq multiplier to table

  // FM of grain pitch (playback speed)
  PtchFmFreq:k = 440                                      // FM freq, modulating waveform pitch
  PtchFmIndex:k = 0                                       // FM index, modulating waveform pitch
  PtchFmWave:i = gSine                                    // FM waveform, modulating waveform pitch
  fmamptab:i = ftgentmp(0, 0, 16, -2, 0, 0, 1)            // FM index scalers, per grain
  fmenv:i = gTriangleWin                                  // FM index envelope, over each grain (from table)
  PtchFmIndex = PtchFmIndex + (PtchFmIndex * PtchFmFreq * 0.00001) // FM index scaling formula
  wavfm:a = oscil:a(PtchFmIndex, PtchFmFreq, PtchFmWave)  // Modulator signal for frequency modulation inside grain

  // trainlet parameters
  cosine:i = gCosine                                      // needs to be a cosine wave to create trainlets
  TrainCpsLinkA:k = linseg:k(0, 17, 0, 2, 1)
  TrainCpsLink:k = (GrainDur * TrainCpsLinkA) + (1 - TrainCpsLinkA) // crossfade between static "1" and kGrainDur
  TrainCps:k = kGrainRate / TrainCpsLink                  // set cps equal to grain freq, creating a single cycle of a trainlet inside each grain
  numpartials:k = 16                                      // number of partials in trainlet
  chroma:k = linseg:k(1, 14, 1, 3, 1.5, 2, 1.1)

  // masking
  // gain masking table, amplitude for individual grains
  gainmasks:i = ftgentmp(0, 0, 16, -2, 0, 1, 1, 1)

  gainmod:k = linseg:k(1, 19, 1, 1, 1, 3, 0.5, 1, 0.5, 6, 0.5, 7, 1)
  tablew gainmod, 3, gainmasks                            // write modified gain mask, every 2nd grain will get a modified amplitude

  // channel masking table, output routing for individual grains (zero based, a value of 0.0 routes to output 1)
  channelmasks:i = ftgentmp(0, 0, 16, -2, 0, 3, 0.5, 0.5, 0.5, 0.5)

  chanmodL:k = linseg:k(0.5, 21, 0.5, 4, 0.5, 3, 0.0, 1, 0.0, 4, 0.0, 4, 0.5)
  chanmodR:k = linseg:k(0.5, 21, 0.5, 4, 0.5, 3, 1.0, 1, 1.0, 4, 1.0, 4, 0.5)
  // write modified channel mask, sequence of 4 grains, all starting out as panned to stereo center,
  tablew chanmodL, 2, channelmasks                        // the 1st grain moving left,
  tablew chanmodR, 4, channelmasks                        // the 3rd grain moving right,
  // other grains stays at center.

  // random masking (muting) of individual grains
  randommask:k = linseg:k(0, 22, 0, 7, 0, 3, 0.5, 3, 0.0)

  // wave mix masking.
  // Set gain per source waveform per grain,
  // in groups of 5 amp values, reflecting source1, source2, source3, source4, and the 5th slot is for trainlet amplitude.
  waveamptab:i = ftgentmp(0, 0, 32, -2, 0, 0, 1, 0, 0, 0, 0)

  waveamptab1:i = ftgentmp(0, 0, 32, -2, 0, 0, 1, 0, 0, 0, 0) // vocal sample
  waveamptab2:i = ftgentmp(0, 0, 32, -2, 0, 0, 0, 1, 0, 0, 0) // sine
  waveamptab3:i = ftgentmp(0, 0, 32, -2, 0, 0, 0, 0, 0, 0, 1) // trainlet
  waveamptab4:i = ftgentmp(0, 0, 32, -2, 0, 0, 1, 0.5, 0.5, 0.4, 0) // formant 'a'
  waveamptab5:i = ftgentmp(0, 0, 32, -2, 0, 0, 1, 0.4, 0.3, 0.4, 0) // formant 'e'
  wavetabs:i = ftgentmp(0, 0, 8, -2, waveamptab1, waveamptab2, waveamptab3, waveamptab4, waveamptab5, waveamptab1, waveamptab2, waveamptab1)
  wavemorf:k = linseg:k(0, 4, 0, 3, 1, 4, 1, 5, 2, 14, 2, 5, 3, 2, 3, 2, 4, 8, 4, 1, 5, 1, 6, 1, 6, 1, 7)
  ftmorf wavemorf, wavetabs, waveamptab

  // generate waveform crossfade automation (only enabled after 52 seconds, when we want to use the 2D X axis and Y axis method to mix sources)
  WaveX:k = linseg:k(0, 52, 0, 1, 0, 1, 1, 1, 1)
  WaveY:k = linseg:k(0, 52, 0, 1, 1, 1, 1, 1, 0)

  if morftime < 52 kgoto skipXYwavemix
  // calculate gain for 4 sources from XY position
  wgain1:k = limit:k(((1 - WaveX) * (1 - WaveY)), 0, 1)
  wgain2:k = limit:k((WaveX * (1 - WaveY)), 0, 1)
  wgain3:k = limit:k(((1 - WaveX) * WaveY), 0, 1)
  wgain4:k = limit:k((WaveX * WaveY), 0, 1)

  // write to wave mix mask table
  tablew wgain1, 2, waveamptab
  tablew wgain2, 3, waveamptab
  tablew wgain3, 5, waveamptab
  tablew wgain4, 4, waveamptab
skipXYwavemix:

  // system parameter
  max_grains:i = 100                                      // max number of grains per k-period

  a1:a, a2:a, a3:a, a4:a, a5:a, a6:a, a7:a, a8:a partikkel agrainrate, distribution, disttab, sync, env2amt, env2tab, env_attack, env_decay, sustain_amount, a_d_ratio, duration, amp, gainmasks, wavfreq, sweepshape, wavfreqstarttab, wavfreqendtab, wavfm, fmamptab, fmenv, cosine, TrainCps, numpartials, chroma, channelmasks, randommask, waveform1, waveform2, waveform3, waveform4, waveamptab, asamplepos1, asamplepos2, asamplepos3, asamplepos4, wavekey1, wavekey2, wavekey3, wavekey4, max_grains

  outs a1, a2

endin
</CsInstruments>
<CsScore>
//   start  dur
i 1 0 40
</CsScore>
</CsoundSynthesizer>
