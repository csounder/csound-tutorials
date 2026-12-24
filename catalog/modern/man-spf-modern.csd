<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-spf-modern.csd: One Filter, Three Inputs
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// three different inputs
instr 1
  alp:a = diskin:a("fox.wav", 1, 0, 1) / 3
  ahp:a = rand:a(p4 / 3)
  abp:a = vco2(p4, 100)
  af:a = expon:a(100, p3, 10000)
  a3:a = spf(alp, ahp, abp, af, 0.707)
  outall a3
  a1:a = a(0)
endin

// band-reject
instr 2
  a0:a init 0
  noi:a = rand:a(p4)
  af:a = expon:a(100, p3, 10000)
  as:a = spf(noi, noi, a0, af, 0.3)
  outall as
endin

// self-oscillation
instr 3
  a0:a init 0
  noi:a = rand:a(p4)
  af:a = expon:a(100, p3, 10000)
  as:a = spf(noi, a0, a0, af, 0)
  outall as
endin
</CsInstruments>
<CsScore>
i 1 0  10 0.2
i 2 10 10 0.5
i 3 20 10 0.004
</CsScore>
</CsoundSynthesizer>
