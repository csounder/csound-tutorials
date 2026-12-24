<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gausstrigman2-modern.csd: Clicks around a Beat, a Study
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  setksmps 1

  frq0:k = oscil:k(8, 0.25, 1)
  trig:k = metro(1)
  frq:k = samphold:k(frq0 + 8, trig)
  seed 20120125
  imp:a = gausstrig:a(0.5, frq, 0.5, 1)
  env:a = filter2:a(imp, 1, 1, 0.993, 0.993)
  noi:a = fractalnoise(0.2, 1.7)
  al:a = noi * env
  ar:a = delay(al, 0.02)
  outs al, ar

endin
</CsInstruments>
<CsScore>
i 1 0 16
e
</CsScore>
</CsoundSynthesizer>
