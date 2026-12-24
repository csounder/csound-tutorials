<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-eddie-modern.csd: Fat Bass with a Falling Filter
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 2, 1, 1022, 0)

instr 6
  note:i = cpspch(p4)
  amp:k = linen:k(0.2, 0.1, p3, 0.1)
  a1:a = oscil:a(0.305, note - 0.5, 2)
  a2:a = oscil:a(0.305, note + 0.5, 2)
  a3:a = oscil:a(0.305, note / 2, 2)
  freq:k = line:k(4000, 4.1, 100)
  fil:a = butterlp((a1 + a2 + a3), freq)
  fil2:a = butterbp(fil, freq, 50)
  outall amp * (5 * fil2 + fil)
endin
</CsInstruments>
<CsScore>
i 6 0   4   7.00
i 6 0   4   6.00
i 6 4   4   7.00
i 6 4   4   6.00
i 6 3   1.5 7.08
i 6 3   1.5 8.00
i 6 3   1.5 8.03
i 6 4.5 1.5 7.10
i 6 4.5 1.5 8.02
i 6 4.5 1.5 8.05
i 6 6   2   8.00
i 6 6   3   8.04
i 6 6   3   8.07
</CsScore>
</CsoundSynthesizer>
