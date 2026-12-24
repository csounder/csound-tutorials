<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-func-modern.csd: Sixteen Tables
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 8192, -1)
Tab4@global:i = ftgen(4, 0, 8192, 7, 0, 4096, 1, 0, -1, 4096, 0)
Tab5@global:i = ftgen(5, 0, 32, 10, 1)
Tab6@global:i = ftgen(6, 0, 64, 10, 1)
Tab7@global:i = ftgen(7, 0, 128, 10, 1)
Tab8@global:i = ftgen(8, 0, 256, 10, 1)
Tab9@global:i = ftgen(9, 0, 512, 10, 1)
Tab10@global:i = ftgen(10, 0, 1024, 10, 1)
Tab11@global:i = ftgen(11, 0, 2048, 10, 1)
Tab12@global:i = ftgen(12, 0, 4096, 10, 1)
Tab13@global:i = ftgen(13, 0, 8192, 10, 1)
Tab14@global:i = ftgen(14, 0, 16384, 10, 1)
Tab15@global:i = ftgen(15, 0, 32768, 10, 1)
Tab16@global:i = ftgen(16, 0, 65536, 10, 1)

instr 1
  funcs:a = oscili:a(0.854, 300, p4)
  outall funcs
endin
</CsInstruments>
<CsScore>
i 1 0 3 1
f 0 3.5
s
i 1 0 3 2
f 0 3.5
s
i 1 0 3 3
f 0 3.5
s
i 1 0 3 4
f 0 3.5
s
i 1 0 3 5
f 0 3.5
s
i 1 0 3 6
f 0 3.5
s
i 1 0 3 7
f 0 3.5
s
i 1 0 3 8
f 0 3.5
s
i 1 0 3 9
f 0 3.5
s
i 1 0 3 10
f 0 3.5
s
i 1 0 3 11
f 0 3.5
s
i 1 0 3 12
f 0 3.5
s
i 1 0 3 13
f 0 3.5
s
i 1 0 3 14
f 0 3.5
s
i 1 0 3 15
f 0 3.5
s
i 1 0 3 16
e
</CsScore>
</CsoundSynthesizer>
