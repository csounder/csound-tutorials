<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-pvsfreeze-modern.csd: Freeze the Spectrum
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

// Author: Iain McCurdy (2013)
// http://iainmccurdy.org/csound.html

opcode pvsfreeze_module(ain:a, freeza:k, freezf:k, kmix:k, lev:k, iFFT:i, lock:k):a

  f_anal:f = pvsanal(ain, iFFT, iFFT / 4, iFFT, 1) // analyse audio input signal and output an fsig
  f_freeze:f = pvsfreeze(f_anal, freeza, freezf)
  f_lock:f = pvslock(f_freeze, lock)
  aout:a = pvsynth(f_lock)
  amix:a = ntrpol:a(ain, aout, kmix)  // create dry/wet mix
  xout amix * lev
endop

instr 1
  mix:k init 1                        // Mix: Mix, 0 to 1
  lev:k init 0.5                      // Mix: Level, 0 to 1
  freeza:k init 0                     // Freeze: Amplitude
  freezf:k init 0                     // Freeze: Amplitude 2
  freezb:k init 0                     // Freeze: Both
  lock:k init 0                       // Freeze: Lock phases

  // triggering of 'Freeze All' mode
  kon:k = 1
  off:k = 0
  trigon:k = trigger(freezb, 0.5, 0)
  trigoff:k = trigger(freezb, 0.5, 1)
  if (trigon == 1) then

  elseif (trigoff == 1) then

  endif

  // audio input
  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL

  // auto freeze triggering
  auto:k init 0                       // Auto: On
  thresh:k init 0.1                   // Auto: Threshold, 0.001 to 0.5
  kdelay:k init 0.1                   // Auto: Delay, 0.0001 to 0.5
  if auto == 1 then                   // if 'Auto' is on
  krms:k = rms(inL + inR)             // scan RMS of audio signal
  trig:k = trigger(krms, thresh, 0)   // if signal crosses threshold upwards
  trigdel:k = vdel_k(trig, kdelay, 0.5) // delayed version of the trigger
  if trig == 1 then                   // if initial threshold crossing occurs...

  endif
  if trigdel == 1 then                // if delayed trigger is received...

  endif
  endif

  offtrig:k = trigger(auto, 0.5, 1)   // when 'Auto' is turned off generate a trigger
  if offtrig == 1 then                // if 'Auto' is turned off...

  endif

  // set FFT attributes
  kFFT:k init 4                       // Mix: FFT size, 1 to 7: 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192

  if changed:k(kFFT) == 1 then
  reinit update
  endif
update:

  outL:a = pvsfreeze_module(inL, freeza, freezf, mix, lev, 2^(i(kFFT) + 6), lock)
  outR:a = pvsfreeze_module(inR, freeza, freezf, mix, lev, 2^(i(kFFT) + 6), lock)
  outs outL, outR
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
