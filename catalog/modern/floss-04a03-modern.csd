<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a03-modern.csd: Partials in a Table
// Joachim Heintz and Andrés Cabrera. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by AndrÃÂ©s Cabrera and Joachim Heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)
gHarm@global:i = ftgen(1, 0, 2^12, 10, 1, 1 / 2, 1 / 3, 1 / 4, 1 / 5, 1 / 6, 1 / 7, 1 / 8)
gNois@global:i = ftgen(2, 0, 2^12, 9, 100, 1, 0, 102, 1 / 2, 0, 110, 1 / 3, 0, 123, 1 / 4, 0, 126, 1 / 5, 0, 131, 1 / 6, 0, 139, 1 / 7, 0, 141, 1 / 8, 0)

instr 1
  BasFreq:i = cpspch(p4)
  TabFreq:i = p7  // base frequency of the table
  BasFreq = BasFreq / TabFreq
  BaseAmp:i = ampdb(p5)
  FtNum:i = p6
  Osc:a = poscil:a(BaseAmp, BasFreq, FtNum)
  Env:a = linen:a(Osc, p3 / 4, p3, p3 / 4)
  outs Env, Env
endin
</CsInstruments>
<CsScore>
//  pch amp table table base (Hz)
i 1 0   5   8.00  -10   1    1
i . 3   5   9.00  -14   .    .
i . 5   8   9.02  -12   .    .
i . 6   9   7.01  -12   .    .
i . 7   10  6.00  -10   .    .
s
i 1 0 5  8.00 -10 2 100
i . 3 5  9.00 -14 . .
i . 5 8  9.02 -12 . .
i . 6 9  7.01 -12 . .
i . 7 10 6.00 -10 . .
</CsScore>
</CsoundSynthesizer>
