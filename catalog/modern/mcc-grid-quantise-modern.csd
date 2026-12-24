<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-grid-quantise-modern.csd: Quantise to a Grid
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Quantise(Val:k, QVal:k, QOffset:k):k
  if QVal != 0 then
  Val = (round((Val - QOffset) / QVal) * QVal) + QOffset
  endif
  xout Val
endop

instr 1
  InVal:k = line:k(8, p3, 10)                // a function 0 to 1 across the duration of the note
  QVal:k = p4                                // quantise value
  QOffset:k = p5                             // quantise offset
  OutVal:k = Quantise(InVal, QVal, QOffset)  // apply UDO
  Sig:a = poscil:a(0.1 * 0dbfs, cpsoct(OutVal))
  outs Sig * 8.5, Sig * 8.5
endin
</CsInstruments>
<CsScore>
// p4 = quantise value (grid pitch)
// p5 = quantise offset
//          p4     p5
i 1 0  10 0.083333 0
i 1 12 10 0.25     0
e
</CsScore>
</CsoundSynthesizer>
