<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-butter-modern.csd: Six Butterworth Filters
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, -7, 0, 125, 3000, 125, 0, 125, 5000, 125, 200, 125, 7000, 399, 0)

instr 1
  freq:k = linseg:k(0, p3 / 2, 5000, p3 / 2, 0)
  nois:a = rand:a(0.305)
  fil:a = butterlp(nois, freq)
  outall fil
endin

instr 2
  freq:k = linseg:k(0, p3 / 2, 10000, p3 / 2, 0)
  nois:a = rand:a(0.305)
  fil:a = butterhp(nois, freq)
  outall fil
endin

instr 3
  freq:k = oscil:k(1, 1 / p3, 1)
  band:k = 100
  nois:a = rand:a(0.305)
  fil:a = butterbp(nois, freq, band)
  outall 10 * fil
endin

instr 4
  freq:k = 5000
  band:k = linseg:k(0, p3 / 2, sr / 2, p3 / 2, 0)
  nois:a = rand:a(0.305)
  fil:a = butterbr(nois, freq, band)
  outall fil
endin

instr 5
  freq:k = oscil:k(1, 1 / p3, 1)
  nois:a = rand:a(0.305)
  fil:a = butterlp(nois, freq)
  fil2:a = butterbp(fil, freq, 50)
  outall (10 * fil2 + fil)
endin
</CsInstruments>
<CsScore>
i 1 0 4
s
i 2 1 4
s
i 3 1 4
s
i 4 1 4
s
i 5 1 4
e
</CsScore>
</CsoundSynthesizer>
