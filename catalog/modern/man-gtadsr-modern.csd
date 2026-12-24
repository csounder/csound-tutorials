<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gtadsr-modern.csd: An Envelope with a Gate
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  gamp@global:k = p4
  gkfr@global:k = p5
  ggate@global:k = 1
  gatt@global:k = p6
  gdec@global:k = p7
  gsus@global:k = p8
  grel@global:k = p9
endin

instr 2
  a1:a = oscili:a(gamp, gkfr)
  a2:a = gtadsr:a(a1, gatt, gdec, gsus, grel, ggate)
  outall a2 * 0.85
  ggate = 0
endin
</CsInstruments>
<CsScore>
i 1 0   1 1 440 0.1  0.1 0.5 0.1
i 1 1.2 1 1 660 0.01 0.1 0.2 0.3
i 1 2.5 1 1 550 0.01 0.1 0.7 1
i 2 0   5
</CsScore>
</CsoundSynthesizer>
