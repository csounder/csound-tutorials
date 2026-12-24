<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-ats-cross-modern.csd: Drums Filtered by a Fox
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1  // "beats.ats" and "fox.ats" are created by atsa

  time:k = line:k(0, p3, 4)
  time2:k = line:k(0, p3, 4)
  kline:k = expseg:k(0.001, 0.3, 1, p3 - 0.3, 1)
  line2:k = expseg:k(0.001, p3, 3)
  ATSbufread time2, 1, "fox.ats", 20
  aout:a = ATScross(time, 2, "beats.ats", 1, kline, 0.001 * (4 - line2), 180)
  outs (aout * 2) * 0.67, (aout * 2) * 0.67

endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
