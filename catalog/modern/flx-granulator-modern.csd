<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-granulator-modern.csd: A Simple Granulator
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// load sample to table and create half sine envelope
gSample@global:i = ftgen(0, 0, 0, -1, "fox.wav", 0, 0, 1)
gHalfSine@global:i = ftgen(0, 0, 1024, 9, 0.5, 1, 0)

instr Granulator
  // input parameters as described in text
  SndTab:i = gSample  // table with sample
  SampleLen:i = ftlen(SndTab) / sr
  Pointer:k = linseg:k(0, SampleLen, SampleLen)
  GrainDur:i = 30     // milliseconds
  Transpos:i = -100   // cent
  Volume:i = -6       // dB
  Env:i = gHalfSine   // table with envelope
  iPan:i = 0.5        // panning 0-1
  Density:i = 50      // Hz (grains per second)
  Distribution:i = 0.5 // 0-1
  // perform: call grains over time
  Trig:k = metro(Density)
  if Trig == 1 then
  Offset:k = random:k(0, Distribution / Density)
  schedulek("Grain", Offset, GrainDur / 1000, SndTab, SampleLen, Pointer, cent(Transpos), Volume, Env, iPan)
  endif
endin

instr Grain
  // input parameters
  SndTab:i = p4
  SampleLen:i = p5
  iStart:i = p6
  Speed:i = p7
  Volume:i = p8       // dB
  EnvTab:i = p9
  iPan:i = p10
  // perform
  Env:a = poscil3:a(ampdb(Volume), 1 / p3, EnvTab)
  Sound:a = poscil3:a(Env, Speed / SampleLen, SndTab, iStart / SampleLen)
  aL:a, aR:a pan2 Sound, iPan
  outs aL * 2.5, aR * 2.5
endin
</CsInstruments>
<CsScore>
i "Granulator" 0 3
</CsScore>
</CsoundSynthesizer>
