<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-noise-glide-modern.csd: Risset's Falling Noise
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 8192, 1)
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)
Tab4@global:i = ftgen(4, 0, 8192, 21, 1)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  cps:i = cpsmidinn(p4)
  amp:i = 0.244
  amp2:i = 0.061
  pch:i = cps                              // starting pitch
  pch2:i = cps * 0.0625                    // ending pitch
  res:k init 0.01                          // controller 1, .01 to .2
  ifn:i = 4                                // uniform white noise
  env2:k = expon:k(pch, 8, pch2)           // pitch envelope
  env3:k = line:k(amp, 8, amp2)            // amplitude envelope
  osc:a = oscil:a(env3, 440, ifn)          // generates sound
  abp:a = butterbp(osc, env2, env2 * res)  // bandpass filter
  abp = butterbp(abp, env2, env2 * res)    // bandpass filter
  osc = balance(abp, osc)                  // balance filtered sound w/ original
  env:k = linseg:k(0, 8 * 0.125, 1, 8 * 0.875, 0) // post amplitude envelope
  osc = osc * env                          // applies amplitude envelope to signal
  mgate:k = linsegr:k(0, 0.01, 1, 2, 0)
  outs osc * mgate, osc * mgate            // outs the signals

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
