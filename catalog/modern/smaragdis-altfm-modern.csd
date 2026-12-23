<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-altfm-modern.csd: FM with Other Waveforms
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, -1, 512, 1, 512, -1)
Tab3@global:i = ftgen(3, 0, 1024, 20, 2)
Tab4@global:i = ftgen(4, 0, 1024, 8, 0, 256, 1, 512, -1, 256, 0)
Tab5@global:i = ftgen(5, 0, 1024, 8, 1, 512, -1, 512, 1)
Tab6@global:i = ftgen(6, 0, 1024, 7, 0, 256, 1, 256, 0, 256, -1, 256, 0)

instr 1
  k1:k = linseg:k(0, p3 * 0.8, 1, p3 * 0.2, 0)
  a1:a = oscili:a(p6, p5, p4)
  a2:a = oscili:a(0.916, p5 + (a1 * k1), p4)
  outall a2
endin
</CsInstruments>
<CsScore>
i 1 0 4 1 100 3000  // sine waves
i 1 + . 2 .   500  // triangle waves
i 1 + . 3 .   .  // hanning window??!
i 1 + . 4 .   .  // sineish spline
i 1 + . 5 .   .  // cosineish spline
i 1 + . 6 .   .  // segmented sine ( 4 parts)
e
i 1 0 3 1 100  // sine waves
i 1 + . 5 .  // cosineish spline
i 1 . . 1 200  // sine waves
i 1 . . 5 .  // cosineish spline
i 1 . . 1 300  // sine waves
i 1 . . 5 .  // cosineish spline
i 1 . . 1 500  // sine waves
i 1 . . 5 .  // cosineish spline
i 1 . . 1 800  // sine waves
i 1 . . 5 .  // cosineish spline
i 1 . . 1 1300  // sine waves
i 1 . . 5 .  // cosineish spline
i 1 . . 1 2100  // sine waves
i 1 . . 5 .  // cosineish spline
e
</CsScore>
</CsoundSynthesizer>
