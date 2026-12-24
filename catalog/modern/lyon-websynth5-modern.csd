<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-websynth5-modern.csd: Websynth 5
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
  a6:a = a(0)
  a7:a = a(0)
endin

instr 1
  k1:k = randh:k(1.0, 0.776266812952235, 0.9458)
  k1 = 183.2048 + ((518.9897 - 183.2048) * ((k1 + 1.) / 2.))
  a1:a = oscil:a(1.0, k1, gtri)
  a2:a = oscil:a(1.0, 280.254603698849678, gsquare)
  a3:a = oscil:a(1.*(1 + a2), 938.620902188122272, gsquare)
  a4:a = oscil:a(1.0, 280.254603698849678, gsquare)
  a5:a = oscil:a(1.0 * (1 + a4), 938.620902188122272, gsquare)
  a6:a = oscil:a(1.0, 15.149003965221345, gsine)
  a7:a = a6 * (a1 + a3 + a5) * 0.2
  outall a7 * 0.916
endin
</CsInstruments>
<CsScore>
i 1 0 10.0000
</CsScore>
</CsoundSynthesizer>
