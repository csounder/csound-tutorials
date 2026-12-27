<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-voice-on-pitch-modern.csd: Pitch Correction for a Voice
// Ffanci Silvain. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode m_pitchcorrect(ain:a, smooth:k, trans:k, eepform:k, strength:k, hold:k, ompress:k, bypass:k, fftsize:i):a
  lastfreq:k init 110                           // last frequency, after processing
  basefreq:i = 220                              // base frequency for note calculation
  basemidinote:i = 57                           // MIDI note number corresponding to ibasefreq
  if ompress == 1 then                          // No compression
  comp:a = ain
  else                                          // Compress the signal
  comp = compress(ain, ain, 8, 48, 60, ompress, 0.0001, 0.35, 0.001)
  comp = comp * 3 * ompress
  endif
  // Delay the input signal, so bypass will be smooth
  buf:a delayr 0.1
  del:a = deltapn(fftsize)
  delayw comp
  if bypass == 0 then
  // FFT analyse the audio signal and run the pitch tracker on it
  fsrc:f = pvsanal(comp, fftsize, fftsize / 4, fftsize, 1)
  fsig:f = pvslock(fsrc, 1)
  freq:k, amp:k pvspitch fsig, 0.04
  if freq > 10 then                             // below 10Hz is not a wanted frequency/an error
  kgoto Process
  else
  freq = lastfreq
  endif
  else                                          // Output the delayed input signal so it alligns to the analysed one
  aout:a = del
  kgoto Output
  endif
  // Do the real work
Process:
  // Set up the Sample and HOld
  kphs:k = phasor:k(hold)
  trig:k = diff:k((1 - kphs))
  tmpmidinote:k = round(12 * (log(freq / basefreq) / log(2)) + basemidinote + trans)
  // calculate the nearest MIDI note, so we can get a frequency from that
  midinote:k = samphold:k(tmpmidinote, trig)
  realnote:k = cpsmidinn(midinote)
  lastfreq = realnote
  tmpratio:k = realnote / freq
  ratio:k = (tmpratio * strength) + (1 - strength) // the correction factor for the original frequency
  ratiofilt:k = portk(ratio, smooth, basefreq)  // smooth it
  fpitched:f = pvscale(fsig, ratiofilt, eepform) // shift it
  done:a = pvsynth(fpitched)
  aout = balance(done, del)
  kgoto Output
Output:
  xout aout
endop

instr 1
  Smooth:k init 0.02                            // Smoothing in seconds, 0.001 to 0.3
  Trans:k init 0                                // Transpose in semitones, -12 to 12
  Strength:k init 1                             // Strength, 0 to 1
  Hold:k init 100                               // Steps in a second, 2 to 200
  ain:a = diskin2:a("fox.wav", 1, 0, 1)         // the live input
  tun:a = m_pitchcorrect(ain, Smooth, Trans, 0, Strength, Hold, 1, 0, 1024)
  aout:a = tun * 0.7
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
