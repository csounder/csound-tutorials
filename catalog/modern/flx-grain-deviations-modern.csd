<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-grain-deviations-modern.csd: Granulator: Everything a Little Off
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSample@global:i = ftgen(0, 0, 0, -1, "fox.wav", 0, 0, 1)
gHalfSine@global:i = ftgen(0, 0, 1024, 9, 0.5, 1, 0)

instr Granulator
  // standard input parameter
  SndTab:i = gSample
  SampleLen:i = ftlen(SndTab) / sr
  iStart:i = 0           // sec
  PointerSpeed:k = 2 / 3
  iGrainDur:i = 30       // milliseconds
  iTranspos:i = -100     // cent
  Volume:i = -6          // dB
  Env:i = gHalfSine      // table with envelope
  iPan:i = 0.5           // panning 0-1
  Density:i = 50         // Hz (grains per second)
  Distribution:i = 0.5   // 0-1
  // random deviations (for demonstration set to p-fields)
  PointerRndDev:i = p4   // sec
  GrainDurRndDev:i = p5  // percent
  TransposRndDev:i = p6  // cent
  VolumeRndDev:i = p7    // dB
  PanRndDev:i = p8       // as in iPan
  // perform
  kPhasor:k = phasor:k(PointerSpeed / SampleLen, iStart / SampleLen)
  Trig:k = metro(Density)
  if Trig == 1 then
  Pointer:k = kPhasor * SampleLen + rnd31:k(PointerRndDev, 0)
  Offset:k = random:k(0, Distribution / Density)
  GrainDurDiff:k = rnd31:k(GrainDurRndDev, 0) // percent
  kGrainDur:k = iGrainDur * 2^(GrainDurDiff / 100) // ms
  kTranspos:k = cent(iTranspos + rnd31:k(TransposRndDev, 0))
  Vol:k = Volume + rnd31:k(VolumeRndDev, 0)
  kPan:k = iPan + rnd31:k(PanRndDev, 0)
  schedulek("Grain", Offset, kGrainDur / 1000, SndTab, SampleLen, Pointer, kTranspos, Vol, Env, kPan)
  endif
endin

instr Grain
  // input parameters
  SndTab:i = p4
  SampleLen:i = p5
  iStart:i = p6
  Speed:i = p7
  Volume:i = p8          // dB
  EnvTab:i = p9
  iPan:i = p10
  // perform
  Env:a = poscil3:a(ampdb(Volume), 1 / p3, EnvTab)
  Sound:a = poscil3:a(Env, Speed / SampleLen, SndTab, iStart / SampleLen)
  aL:a, aR:a pan2 Sound, iPan
  outs aL, aR
endin
</CsInstruments>
<CsScore>
t 0 40
// Random Deviations: Pointer GrainDur Transp Vol Pan
// RANDOM POINTER DEVIATIONS
i "Granulator" 0 2.7 0   0 0 0 0  // normal pointer
i .            3 .   0.1 0 0 0 0  // slight trembling
i .            6 .   1   0 0 0 0  // chaotic jumps
// RANDOM GRAIN DURATION DEVIATIONS
i . 10 . 0 0   0 0 0  // no deviation
i . 13 . 0 100 0 0 0  // 100%
i . 16 . 0 200 0 0 0  // 200%
// RANDOM TRANSPOSITION DEVIATIONS
i . 20 . 0 0 0    0 0  // no deviation
i . 23 . 0 0 300  0 0  // Â±300 cent maximum
i . 26 . 0 0 1200 0 0  // Â±1200 cent maximum
// RANDOM VOLUME DEVIATIONS
// RANDOM PAN DEVIATIONS
</CsScore>
</CsoundSynthesizer>
