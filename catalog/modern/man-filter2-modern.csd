<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-filter2-modern.csd: Any Filter from Its Numbers
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                   // 2 saw waves of which one is slightly detuned

  ib1:i = p5
  vol:i = p6                              // volume to compensate
  cps:k init cpspch(p4)
  sig1:a = vco2(0.05, cps)                // saw 1
  saw1:a = filter2:a(sig1, 1, 1, 1, ib1)  // filter 1
  sig2:a = vco2(0.05, cps + 1)            // saw 2
  saw2:a = filter2:a(sig2, 1, 1, 1, ib1)  // filter 2
  aout:a = (saw1 + saw2) * vol            // mix
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 4 6.00 -.001 5  // different filter values
i 1 + 4 6.00 -.6   2  // and different volumes
i 1 + 4 6.00 -.95  .3  // to compensate
e
</CsScore>
</CsoundSynthesizer>
