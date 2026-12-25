<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-whisper-in-bark-bands-modern.csd: A Whisper in 25 Bands
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gS_ats@global:S = "fox.ats"
gDur@global:i = ATSinfo(gS_ats, 7)
giBark@global:i[] = fillarray:i(0, 100, 200, 300, 400, 510, 630, 770, 920, 1080, 1270, 1480, 1720, 2000, 2320, 2700, 3150, 3700, 4400, 5300, 6400, 7700, 9500, 12000, 15500, 20000)

instr noise_bands
  p3 = gDur
  gtime@global:k = line:k(0, gDur, gDur)
  Band:i = 1
  until Band > 25 do
  iBw:i = giBark[Band] - giBark[Band - 1]
  Cfq:i = (giBark[Band] + giBark[Band - 1]) / 2
  schedule "noise_band", 0, gDur, Band, iBw, Cfq
  Band += 1
  od
endin

instr noise_band
  Energy:k = ATSreadnz(gtime, gS_ats, p4)
  aNoise:a = randi:a(sqrt(Energy), p5)
  outall (aNoise * poscil:a(1.5, p6)) * 0.055
endin
</CsInstruments>
<CsScore>
i "noise_bands" 0 1
i "noise_bands" 3 1
e 6
</CsScore>
</CsoundSynthesizer>
