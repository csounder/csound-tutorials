<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-lpcfilter-modern.csd: Live Linear Prediction
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gifw@global:i = ftgen(0, 0, 1024, 20, 2, 1)

instr 1
  a1:a = diskin:a("fox.wav", 1, 0, 1)
  a2:a = diskin:a("beats.wav", 1, 0, 1)
  a3:a = lpcfilter(a2, a1, 1, 128, 1024, 64, gifw)
  a3 = dcblock2(a3)
  outall a3
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
