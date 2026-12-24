<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vactrol-modern.csd: Vactrol
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  a1:a = lfo:a(0.3, 1, 4)
  a2:a = vactrol(a1)
  a3:a = oscili:a(2, 440)
  outs a1 * a3, a2 * a3
endin
</CsInstruments>
<CsScore>
i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
