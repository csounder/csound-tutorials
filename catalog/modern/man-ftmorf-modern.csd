<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-ftmorf-modern.csd: Morph a Table
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8, -2, 3, 4, 5, 6, 7, 8, 9, 10)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)  // contents of f2 dont matter
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 0, 1)
Tab5@global:i = ftgen(5, 0, 1024, 10, 0, 0, 1)
Tab6@global:i = ftgen(6, 0, 1024, 10, 0, 0, 0, 1)
Tab7@global:i = ftgen(7, 0, 1024, 10, 0, 0, 0, 0, 1)
Tab8@global:i = ftgen(8, 0, 1024, 10, 0, 0, 0, 0, 0, 1)
Tab9@global:i = ftgen(9, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 1)
Tab10@global:i = ftgen(10, 0, 1024, 10, 1, 1, 1, 1, 1, 1, 1)

instr 1

  ndx:k = line:k(0, p3, 7)
  ftmorf ndx, 1, 2
  sig:a = oscili:a(0.8, 440, 2)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 15
e
</CsScore>
</CsoundSynthesizer>
