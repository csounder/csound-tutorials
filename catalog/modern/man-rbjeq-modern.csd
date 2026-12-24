<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-rbjeq-modern.csd: Equalizer after Robert Bristow-Johnson
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  imode:i = p4
  a1:a = vco2(0.3, 155.6)         // sawtooth wave
  fco:k = expon:k(8000, p3, 200)  // filter frequency
  sig:a = rbjeq(a1, fco, 1, fco * 0.005, 1, imode)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0  5 0  // lowpass
i 1 6  5 2  // highpass
i 1 12 5 4  // bandpass
i 1 18 5 8  // equalizer

e
</CsScore>
</CsoundSynthesizer>
