<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-websynth8-modern.csd: Websynth 8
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
  k3:k = 0
  a5:a = a(0)
  a6:a = a(0)
  k6:k = 0
  a8:a = a(0)
  a9:a = a(0)
  a4:a = a(0)
  a7:a = a(0)
endin

instr 1
  k1:k = randh:k(1.0, 0.440050051547587, 0.6162)
  k1 = 137.6793 + ((358.3679 - 137.6793) * ((k1 + 1.) / 2.))
  k2:k = randh:k(1.0, 0.863656175788492, 0.9897)
  k2 = 206.5190 + ((537.5518 - 206.5190) * ((k2 + 1.) / 2.))
  k4:k = randh:k(1.0, 8.712175804190338, 0.9043)
  k4 = 185.2895 + ((592.8486 - 185.2895) * ((k4 + 1.) / 2.))
  k5:k = randh:k(1.0, 1.392112800385803, 0.5196)
  k5 = 277.9342 + ((889.2729 - 277.9342) * ((k5 + 1.) / 2.))
  a1:a = oscil:a(1.0, 168.999688168987632, gsine)
  a2:a = oscil:a(1.0, k1, gsquare)
  a3:a = oscil:a(1.0, k2, gsquare)
  k3:k = oscil:k(1.0, 0.116983264992014, gsine)
  k3 = 924.9562 + ((3699.8247 - 924.9562) * ((k3 + 1.) / 2.))
  a5:a = oscil:a(1.0, k4, gsquare)
  a6:a = oscil:a(1.0, k5, gsquare)
  k6:k = oscil:k(1.0, 0.094141245232895, gsine)
  k6 = 511.1122 + ((2044.4486 - 511.1122) * ((k6 + 1.) / 2.))
  a8:a = oscil:a(1.0, 1.124467896018177, gsine)
  a4:a = reson(a2 * a3, k3, k3 * 0.07974980531726, 1)
  del1:k = 1 / k3
  ddl1:a delayr 1.0000
  a4tp:a = deltapi(del1)
  a4 = a4 + (a4tp * 0.8)
  delayw a4
  a4 = balance(a4, a2 * a3)
  a4 = a4 * 0.2
  a7:a = reson(a5 * a6, k6, k6 * 0.277547496953048, 1)
  del2:k = 1 / k6
  ddl2:a delayr 1.0000
  a7tp:a = deltapi(del2)
  a7 = a7 + (a7tp * 0.8)
  delayw a7
  a7 = balance(a7, a5 * a6)
  a7 = a7 * 0.2
  a9:a = a8 * (a1 + a4 + a7) * 0.2
  outall a9 * 2.56
endin
</CsInstruments>
<CsScore>
i 1 0 10.0000
</CsScore>
</CsoundSynthesizer>
