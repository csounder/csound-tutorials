<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-alpass-modern.csd: All-Pass
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

gmix@global:a init 0

instr 1

  cps:a = expon:a(p4, p3, p5)
  sig:a = vco(0.6, cps, 1)
  outs sig, sig

  gmix = gmix + sig

endin

instr 99

  rvt1:a = line:a(3.5 * 1.5, p3, 6)
  rvt2:a = line:a(3.5, p3, 4)
  lpt:i = 0.1
  left:a = alpass(gmix, rvt1, lpt)
  right:a = alpass(gmix, rvt2, lpt * 2)
  outs left, right

  gmix = 0  // clear mixer

endin
</CsInstruments>
<CsScore>
i 1 0 3 20 2000

i 99 0 8
e
</CsScore>
</CsoundSynthesizer>
