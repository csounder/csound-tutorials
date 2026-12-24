<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-websynth6-modern.csd: Websynth 6
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sine
Tab2@global:i = ftgen(2, 0, 8192, 10, 1, 0, .111, 0, .04, 0, .02, 0)  // triangle
Tab3@global:i = ftgen(3, 0, 8192, 10, 1, .5, .333, .25, .2, .166, .142, .125)  // saw
Tab4@global:i = ftgen(4, 0, 8192, 10, 1, 0, .333, 0, .2, 0, .142, 0, .111)  // square
Tab5@global:i = ftgen(5, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // pulse

gsine@global:i = 1
gtri@global:i = 2
gsaw@global:i = 3
gsquare@global:i = 4
gpulse@global:i = 5

instr 99
  a1:a = a(0)
  a2:a = a(0)
  a3:a = a(0)
  a4:a = a(0)
  a5:a = a(0)
endin

instr 1
  k1:k = randh:k(1.0, 0.65378450830467, 0.9351)
  k1 = 182.0299 + ((454.9648 - 182.0299) * ((k1 + 1.) / 2.))
  a1:a = oscil:a(1.0, k1, gsine)
  a2:a = oscil:a(1.0, 435.091878958046436, gsine)
  a3:a = oscil:a(1.0, 1234.921091175638139, gsine)
  a4:a = oscil:a(1.0, 8.949099418311381, gsine)
  a5:a = a4 * a1 * a2 * a3
  outall a5 * 0.916
endin
</CsInstruments>
<CsScore>
i 1 0 10.0000
</CsScore>
</CsoundSynthesizer>
