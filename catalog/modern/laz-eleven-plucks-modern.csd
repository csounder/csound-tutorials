<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-eleven-plucks-modern.csd: Eleven Plucks, Slower and Lower
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode LinVals(First:i, Last:i, NumSteps:i, ThisStep:i):i
  xout First - (First - Last) / NumSteps * ThisStep
endop

instr 1
  Cnt:i, iStart:i init 0
  until Cnt > 10 do
  Oct:i = LinVals(9, 8, 10, Cnt)
  schedule 2, iStart, 1.5, Oct
  Cnt += 1
  iStart += LinVals(1 / 4, 1, 10, Cnt + 0.5)
  od
endin

instr 2
  outall (mode(mpulse(1, p3), cpsoct(p4), random:i(50, 100)) * 0.5 * linseg:k(1, p3 - 0.05, 1, 0.05, 0)) * 3.4
endin
</CsInstruments>
<CsScore>
i 1 0 0
i 1 8 0
e 16
</CsScore>
</CsoundSynthesizer>
