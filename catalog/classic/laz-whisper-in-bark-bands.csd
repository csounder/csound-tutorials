<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-whisper-in-bark-bands.csd: A Whisper in 25 Bands
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gS_ats    =         "fox.ats"
giDur     ATSinfo   gS_ats, 7
giBark[]  fillarray 0, 100, 200, 300, 400, 510, 630, 770, 920, 1080, 1270, 1480, 1720, 2000, 2320, 2700, 3150, 3700, \
                      4400, 5300, 6400, 7700, 9500, 12000, 15500, 20000

          instr     noise_bands
p3        =         giDur
gktime    line      0, giDur, giDur
iBand     =         1
          until iBand > 25 do
iBw       =         giBark[iBand] - giBark[iBand-1]
iCfq      =         (giBark[iBand] + giBark[iBand-1]) / 2
          schedule  "noise_band", 0, giDur, iBand, iBw, iCfq
iBand     +=        1
          od
          endin

          instr     noise_band
kEnergy   ATSreadnz gktime, gS_ats, p4
aNoise    randi     sqrt(kEnergy), p5
          outall    (aNoise * poscil:a(1.5, p6))*.055
          endin
</CsInstruments>
<CsScore>
i "noise_bands" 0 1
i "noise_bands" 3 1
e 6
</CsScore>
</CsoundSynthesizer>
