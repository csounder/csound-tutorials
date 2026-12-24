<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-nervous-birthday-modern.csd: Nervous Happy Birthday
// Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)
Tab2@global:i = ftgen(2, 0, 64, -2, 7, 7.00, 7.00, 7.02, 7.00, 7.05, 7.04, 7.00, 7.00, 7.02, 7.00, 7.07, 7.05)
Tab3@global:i = ftgen(3, 0, 64, -2, 7, 7.00, 8.00, 8.00, 7.09, 7.05, 7.02, 7.00, 8.00, 8.00, 7.09, 7.05, 7.02)
Tab4@global:i = ftgen(4, 0, 64, -2, 7, 7.10, 7.10, 7.09, 7.05, 7.07, 7.05, 7.10, 7.10, 7.09, 7.05, 7.07, 7.05)

instr 1

  // max - min - jump
  gcount@global:i = cntCreate(p4, p5, p6)
  readcount:k = cntRead(gcount)
  valcycles:k = cntCycles(gcount)
endin

instr 10
  TrigFreq:k = randomi:k(0.57, 12, p4)
  ktrigger:k = metro(TrigFreq)
  dur:i = 0.65
  function:i = p5
  schedkwhen ktrigger, 0, 20, 20, 0, dur, function
endin

instr 20
  pchndx:i = count_i(gcount)
  pch:i = table:i(pchndx, p4)
  env:a = expseg:a(1, p3, 0.001)
  sig:a = oscil:a(0.2 * env, cpspch(pch), 1)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1  0  10 12 0 1  // play every note
i 1  5  5  12 0 2  // one note YES and one note NO - JUMP = 2
i 1  10 5  12 7 1  // every note from position 7 to 12
i 1  15 10 12 0 1  // play every note
i 10 0  20 24 2
i 10 12 12 21 3
i 10 13 20 11 4
e
</CsScore>
</CsoundSynthesizer>
