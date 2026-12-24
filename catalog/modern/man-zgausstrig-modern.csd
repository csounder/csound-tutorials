<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-zgausstrig-modern.csd: Clicks around a Beat
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  dev:k = line:k(0, p3, 0.9)
  seed 20120125
  imp:a = gausstrig:a(0.5, 10, dev)
  env:a = filter2:a(imp, 1, 1, 0.993, 0.993)
  noi:a = fractalnoise(0.2, 1.7)
  al:a = noi * env
  ar:a = delay(al, 0.02)
  outs al, ar

endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
