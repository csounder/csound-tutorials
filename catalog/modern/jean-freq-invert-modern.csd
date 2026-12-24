<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-freq-invert-modern.csd: The Spectrum Upside Down
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode m_freqinverter(ain:a, kmin:k, kmax:k, center:k, cut:k, bypass:k, fftsize:i):a

  overlap:i = fftsize / 64
  winsize:i = fftsize
  wintype:i = 1
  fftres:i = sr / fftsize
  fftbins:i = (fftsize / 2) + 1
  fnf:i = ftgen(0, 0, fftsize, 7, 0)          // table allocated for input frequencies
  fng:i = ftgen(0, 0, fftsize, 7, 0)          // Table allocated for output frequencies
  fna:i = ftgen(0, 0, fftsize, 7, 0)          // Table allocted for input amplitudes
  fnb:i = ftgen(0, 0, fftsize, 7, 0)          // Table allocated for output amplitudes

  // Delay the original signal to get smooth bypass crossing
  buf:a delayr 0.1
  del:a = deltapn(fftsize)
  delayw ain

  if bypass == 0 then
  kgoto Process
  else
  aout:a = del
  kgoto Output
  endif

Process:
  // Set the basic parameters of the opcode
  lowbw:k = center - kmin
  highbw:k = kmax - center
  factor:k = highbw / lowbw
  // FFT analyse the input and write it into a table
  fsig:f = pvsanal(ain, fftsize, overlap, winsize, wintype)
  fsrc:f = pvslock(fsig, 1)
  flag:k = pvsftw(fsrc, fna, fnf)

  if flag == 1 then
  // We have analysis data, that we can process
  ndx:k = 0
loop:
  freq:k = tab:k(ndx, fnf)
  amp:k = tab:k(ndx, fna)
  // Calculate the new frequency from the current one
  if freq <= center then
  if freq >= kmin then
  newfreq:k = center + factor * (freq - kmin)
  else
  newfreq = freq
  if cut != 1 then
  amp = 0
  endif
  endif
  else
  if freq <= kmax then
  newfreq = (freq - center) / factor + kmin
  else
  newfreq = freq
  if cut != 0 then
  amp = 0
  endif
  endif
  endif
  // Calculate the number of the new band/bin
  if newfreq != freq then
  newndx:k = (floor(newfreq / fftres) - 1)
  else
  newndx = ndx
  endif
  newndx = limit:k(newndx, 0, (fftbins - 1))  // make sure we accidentally overstep the band/bin numbers
  // Write the output frequency and amplitude to the output tables
  tabw newfreq, newndx, fng
  tabw amp, newndx, fnb
  loop_le ndx, 1, fftbins, loop
  endif
  // Convert the tables back to f-signals and resynthesis them
  pvsftr fsrc, fnb, fng
  syn:a = pvsynth(fsrc)
  aout = balance(syn, del)

Output:
  xout aout
endop

instr 1
  setksmps 1
  ain:a = soundin(p4)
  kmin:k init 50
  kmax:k init 5000
  centre:k init p5
  cut:k init p6
  bypass:k init 0
  fftsize:i = 1024
  aout:a = m_freqinverter(ain, kmin, kmax, centre, cut, bypass, fftsize)
  aout = aout * 0.3
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 2.757 "fox.wav"   500  0
i 1 + .     "fox.wav"   500  1
i 1 . .     "fox.wav"   1000 0
i 1 . .     "fox.wav"   1000 1
i 1 . .     "fox.wav"   200  0
i 1 . .     "fox.wav"   200  1
i 1 . 2     "beats.wav" 500  0
i 1 + .     "beats.wav" 200  0
i 1 . .     "beats.wav" 100  1
e
</CsScore>
</CsoundSynthesizer>
