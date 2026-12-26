<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-adt-modern.csd: Artificial Double Tracking
// Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0)

// % ADT - Artificial Double Tracking
// %
// % * Delay: the time the ADT signal is delayed, 10 - 50 ms. * Dra Level: the level of the original signal. * ADT Level: the level of the ADT signal. * ADT Pan: the pan position of the ADT signal, the original signal is positioned at the opposite side. * Wow: amount of low frequency playback speed variation, 0 - 0.2%. * WowFreq.: low frequency playback speed variation rate, 0 - 6Hz. * Waveform: waveform of Wow, Sine or Triangle. * Flutter: amount of high frequency playback speed variation, 0 - 0.2%. * FlutFreq.: high frequency playback speed variation rate, 4 - 60Hz. * Waveform: waveform of Flutter, Sine or Triangle.

opcode modulate(ain:a, freq:k, amp:k, type:k, kdelay:k, maxtime:i):a
  if type == 0 then
  mod:a = jspline:a(amp, freq, freq)
  elseif type == 1 then
  mod = poscil:a(amp, freq, 1)
  elseif type == 2 then
  mod = poscil:a(amp, freq, 2)
  endif

  aout:a = vdelay3(ain, kdelay * (1.00001 + mod), maxtime)
  xout aout
endop

instr 1                             // Inputs and control
  ginput@global:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  // gainput diskin2 "file.wav", 1
  gflutter_type@global:k init 0     // Flutter type, 0 to 2: Jitter | Sine | Triangle
  gflutter_freq@global:k init 9.6   // Flutter frequency, 4 to 60
  gflutter_amt@global:k init 0.008  // Flutter amount, 0 to 0.2
  gwow_type@global:k init 2         // Wow type, 0 to 2: Jitter | Sine | Triangle
  gwow_freq@global:k init 4.348     // Wow frequency, 0.1 to 6
  gwow_amt@global:k init 0.008      // Wow amount, 0 to 0.2
  gdelay_adt@global:k init 4.658    // Enable, 0.1 to 10
  gon_adt@global:k init 1           // On adt, 0 to 1
  glevel_adt@global:k init 0.81     // Level, 0 to 1
endin

instr 16                            // ADT method
  if gon_adt == 1 then
  flutter:a = modulate(ginput, gflutter_freq, gflutter_amt, gflutter_type, gdelay_adt, 100)
  wow:a = modulate(flutter, gwow_freq, gwow_amt, gwow_type, gdelay_adt, 100)
  out1:a = ginput * glevel_adt
  out2:a = wow * glevel_adt
  else
  out1 = ginput * glevel_adt
  out2 = ginput * glevel_adt
  endif
  outs out1, out2
endin
</CsInstruments>
<CsScore>
i 1  0 30
i 16 0 30
</CsScore>
</CsoundSynthesizer>
