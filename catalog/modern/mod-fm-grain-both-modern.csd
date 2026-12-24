<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-fm-grain-both-modern.csd: FM of the Grain Rate and of the Grain Pitch
// Kim Ervik. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// kr = 4410

// ftables
// classic waveforms
gSine@global:i = ftgen(0, 0, 65537, 10, 1)                // sine wave
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)         // cosine wave
gTri@global:i = ftgen(0, 0, 8193, 7, 0, 2048, 1, 4096, -1, 2048, 0) // triangle wave

// grain envelope tables
gSigmoRise@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 270, 1) // rising sigmoid
gSigmoFall@global:i = ftgen(0, 0, 8193, 19, 0.5, 1, 90, 1) // falling sigmoid
gExpFall@global:i = ftgen(0, 0, 8193, 5, 1, 8193, 0.00001) // exponential decay
gTriangleWin@global:i = ftgen(0, 0, 8193, 7, 0, 4096, 1, 4096, 0) // triangular window

// main instrument

instr 3

  waveform1:k = gSine
  wave1Single:k = 1

  // Written by Kim Ervik 2013.
  // Some parts of the code (for partikkel parameter handling)
  // borrowed from examples given by Oeyvind Brandtsegg

  // select source waveforms 2,3 and 4 (waveform 1 is selected outside of this include file, in the including instrument)
  waveform2:k = gSine
  waveform3:k = gSine
  waveform4:k = gSine
  // Set to 0 with complex waveforms, and 1 with sampled sound
  wave2Single:k = 0
  wave3Single:k = 0
  wave4Single:k = 0
  // Find the lengh of a table in samples and in second. Is used to calculate the normal pitch.
  filen1:k = tableng:k(waveform1)
  filen2:k = tableng:k(waveform2)
  filen3:k = tableng:k(waveform3)
  filen4:k = tableng:k(waveform4)
  fildur1:k = filen1 / sr
  fildur2:k = filen2 / sr
  fildur3:k = filen3 / sr
  fildur4:k = filen4 / sr
  // With complex waveforms this parameter gives cycles per second. With sampled sound, 1 is the normal pitch
  wavekey1:k = 1
  wavekey2:k = 220
  wavekey3:k = 220
  wavekey4:k = 220

  // Calculate the normal pitchen of a sampled sound (do not apply to complex waveforms)
  wavekey1 = (wave1Single > 0 ? wavekey1 : wavekey1 / fildur1)
  wavekey2 = (wave2Single > 0 ? wavekey2 : wavekey2 / fildur2)
  wavekey3 = (wave3Single > 0 ? wavekey3 : wavekey3 / fildur3)
  wavekey4 = (wave4Single > 0 ? wavekey4 : wavekey4 / fildur4)

  // Sampleposistion
  isamplepos1:i = 0
  isamplepos2:i = 0
  isamplepos3:i = 0
  isamplepos4:i = 0

  TimeRate:k = 1                                          // time pointer rate
  asamplepos1:a = phasor:a(TimeRate / fildur1)
  asamplepos2:a = phasor:a(TimeRate / fildur2)
  asamplepos3:a = phasor:a(TimeRate / fildur3)
  asamplepos4:a = phasor:a(TimeRate / fildur4)

  // mix initial phase and moving phase value (moving phase only for sampled waveforms, single cycle waveforms use static samplepos)
  asamplepos2 = 0                                         // asamplepos2*(1-kwave2Single) + isamplepos2
  asamplepos3 = 0                                         // asamplepos3*(1-kwave3Single) + isamplepos3
  asamplepos4 = 0                                         // asamplepos4*(1-kwave4Single) + isamplepos4

  // other granular synthesis parameters

  // amplitude
  amp:k = ampdbfs(-9)
  sync:a = a(0.0)                                         // set the sync input to zero (disable external sync)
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
  // Set gain per source waveform per grain,
  // in groups of 5 amp values, reflecting source1, source2, source3, source4, and the 5th slot is for trainlet amplitude.
  waveamptab:i = ftgentmp(0, 0, 32, -2, 0, 0, 1, 0, 0, 0, 0)
  // system parameter
  max_grains:i = 100                                      // max number of grains per k-period

  // Per grain control tabel
  amp = p4
  kgrainrate:k = cpspch(p5)
  wavfreq = kgrainrate * p6

  // FM av grain rate

  GrFMratio:k = p8
  GrFmIndex = p7
  GrFMmodFrek:k = GrFMratio * kgrainrate                  // FM freq, modulating waveform pitch
  GrFmWave = gSine                                        // FM waveform, modulating waveform
  GrFmIndex = GrFmIndex * kgrainrate                      // FM index scaling formula
  GrRateFm:a = oscil:a(GrFmIndex, GrFMmodFrek, GrFmWave)  // Modulator signal for frequency modulation of grain rate
  agrainrate = kgrainrate + GrRateFm

  RelDur:k = 1
  kgrainrate = downsamp(agrainrate)
  duration = (RelDur * 1000) / kgrainrate

  // FM av grain pitch (playback speed)

  PtchFMratio:k = p10                                     // FM freq, modulating waveform pitch
  PtchFmFreq = PtchFMratio * kgrainrate                   // FM freq, modulating waveform pitch
  PtchFmIndex = p9                                        // FM index, modulating waveform pitch
  PtchFmWave = gSine                                      // FM waveform, modulating waveform pitch
  fmamptab = ftgentmp(0, 0, 16, -2, 0, 0, 1)              // FM index scalers, per grain
  fmenv = gTriangleWin                                    // FM index envelope, over each grain (from table)
  PtchFmIndex = PtchFmIndex + (PtchFmIndex * PtchFmFreq * 0.00001) // FM index scaling formula
  wavfm = oscili:a(PtchFmIndex, PtchFmFreq, PtchFmWave)   // Modulator signal for frequency modulation inside grain

  a1:a, a2:a, a3:a, a4:a, a5:a, a6:a, a7:a, a8:a partikkel agrainrate, distribution, disttab, sync, env2amt, env2tab, env_attack, env_decay, sustain_amount, a_d_ratio, duration, amp, gainmasks, wavfreq, sweepshape, wavfreqstarttab, wavfreqendtab, wavfm, fmamptab, fmenv, cosine, TrainCps, numpartials, chroma, channelmasks, randommask, waveform1, waveform2, waveform3, waveform4, waveamptab, asamplepos1, asamplepos2, asamplepos3, asamplepos4, wavekey1, wavekey2, wavekey3, wavekey4, max_grains

  Attack:i = 0.001
  Decay:i = 0
  Sustain:i = 1
  Rel:i = 0.1

  AmpEnv:k = linsegr:k(0, Attack, 1, Decay, Sustain, Rel, 0)

  outs (a1 * AmpEnv) * 2.8, (a2 * AmpEnv) * 2.8

endin
</CsInstruments>
<CsScore>
// Grain rate modulation with Modulation ratio at 0.5
// Grain rate FM Grain Pitch FM
//instr start dur amp grRate grPitch FMindex FMratio FMindex FMratio
i 3     0     .7  0.5 9      1       0.5     0.5     0       .33333333333333333
i 3     ^+1   .7  .   9.04   .       .       .       .       .
i 3     ^+1   1.5 .   9.02   .       .       .       .       .

// Grain Pitch modulation with modulation ratio at 0.3
// Grain rate FM Grain Pitch FM
//instr start dur amp grRate grPitch FMindex FMratio FMindex FMratio
i 3     ^+2   .7  0.5 9      1       0       0.5     0.5     .33333333333333333
i 3     ^+1   .7  .   9.04   .       .       .       .       .
i 3     ^+1   1.5 .   9.02   .       .       .       .       .

// A combination of the two above
// Grain rate FM Grain Pitch FM
//instr start dur amp grRate grPitch FMindex FMratio FMindex FMratio
i 3     ^+2   .7  0.5 9      1       0.5     0.5     0.5     .33333333333333333
i 3     ^+1   .7  .   9.04   .       .       .       .       .
i 3     ^+1   1.5 .   9.02   .       .       .       .       .
</CsScore>
</CsoundSynthesizer>
