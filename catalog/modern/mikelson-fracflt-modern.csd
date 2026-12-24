<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-fracflt-modern.csd: Speech through a Fractal Filter
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  dur:i = p3

  axn:a init 0
  xnm1:a init 0
  xnm2:a init 0
  ayn:a init 0
  ynm1:a init 0
  ynm2:a init 0

  kc1:k = linseg:k(0.2, dur * 0.5, 0.8, dur * 0.5, 0.1)
  kc2:k = linseg:k(3.5, dur * 0.2, 0.4, dur * 0.8, 3.1)

  x1n:a = diskin:a("hellorcb.aif", 1)

  x2n:a = x1n
  // axn       =         ax1n/32000
  axn = rand:a(1)

  // digital filter with arbitrarily complex function.
  ayn = kc1 * sin(axn * 2 + 3 * cos(kc2 * ynm2)) - 0.3 * xnm1 * ynm1 + 0.1 * ayn * xnm2 * sqrt(ayn * ayn + xnm1 * xnm1)

  xnm2 = xnm1
  xnm1 = axn
  ynm2 = ynm1
  ynm1 = ayn

  outs ayn * 0.83, ayn * 0.83

endin
</CsInstruments>
<CsScore>
//    Sta  Dur
i 1 0.0 2.0
</CsScore>
</CsoundSynthesizer>
