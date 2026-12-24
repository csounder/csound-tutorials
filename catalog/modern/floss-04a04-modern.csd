<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04a04-modern.csd: Pulse, Saw, Square and Triangle
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by Joachim Heintz

gImp@global:i = ftgen(1, 0, 4096, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
gSaw@global:i = ftgen(2, 0, 4096, 10, 1, 1 / 2, 1 / 3, 1 / 4, 1 / 5, 1 / 6, 1 / 7, 1 / 8, 1 / 9, 1 / 10)
gSqu@global:i = ftgen(3, 0, 4096, 10, 1, 0, 1 / 3, 0, 1 / 5, 0, 1 / 7, 0, 1 / 9, 0)
gTri@global:i = ftgen(4, 0, 4096, 10, 1, 0, -1 / 9, 0, 1 / 25, 0, -1 / 49, 0, 1 / 81, 0)

instr 1
  sig:a = poscil:a(0.2, 457, p4)
  outs sig * 4.2, sig * 4.2
endin
</CsInstruments>
<CsScore>
i 1 0  3 1
i 1 4  3 2
i 1 8  3 3
i 1 12 3 4
</CsScore>
</CsoundSynthesizer>
