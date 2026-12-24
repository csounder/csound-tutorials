<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bqrez-modern.csd: A Filter with a Loud Peak
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  // Use a nice sawtooth waveform.
  sig:a = vco(16000, 220, 1)

  // Vary the filter-cutoff frequency from .2 to 2 KHz.
  fco:k = line:k(200, p3, 2000)

  // Set the resonance amount.
  res:k init 0.99

  a1:a = bqrez(sig, fco, res)

  outall a1 / 37236
endin
</CsInstruments>
<CsScore>
i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
