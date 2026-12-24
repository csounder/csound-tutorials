<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-wave-interpolate-modern.csd: From One Wave to Another
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gPoint@global:i = 0
gTriWave@global:i = ftgen(0, 0, 8192, 7, 1, gPoint, -1, (8192 - gPoint), 1)

instr 1
  Ampl:i = ampdbfs(p4)
  Freq:i = p5
  aOut:a = poscil:a(Ampl, Freq, gTriWave)
  outs aOut, aOut
endin

instr 2
  Point:i = 4000
  TriWave:i = ftgen(0, 0, 8192, 7, 1, Point, -1, (8192 - Point), 1)
  tableicopy gTriWave, TriWave
endin
</CsInstruments>
<CsScore>
i 1 0 4 -1 300
i 2 2 0
</CsScore>
</CsoundSynthesizer>
