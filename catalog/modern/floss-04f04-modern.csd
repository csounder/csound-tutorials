<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04f04-modern.csd: Clouds from grain3
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by Iain McCurdy

// waveforms used for granulation
gSaw@global:i = ftgen(1, 0, 4096, 7, 0, 4096, 1)
giSq@global:i = ftgen(2, 0, 4096, 7, 0, 2046, 0, 0, 1, 2046, 1)
gTri@global:i = ftgen(3, 0, 4096, 7, 0, 2046, 1, 2046, 0)
gPls@global:i = ftgen(4, 0, 4096, 7, 1, 200, 1, 0, 0, 4096 - 200, 0)
giBuzz@global:i = ftgen(5, 0, 4096, 11, 20, 1, 1)

// window function - used as an amplitude envelope for each grain
// (hanning window)
gWFn@global:i = ftgen(7, 0, 16384, 20, 2, 1)

instr 1
  // random spline generates formant values in oct format
  Oct:k = rspline:k(4, 8, 0.1, 0.5)
  // oct format values converted to cps format
  CPS:k = cpsoct(Oct)
  // phase location is left at 0 (the beginning of the waveform)
  kPhs:k = 0
  // formant(frequency) randomization and phase randomization are not used
  Fmd:k = 0
  Pmd:k = 1
  // grain duration and density (rate of grain generation) created as random spline functions
  GDur:k = rspline:k(0.01, 0.2, 0.05, 0.2)
  Dens:k = rspline:k(10, 200, 0.05, 0.5)
  // maximum number of grain overlaps allowed. This is used as a CPU brake
  MaxOvr:i = 1000
  // function table for source waveform for content of the grain is randomized
  // kFn will choose a different wavefrom from the five provided once every 10 seconds
  kFn:k = randomh:k(1, 5.99, 0.1)
  // print info. to the terminal
  Sig:a = grain3(CPS, kPhs, Fmd, Pmd, GDur, Dens, MaxOvr, kFn, gWFn, 0, 0)
  outall Sig * 0.06
endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
