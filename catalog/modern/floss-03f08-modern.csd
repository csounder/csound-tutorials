<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03f08-modern.csd: An Opcode That Calls Itself
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

opcode Recursion, a, iip
  // input: frequency, number of partials, first partial (default=1)
  freq:i, nparts:i, istart:i xin
  amp:i = 1 / nparts / istart                   // decreasing amplitudes for higher partials
  if istart < nparts then                       // if inparts have not yet reached
  call:a = Recursion(freq, nparts, istart + 1)  // call another instance of this UDO
  endif
  aout:a = oscils(amp, freq * istart, 0)        // execute this partial
  aout = aout + call                            // add the audio signals
  xout aout
endop

instr 1
  mix:a = Recursion(400, 8)                     // 8 partials with a base frequency of 400 Hz
  aout:a = linen:a(mix, 0.01, p3, 0.1)
  outs aout * 4.1, aout * 4.1
endin
</CsInstruments>
<CsScore>
i 1 0 1
</CsScore>
</CsoundSynthesizer>
