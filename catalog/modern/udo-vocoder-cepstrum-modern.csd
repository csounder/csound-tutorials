<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-vocoder-cepstrum-modern.csd: A Synthesizer Speaks
// Ffanci Silvain. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode m_vocoder(carrier:a, modulator:a, bands:k, ompress:k, bypass:k, fftsize:i):a
  if bypass == 0 then        // Only process the signal if not bypassed
  if ompress == 1 then       // Only use the compressor if ratio is not 1
  compmod:a = modulator
  else                       // Compress and apply makeup gain
  compmod = compress(modulator, modulator, 8, 48, 60, ompress, 0.0001, 0.35, 0.01)
  compmod = compmod * 2.2 * ompress
  endif
  // FFT analyse the input signals
  fmodulator:f = pvsanal(compmod, fftsize, fftsize / 4, fftsize, 1)
  fcarrier:f = pvsanal(carrier, fftsize, fftsize / 4, fftsize, 1)
  fvoc:f = pvsvoc(fmodulator, fcarrier, 1, 1, bands)
  aout:a = pvsynth(fvoc)
  // Delay the original audio voice input by the size of the fft, so
  // it alligns with the processed signal
  buf:a delayr 0.1
  del:a = deltapn(fftsize)
  delayw compmod
  aout = balance(aout, del)  // adapt the volume of the vocoder output
  kgoto Output
  else                       // Output the origina signal, because we're bypassed
  aout = modulator
  kgoto Output
  endif
Output:
  xout aout
endop

instr 1
  Bands:k init 60            // Detail, 10 to 120
  Chord:k init 110           // Pitch of the synthesizer, 50 to 440
  Comp:k init 2              // Compress the voice, 1 to 6
  ain:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  car:a = vco2(0.2, Chord)
  car2:a = vco2(0.2, Chord * 1.498)
  car3:a = vco2(0.2, Chord * 2.003)
  aout:a = m_vocoder(car + car2 + car3, ain, Bands, Comp, 0, 1024)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
