<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-deltapx-modern.csd: A Tap in High Quality
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  a1:a = phasor:a(300)
  a1 = a1 - 0.5
  a_:a delayr 1
  del:a = phasor:a(4)
  del = sin(2 * 3.14159265 * del) * 0.01 + 0.2
  deltapxw a1, del, 32
  del = phasor:a(2)
  del = sin(2 * 3.14159265 * del) * 0.01 + 0.2
  deltapxw a1, del, 32
  del = 0.3
  a2:a = deltapx(del, 32)
  a1 = 0
  delayw a1
  outs a2 * 0.7, a2 * 0.7
endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
