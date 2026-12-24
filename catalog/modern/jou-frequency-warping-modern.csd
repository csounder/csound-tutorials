<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-frequency-warping-modern.csd: Frequency Warping
// Peiman Khosravi. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode warp(numbins:i, ampin:i, freqin:i, ampout:i, freqout:i, warpfunction:i):void // no outputs, 6 i-rate inputs

  // start with an empty table
  iclear:i = ftgen(0, 0, numbins, -2, 0)                  // Thanks Matt!

  tablecopy ampout, iclear
  tablecopy freqout, iclear

  // perform a do-while loop cycling through the table
  // copying data from original index to new indexes in the output tables

  index:k = 0
loop:
  // read the warp or remapping function
  kwarp:k = table:k(index, warpfunction)
  // read original data from original index points
  Amp:k = table:k(index, ampin)
  Freq:k = table:k(index, freqin)

  // write the data to the new location in a second set of Ã¢ÂÂoutputÃ¢ÂÂ tables
  tablew Amp, kwarp, ampout
  tablew Freq, kwarp, freqout

  index = index + 1                                       // incrementally increase the index number

  if (index < numbins) kgoto loop
  // go back to the top of loop section
  // if index is less than maximum FFT bin count

endop

instr 1

  fftsize:i = 2048                                        // FFT size
  iol:i = 4                                               // Overlap factor
  hop:i = fftsize / iol                                   // hop size
  iwindow:i = fftsize * 2                                 // window size (can be larger than FFT)
  wintype:i = 2

  NumBins:i = (fftsize / 2) + 1                           // The number of used bins+1 for use by the table
  freqin:i = ftgen(0, 0, NumBins, 2, 0)
  ampin:i = ftgen(0, 0, NumBins, 2, 0)
  freqout:i = ftgen(0, 0, NumBins, 2, 0)
  ampout:i = ftgen(0, 0, NumBins, 2, 0)

  // function table for remapping the data
  warpfunction:i = ftgen(0, 0, NumBins, -7, 0, NumBins, NumBins) // Unaltered

  // try these for more fun!
  // iwarpfunction ftgen 0,0,iNumBins,-7,0 ,iNumBins/2, iNumBins, 20, iNumBins/2
  // iwarpfunction ftgen 0,0,iNumBins,-7,0 ,iNumBins/4, iNumBins, 0, iNumBins/2
  // iwarpfunction ftgen 0,0,iNumBins,-7,iNumBins/20 ,iNumBins/4, 0, iNumBins/2,iNumBins
  // iwarpfunction ftgen 0,0,iNumBins,-7,20 ,iNumBins, 20;Unaltered

  // ain1, ain2 diskin "/Volumes/Sounds/vocal noises/mm-ah hrmonics.aiff", 1
  in1:a = diskin2:a("fox.wav", 1, 0, 1)                   // the live input
  in1 = dcblock(in1)
  fsig1:f = pvsanal(in1, fftsize, hop, iwindow, wintype)

  // export fsig amplitude and frequency data to table
  flag:k = pvsftw(fsig1, ampin, freqin)
  // not that iamp and ifreq have been replaced by iampin and ifreqin.
  if (flag > 0) then                                      // only proc when frame is ready

  // the UDO reference is placed here to Frequency warp the PVS data
  warp NumBins, ampin, freqin, ampout, freqout, warpfunction

  // read data back to fsrc
  pvsftr fsig1, ampout, freqout
  // note that iamp and ifreq have been replaced by iampout and ifreqout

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
