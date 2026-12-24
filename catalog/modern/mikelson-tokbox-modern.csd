<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-tokbox-modern.csd: Talk Box
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 64, 1, 0, -1, 960, -1)
Tab10@global:i = ftgen(10, 0, 1024, -7, 722, 256, 722, 256, 266, 256, 266, 256, 722)
Tab11@global:i = ftgen(11, 0, 1024, -7, 1216, 256, 1216, 256, 1292, 256, 1292, 256, 1216)
Tab12@global:i = ftgen(12, 0, 1024, -7, 2433, 256, 2433, 256, 2281, 256, 2281, 256, 2433)
Tab13@global:i = ftgen(13, 0, 1024, -7, 3193, 256, 3193, 256, 3421, 256, 3421, 256, 3193)

instr 1

  fqc:i = cpspch(p5)
  itab:i = p6

  ampenv:k = linseg:k(0, 0.02, p4, p3 - 0.04, p4, 0.02, 0)
  sweep:k = linseg:k(0.5, 1, 6, 0.5, 0.5, 0.2, 0.4)

  form1:k = oscil:k(1, sweep, 10)
  form2:k = oscil:k(1, sweep, 11)
  form3:k = oscil:k(1, sweep, 12)
  form4:k = oscil:k(1, sweep, 13)

  sig:a = oscil:a(ampenv, fqc, itab)

  res1:a = reson(sig, form1, 100)
  res2:a = reson(sig, form2, 150)
  res3:a = reson(sig, form3, 300)
  res4:a = reson(sig, form4, 500)

  resbal1:a = balance(res1, sig)
  resbal2:a = balance(res2, sig)
  resbal3:a = balance(res3, sig)
  resbal4:a = balance(res4, sig)

  outall resbal1 * 25.4 + resbal2 * 22.5 + resbal3 * 9.2 + resbal4 * 7.9

endin
</CsInstruments>
<CsScore>
// FORMANTS
// AHH/OOOH

i 1 0 2 .00305 8.00 2
i 1 0 2 .00305 8.05 2
i 1 0 2 .00305 9.00 2

i 1 2 2 .00305 7.00 2
i 1 2 2 .00305 7.05 2
i 1 2 2 .00305 8.00 2
</CsScore>
</CsoundSynthesizer>
