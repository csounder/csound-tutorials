<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-spectrum-in-tables-modern.csd: A Spectrum Goes through Two Tables
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  fftsize:i = 2048               // FFT size
  iol:i = 4                      // Overlap factor
  hop:i = fftsize / iol          // hop size
  iwindow:i = fftsize * 2        // window size (can be larger than FFT)
  wintype:i = 2
  NumBins:i = (fftsize / 2) + 1  // The number of used bins+1 for use by the table
  freq:i = ftgen(0, 0, NumBins, 2, 0)
  amp:i = ftgen(0, 0, NumBins, 2, 0)

  // function table for remapping the data
  warpfunction:i = ftgen(0, 0, NumBins, -7, 0, NumBins, NumBins)
  // ain1, ain2 diskin "/Volumes/Sounds/vocal noises/mm-ah hrmonics.aiff", 1
  in1:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  in1 = dcblock(in1)
  fsig1:f = pvsanal(in1, fftsize, hop, iwindow, wintype)
  // export fsig amplitude and frequency data to table
  flag:k = pvsftw(fsig1, amp, freq)

  if (flag > 0) then             // only proc when frame is ready
  // read data back to fsrc
  pvsftr fsig1, amp, freq
  endif

  out1:a = pvsynth(fsig1)
  outall out1
endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
