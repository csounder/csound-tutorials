<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-stretch-compared-modern.csd: Three Time Stretchers Compared
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// we load a sound file into a buffer
gFox@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)

instr ts_pvstanal

  // we use the opcode pvstanal to read the sound in the buffer
  Timescale:k = 0.1  // ten times slower
  OnsetDetect:k = 0  // try 1 instead
  FFTsize:i = 2048
  HopRatio:i = 4     // try 8 instead
  Hopsize:i = FFTsize / HopRatio
  DbThresh:i = 1
  fSound:f = pvstanal:f(Timescale, 1, 1, gFox, OnsetDetect, 1, 0, FFTsize, Hopsize, DbThresh)

  // then we go simply back to time domain
  aOut:a = pvsynth(fSound)

  // output
  outs aOut, aOut

endin

instr ts_mincer

  // i have to create a time pointer for 10 times slower
  TimePointer:a = line:a(0, 10, 1)

  // the mincer opcode
  Lock:k = 0         // try 1
  FFTsize:i = 2048   // try 1024 and 512
  Decimator:i = 4    // try 8
  aOut:a = mincer:a(TimePointer, 1, 1, gFox, Lock, FFTsize, Decimator)

  // output
  outs aOut, aOut

endin

instr ts_paulstretch

  WinSizeSec:i = 0.2 // try 0.1 instead
  aOut:a = paulstretch(10, WinSizeSec, gFox)
  outs aOut, aOut

endin
</CsInstruments>
<CsScore>
i "ts_pvstanal"    0  14
i "ts_mincer"      15 14
i "ts_paulstretch" 30 14
</CsScore>
</CsoundSynthesizer>
