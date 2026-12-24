<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-looptseg-modern.csd: A Loop of Curves
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  freq:k = 1                                      // frequency of loop repetition
  trig:k init 0                                   // loop restart trigger (not used)
  phase:i = 0                                     // initial phase
  typ:k = line:k(6, p3, -6)                       // explore the useful range of curve types
  // loop of filter cutoff values (oct format)
  // value curve dur.
  cfoct:k = looptseg(freq, trig, phase, 13, typ, 1, 4, typ, 0, 11, typ, 1, 4)
  sig:a = vco2(0.2, cpsmidinn(48), 0)             // a sawtooth
  sig = moogladder(sig, cpsoct(cfoct), rnd(0.6))  // filter sawtooth
  outs sig * 7, sig * 7
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
