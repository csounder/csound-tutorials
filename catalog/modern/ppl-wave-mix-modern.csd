<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-wave-mix-modern.csd: Particles from Four Sounds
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

// partikkel instr
instr 1

  // setup of source waveforms
  // (needs to be done first, because grain pitch and time pointer depends on source waveform lengths)

  // select source waveforms
  waveform1:k = gStruglKor                                // source audio waveform 1
  wave1Single:k = 0                                       // flag to set if waveform is single cycle (set to zero for sampled waveforms)
  waveform2:k = gChoir                                    // source audio waveform 2
  wave2Single:k = 0                                       // flag to set if waveform is single cycle (set to zero for sampled waveforms)
  waveform3:k = gCello                                    // source audio waveform 3
  wave3Single:k = 0                                       // flag to set if waveform is single cycle (set to zero for sampled waveforms)
  waveform4:k = gVibLine                                  // source audio waveform 4
  wave4Single:k = 0                                       // flag to set if waveform is single cycle (set to zero for sampled waveforms)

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
  wavekey1:k = 1
  wavekey2:k = semitone(-5)                               // here used to transpose each sample to a compatible pitch
  wavekey3:k = semitone(10)                               // here used to transpose each sample to a compatible pitch
  wavekey4:k = semitone(-3)                               // here used to transpose each sample to a compatible pitch

  // set original key dependant on waveform length (only for sampled waveforms, not for single cycle waves)
  wavekey1 = (wave1Single > 0 ? wavekey1 : wavekey1 / fildur1)
  wavekey2 = (wave2Single > 0 ? wavekey2 : wavekey2 / fildur2)
  wavekey3 = (wave3Single > 0 ? wavekey3 : wavekey3 / fildur3)
  wavekey4 = (wave4Single > 0 ? wavekey4 : wavekey4 / fildur4)

  // time pointer (phase). This can be independent for each source waveform.
  isamplepos1:i = 0.2                                     // initial phase for wave source 1
  isamplepos2:i = 0.2                                     // initial phase for wave source 2
  isamplepos3:i = 0.2                                     // initial phase for wave source 3
  isamplepos4:i = 0.2                                     // initial phase for wave source 4

  TimeRate:k = 0.7                                        // time pointer rate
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
  amp:k = ampdbfs(-3)                                     // output amplitude

  // sync
  sync:a = a(0.0)                                         // set the sync input to zero (disable external sync)

  // grain rate
  kGrainRate:k = 12.0                                     // number of grains per second

  // grain rate FM
  GrFmFreq:k = kGrainRate / 4                             // FM freq for modulating the grainrate
  GrFmIndex:k = 0.0                                       // FM index for modulating the grainrate (normally kept in a 0.0 to 1.0 range)
  GrFmWave:i = gSine                                      // FM waveform, for modulating the grainrate
  GrFmSig:a = oscil:a(GrFmIndex, GrFmFreq, GrFmWave)      // audio signal for frequency modulation of grain rate
  agrainrate:a = kGrainRate + (GrFmSig * kGrainRate)      // add the modulator signal to the grain rate signal

  // distribution
  distribution:k = 0.0                                    // grain random distribution in time
  disttab:i = ftgentmp(0, 0, 16, 16, 1, 16, -10, 0)       // probability distribution for random grain masking

  // grain shape
  GrainDur:k = 2.5                                        // length of each grain relative to grain rate
  duration:k = (GrainDur * 1000) / kGrainRate             // grain dur in milliseconds, relative to grain rate

  env_attack:i = gSigmoRise                               // grain attack shape (from table)
  env_decay:i = gSigmoFall                                // grain decay shape (from table)
  sustain_amount:k = 0.0                                  // balance between enveloped time(attack+decay) and sustain level time, 0.0 = no time at sustain level
  a_d_ratio:k = 0.5                                       // balance between attack time and decay time, 0.0 = zero attack time and full decay time

  env2amt:k = 0.0                                         // amount of secondary enveloping per grain (e.g. for fof synthesis)
  env2tab:i = gExpFall                                    // secondary grain shape (from table), enveloping the whole grain if used

  // grain pitch (transpose, or "playback speed")
  wavfreq:k = 1                                           // transposition factor (playback speed) of audio inside grains,

  // pitch sweep
  sweepshape:k = 0.5                                      // grain wave pitch sweep shape (sweep speed), 0.5 is linear sweep
  wavfreqstarttab:i = ftgentmp(0, 0, 16, -2, 0, 0, 1)     // start freq scalers, per grain
  wavfreqendtab:i = ftgentmp(0, 0, 16, -2, 0, 0, 1)       // end freq scalers, per grain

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
  TrainCps:k = kGrainRate                                 // set cps equal to grain freq, creating a single cycle of a trainlet inside each grain
  numpartials:k = 7                                       // number of partials in trainlet
  chroma:k = 3                                            // chroma, falloff of partial amplitude towards sr/2

  // masking
  // gain masking table, amplitude for individual grains
  gainmasks:i = ftgentmp(0, 0, 16, -2, 0, 0, 1)

  // channel masking table, output routing for individual grains (zero based, a value of 0.0 routes to output 1)
  channelmasks:i = ftgentmp(0, 0, 16, -2, 0, 0, 0.5)

  // random masking (muting) of individual grains
  randommask:k = 0

  // wave mix masking.
  // Set gain per source waveform per grain,
  // in groups of 5 amp values, reflecting source1, source2, source3, source4, and the 5th slot is for trainlet amplitude.
  waveamptab:i = ftgentmp(0, 0, 32, -2, 0, 0, 1, 0, 0, 0, 0)

  // generate crossfade automation
  WaveX:k = linseg:k(0, 1, 0, 1, 1, 1, 1)
  WaveY:k = linseg:k(0, 1, 1, 1, 1, 1, 0)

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

  // system parameter
  max_grains:i = 100                                      // max number of grains per k-period

  a1:a, a2:a, a3:a, a4:a, a5:a, a6:a, a7:a, a8:a partikkel agrainrate, distribution, disttab, sync, env2amt, env2tab, env_attack, env_decay, sustain_amount, a_d_ratio, duration, amp, gainmasks, wavfreq, sweepshape, wavfreqstarttab, wavfreqendtab, wavfm, fmamptab, fmenv, cosine, TrainCps, numpartials, chroma, channelmasks, randommask, waveform1, waveform2, waveform3, waveform4, waveamptab, asamplepos1, asamplepos2, asamplepos3, asamplepos4, wavekey1, wavekey2, wavekey3, wavekey4, max_grains

  outs a1 * 2.4, a2 * 2.4

endin
</CsInstruments>
<CsScore>
//   start  dur
i 1 0 4
</CsScore>
</CsoundSynthesizer>
