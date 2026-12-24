<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-reverbsc-modern.csd: Reverbsc in Mid and Side
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  a1:a = vco2(0.85, 440, 10)
  frq:k = port(100, 0.004, 20000)
  a1 = butterlp(a1, frq)
  a2:a = linseg:a(0, 0.003, 1, 0.01, 0.7, 0.005, 0, 1, 0)
  a1 = a1 * a2
  a2 = a1 * p5
  a1 = a1 * p4
  denorm a1, a2
  aL:a, aR:a reverbsc a1, a2, 0.85, 12000, sr, 0.5, 1
  outs (a1 + aL) * 0.84, (a2 + aR) * 0.84

endin
</CsInstruments>
<CsScore>
i 1 0 1 0.71  0.71
i 1 1 1 0     1
i 1 2 1 -0.71 0.71
i 1 3 1 1     0
i 1 4 4 0.71  0.71
e
</CsScore>
</CsoundSynthesizer>
