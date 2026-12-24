<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-moogvcf-modern.csd: Moog Filter, Early Version
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  // iscale does not need to be set here because already 0dbfs = 1
  aout:a = vco(0.3, 220, 1)      // Use a nice sawtooth waveform.
  fco:k = line:k(200, p3, 2000)  // filter-cutoff frequency from .2 to 2 KHz
  rez:k init p4
  sig:a = moogvcf(aout, fco, rez)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// a sine wave

i 1 0 3 .1
i 1 + 3 .7
i 1 + 3 .95
e
</CsScore>
</CsoundSynthesizer>
