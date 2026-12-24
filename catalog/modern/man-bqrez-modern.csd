<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-bqrez-modern.csd: Bqrez
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1                          // sawtooth waveform.

  fco:k = line:k(200, p3, 2000)  // filter-cutoff frequency from .2 to 5 KHz.
  res:k = p4                     // resonance
  imode:i = p5                   // mode
  sig:a = vco(0.2, 220, 1)
  filt:a = bqrez(sig, fco, res, imode)
  sig = balance(filt, sig)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// sine wave

i 1 0 3 1  0  // low pass
i 1 + 3 30 0  // low pass
i 1 + 3 1  1  // high pass
i 1 + 3 30 1  // high pass

e
</CsScore>
</CsoundSynthesizer>
