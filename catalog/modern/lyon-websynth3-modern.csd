<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-websynth3-modern.csd: Websynth 3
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
  k3:k = 0
  k4:k = 0
  a5:a = a(0)
  a6:a = a(0)
  a6 = 0
endin

instr 1
  k1:k = randh:k(1.0, 4.882486648391932, 0.7611)
  k1 = 105.0900 + ((255.8213 - 105.0900) * ((k1 + 1.) / 2.))
  k2:k = randh:k(1.0, 0.575497001875192, 0.6937)
  k2 = 157.6349 + ((383.7320 - 157.6349) * ((k2 + 1.) / 2.))
  a1:a = oscil:a(1.0, 1160.718763987533748, gsine)
  a2:a = oscil:a(1.0, 371.561204455792904, gsine)
  a3:a = oscil:a(1.0, k1, gsquare)
  a4:a = oscil:a(1.0, k2, gsquare)
  k3:k = oscil:k(1.0, 0.18647950200364, gsine)
  k3 = 545.0200 + ((2180.0798 - 545.0200) * ((k3 + 1.) / 2.))
  k4:k = oscil:k(1.0, 0.18647950200364, gsaw)
  k4 = 831.5264 + ((3636.5957 - 831.5264) * ((k4 + 1.) / 2.))
  a5:a = reson(a3 * a4, k3, k3 * 0.264730446762405, 1)
  del1:k = 1 / k3
  ddl1:a delayr 1.0000
  a5tp:a = deltapi(del1)
  a5 = a5 + (a5tp * 0.8)
  delayw a5
  a5 = balance(a5, a3 * a4)
  a5 = a5 * 0.2
  a6:a = reson(a1 * a2 * a5, k4, k4 * 0.47720440030098, 1)
  a6 = balance(a6, a1 * a2 * a5)
  a6 = a6 * 0.2
  a6 = reson(a6, k4, k4 * 0.513217041920871, 1)
  a6 = balance(a6, a6)
  a6 = a6 * 0.2
  outall a6 * 27.5
endin
</CsInstruments>
<CsScore>
i 1 0 10.0000
</CsScore>
</CsoundSynthesizer>
