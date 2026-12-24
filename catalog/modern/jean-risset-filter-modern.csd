<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-risset-filter-modern.csd: The Endless Filter Sweep
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 20, 6, 1, 1)
Tab2@global:i = ftgen(2, 0, 16384, -5, 1, 16384, 1024)

opcode m_risset_int(ain:a, start_freq:k, kq:k, ioctave:i, dirfac:k, kphs:k, phs_shift:i, iter:i, iwindow:i, rise:i):a

  if (iter >= (ioctave - 1)) goto Output

  band:a = m_risset_int(ain, start_freq, kq, ioctave, dirfac, kphs, phs_shift, (iter + 1), iwindow, rise)

  // Start the real work
Output:
  // Calculate the phasor for the amp modulator (always going forwards)
  kphasor:k = wrap:k((kphs + (phs_shift * iter)), 0, 1)
  // calculate the phasor for the freq modulator (forwards or backwards
  // depending on the direction up/down
  fphasor:k = wrap:k((kphasor * dirfac), 0, 1)
  kfm:k = table3:k(fphasor * (ioctave / 10), rise, 1, 0, 0)
  kfm = kfm * start_freq

  // Calculate the amp modulator
  kam:k = table3:k(kphasor, iwindow, 1, 0, 1)

  // Process the input by the bandpass filter
  filt:a = butterbp(ain * kam, kfm, kq)
  mix:a = (band + filt)
  xout mix
endop

opcode m_risset_filter(ain:a, level:k, rate:k, ioctave:i, centre:k, kq:k, direction:k, iwindow:i, rise:i):a

  // Limit the octave between 3 and 10 and make sure we only get int numbers
  ioctave = limit:i(ceil(ioctave), 3, 10)

  // Calculate correct rate
  rate = rate / ioctave

  // Set the start frequency
  start_freq:k = centre * semitone(-ioctave / 2 * 12)

  // set up direction factor
  if direction < 0 then
  dirfac:k = -1
  else
  dirfac = 1
  endif

  // Set up the phasor and phase shift increments for the filters
  kphs:k = phasor:k(rate)
  phs_shift:i = 1 / ioctave
  filt:a = m_risset_int(ain, start_freq, kq, ioctave, dirfac, kphs, phs_shift, 0, iwindow, rise)

  // Scale the output

  xout filt * level
endop

instr 1
  level:k init 10       // output volume of the filter
  rate:k init 0.1       // rate/tempo of the Risset glissando
  ioctave:i = 8         // Number of octaves to use
  centre:k init 660     // Centre frequency of the glissando
  kq:k init 8           // Q-value or bandwidt of the filters
  direction:k init 1    // Rising up, -1: going down
  iwindow:i = 1         // Stored Gaussian window
  rise:i = 2            // Stored exponential function
  anoise:a = rand:a(1)  // Generate random noise as audio in
  filt:a = m_risset_filter(anoise, level, rate, ioctave, centre, kq, direction, iwindow, rise)
  aout:a = filt + anoise * 0.1 // Mix filter output and original input
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
