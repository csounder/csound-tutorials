<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-freeverb-modern.csd: Freeverb
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  a1:a = vco2(0.75, 440, 10)
  frq:k = port(100, 0.008, 20000)
  a1 = butterlp(a1, frq)
  a2:a = linseg:a(0, 0.003, 1, 0.01, 0.7, 0.005, 0, 1, 0)
  a1 = a1 * a2
  denorm a1
  aL:a, aR:a freeverb a1, a1, 0.9, 0.35, sr, 0
  outs a1 + aL, a1 + aR
endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
