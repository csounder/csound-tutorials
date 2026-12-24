<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-spectrum-array-modern.csd: The Spectrum as a List of Numbers
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gfil@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)

instr FFT_HighPass
  fftsize:i = 2048                // fft size set to pvstanal default
  fsrc:f = pvstanal:f(1, 1, 1, gfil) // create fsig stream from function table
  kArr:k[] init fftsize + 2       // create array for bin data
  flag:k = pvs2array(kArr, fsrc)  // export data to array

  // if kflag has reported a new write action ...
  if changed(flag) == 1 then
  // ... set amplitude of first 40 bins to zero:
  ndx:k = 0
  while ndx <= 80 do
  kArr[ndx] = 0
  ndx += 2                        // change only even array index = bin amplitude
  od
  endif

  fres:f = pvsfromarray(kArr)     // read modified data back to fres
  aout:a = pvsynth(fres)          // and resynth
  outs aout * 4.7, aout * 4.7

endin
</CsInstruments>
<CsScore>
i "FFT_HighPass" 0 2.7
</CsScore>
</CsoundSynthesizer>
