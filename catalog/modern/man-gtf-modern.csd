<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gtf-modern.csd: Gammatone Filter
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  cps:k init cpspch(p4)
  sig1:a = vco2(0.5, cps)              // sound

  freq1:k = linseg:k(p5, p3, p6)       // frequency filter 1
  freq2:k = expseg:k(p6, p3, p5)       // frequency filter 2
  decay:i = p7                         // keep it very small

  filter1:a = gtf(sig1, freq1, decay)  // SOUND - filter 1
  afilter2:a = gtf(sig1, freq2, decay) // SOUND - filter 2

  ref:a = oscili:a(0.25, 440)          // AMPLITUDE reference
  filter1 = balance(filter1, ref)      // compare filtered SOUND with reference
  afilter2 = balance(afilter2, ref)    // ; compare filtered SOUND with reference

  outs filter1 * 0.18, afilter2 * 0.18

endin
</CsInstruments>
<CsScore>
i 1 0 5 6.00 200 12000 0.1
i 1 5 5 6.00 200 12000 0.01

e
</CsScore>
</CsoundSynthesizer>
