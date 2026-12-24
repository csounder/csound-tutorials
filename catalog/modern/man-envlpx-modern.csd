<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-envlpx-modern.csd: An Envelope from a Table
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 129, -7, 0, 128, 1)

instr 1

  rise:i = 0.2
  dec:i = 0.5
  dur:i = p3 - dec

  ifn:i = 1
  atss:i = p5
  atdec:i = 0.01

  env:k = envlpx:k(0.6, rise, dur, dec, ifn, atss, atdec)
  cps:k = cpspch(p4)
  sig:a = vco2(env, cps)
  // apply envlpx to the filter cut-off frequency
  sig = moogvcf(sig, cps + (env * 8 * cps), 0.5)  // the higher the pitch, the higher the filter cut-off frequency
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// a linear rising envelope

i 1 0 2 7.00 .1
i 1 + 2 7.02 1
i 1 + 2 7.03 2
i 1 + 2 7.05 3
e
</CsScore>
</CsoundSynthesizer>
