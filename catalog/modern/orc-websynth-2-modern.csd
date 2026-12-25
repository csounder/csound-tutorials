<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-websynth-2-modern.csd: Websynth 2
// Eric Lyon. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1, 0, .1111, 0, .04, 0, .0204)
Tab3@global:i = ftgen(3, 0, 8192, 10, 1, .5, .3333, .25, .2, .1667, .1429, .125)
Tab4@global:i = ftgen(4, 0, 8192, 10, 1, 0, .3333, 0, .2, 0, .1429, 0, .1111)
Tab5@global:i = ftgen(5, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1)

gsine@global:i = 1
gtri@global:i = 2
gsaw@global:i = 3
gsquare@global:i = 4
gpulse@global:i = 5

instr 99
  a1:a = a(0)
  a2:a = a(0)
  a3:a = a(0)
  k4:k = 0
  a5:a = a(0)
  a6:a = a(0)
  k7:k = 0
  k8:k = 0
  a4:a = a(0)
  a7:a = a(0)
  a8:a = a(0)
  a8 = 0
endin

instr 1
  k1:k = randh:k(1.0, 1.219999737013131, 0.5199)
  k1 = 238.8372 + ((667.1257 - 238.8372) * ((k1 + 1.) / 2.))
  k2:k = randh:k(1.0, 5.101369301276281, 0.2324)
  k2 = 85.2126 + ((519.2100 - 85.2126) * ((k2 + 1.) / 2.))
  k3:k = randh:k(1.0, 0.701085806824267, 0.5389)
  k3 = 127.8189 + ((778.8150 - 127.8189) * ((k3 + 1.) / 2.))
  k5:k = randh:k(1.0, 3.999281866522506, 0.6105)
  k5 = 176.5648 + ((916.6395 - 176.5648) * ((k5 + 1.) / 2.))
  k6:k = randh:k(1.0, 0.994582575745881, 0.3668)
  k6 = 264.8472 + ((1374.9592 - 264.8472) * ((k6 + 1.) / 2.))
  a1:a = oscil:a(1.0, k1, gtri)
  a2:a = oscil:a(1.0, k2, gsquare)
  a3:a = oscil:a(1.0, k3, gsquare)
  k4:k = oscil:k(1.0, 0.102826512358151, gsine)
  k4 = 414.5239 + ((1658.0955 - 414.5239) * ((k4 + 1.) / 2.))
  a5:a = oscil:a(1.0, k5, gsquare)
  a6:a = oscil:a(1.0, k6, gsquare)
  k7:k = oscil:k(1.0, 0.115445494144224, gsine)
  k7 = 284.6046 + ((1138.4185 - 284.6046) * ((k7 + 1.) / 2.))
  k8:k = oscil:k(1.0, 0.115445494144224, gsaw)
  k8 = 819.3613 + ((2461.4106 - 819.3613) * ((k8 + 1.) / 2.))
  a4:a = reson(a2 * a3, k4, k4 * 0.33615486510098, 1)
  del1:k = 1 / k4
  ddl1:a delayr 1.0000
  a4tp:a = deltapi(del1)
  a4 = a4 + (a4tp * 0.8)
  delayw a4
  a4 = balance(a4, a2 * a3)
  a4 = a4 * 0.2
  a7:a = reson(a5 * a6, k7, k7 * 0.289787898398936, 1)
  del2:k = 1 / k7
  ddl2:a delayr 1.0000
  a7tp:a = deltapi(del2)
  a7 = a7 + (a7tp * 0.8)
  delayw a7
  a7 = balance(a7, a5 * a6)
  a7 = a7 * 0.2
  a8:a = reson(a1 * a4 * a7, k8, k8 * 0.647668009158224, 1)
  a8 = balance(a8, a1 * a4 * a7)
  a8 = a8 * 0.2
  a8 = reson(a8, k8, k8 * 0.204903103969991, 1)
  a8 = balance(a8, a8)
  a8 = a8 * 0.2
  outall a8 * 27.5
endin
</CsInstruments>
<CsScore>
// score written for this library
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
