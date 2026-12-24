<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-websynth7-modern.csd: Websynth 7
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
  k1:k = 0
  a5:a = a(0)
  a5 = 0
endin

instr 1
  a1:a = oscil:a(1.0, 1202.872447283007205, gsine)
  a2:a = oscil:a(1.0, 1143.00822414457798, gsquare)
  a3:a = oscil:a(1.0 * (1 + a2), 99.405863471329212, gsquare)
  a4:a = oscil:a(1.0, 1457.696915492415428, gsine)
  k1:k = oscil:k(1.0, 0.009067947392818, gsaw)
  k1 = 246.3645 + ((3062.5840 - 246.3645) * ((k1 + 1.) / 2.))
  a5:a = reson(a1 * a3 * a4, k1, k1 * 0.695172764733434, 1)
  a5 = balance(a5, a1 * a3 * a4)
  a5 = a5 * 0.2
  a5 = reson(a5, k1, k1 * 0.192145924177021, 1)
  a5 = balance(a5, a5)
  a5 = a5 * 0.2
  outall a5 * 26.6
endin
</CsInstruments>
<CsScore>
i 1 0 10.0000
</CsScore>
</CsoundSynthesizer>
