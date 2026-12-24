<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-zfilter2-modern.csd: A Filter with Poles You Can Push
// Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// By Stefano Cucchi 2020

instr 1

  damp:k = linseg:k(p5, p3, p6)
  freq:k = linseg:k(p7, p3, p8)
  cps:k init cpspch(p4)
  sig1:a = vco2(0.2, cps)
  saw:a = zfilter2(sig1, damp, freq, 2, 2, 0.81, 0.713, 0.0001, 0.99)

  compare:a = oscil:a(0.2, 440)  // signal comparator for volume
  saw = balance(saw, compare)    // adjust the volume. Volume can have big variation due to filter.
  outs saw, saw

endin
</CsInstruments>
<CsScore>
i 1 0 5 6.00 0.6 0.99 0.006 0.006  // varying ringing time (from 0.6 to 0.99)
i 1 6 5 6.00 0.3 0.3  0.01  -0.8  // varying frequency warp factor (from 0.01 to -0.8)
e
</CsScore>
</CsoundSynthesizer>
