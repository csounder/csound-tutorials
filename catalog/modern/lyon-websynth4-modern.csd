<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-websynth4-modern.csd: Websynth 4
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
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
  k4:k = 0
  k5:k = 0
  a6:a = a(0)
  a7:a = a(0)
  a7 = 0
endin

instr 1
  k1:k = randh:k(1.0, 0.270938829518855, 0.1214)
  k1 = 285.4828 + ((677.9081 - 285.4828) * ((k1 + 1.) / 2.))
  k2:k = randh:k(1.0, 1.70374568188563, 0.9253)
  k2 = 197.0774 + ((1268.8159 - 197.0774) * ((k2 + 1.) / 2.))
  k3:k = randh:k(1.0, 1.256591910962015, 0.3582)
  k3 = 295.6161 + ((1903.2239 - 295.6161) * ((k3 + 1.) / 2.))
  a1:a = oscil:a(1.0, k1, gsaw)
  a2:a = oscil:a(1.0, 745.308952964842319, gsquare)
  a3:a = oscil:a(1.0 * (1 + a2), 869.208797514438629, gsquare)
  a4:a = oscil:a(1.0, k2, gsquare)
  a5:a = oscil:a(1.0, k3, gsquare)
  k4:k = oscil:k(1.0, 0.093227945305407, gsine)
  k4 = 990.7587 + ((3963.0349 - 990.7587) * ((k4 + 1.) / 2.))
  k5:k = oscil:k(1.0, 0.093227945305407, gsaw)
  k5 = 780.9597 + ((1832.5344 - 780.9597) * ((k5 + 1.) / 2.))
  a6:a = reson(a4 * a5, k4, k4 * 0.282276563788764, 1)
  del1:k = 1 / k4
  ddl1:a delayr 1.0000
  a6tp:a = deltapi(del1)
  a6 = a6 + (a6tp * 0.8)
  delayw a6
  a6 = balance(a6, a4 * a5)
  a6 = a6 * 0.2
  a7:a = reson(a1 * a3 * a6, k5, k5 * 0.348104960843921, 1)
  a7 = balance(a7, a1 * a3 * a6)
  a7 = a7 * 0.2
  a7 = reson(a7, k5, k5 * 0.551398015674204, 1)
  a7 = balance(a7, a7)
  a7 = a7 * 0.2
  outall a7 * 27.5
endin
</CsInstruments>
<CsScore>
i 1 0 10.0000
</CsScore>
</CsoundSynthesizer>
