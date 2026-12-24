<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-repluck-voice-modern.csd: A Voice in a Plucked String
// Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// By Stefano Cucchi 2020

instr 1

  plk:i = p4
  amp:k = p5
  cps:i = p6

  refll:k = randomi:k(0.52, 0.99, 0.61)
  pickl:k = randomi:k(0.1, 0.9, 13)

  reflr:k = p7
  pickr:k = p8

  in1:a = diskin:a("fox.wav", 1, 0)

  sigl:a = repluck(plk, amp, cps, pickl, refll, in1)
  sigl = dcblock2(sigl)

  sigr:a = repluck(plk, amp, cps, pickr, reflr, in1)
  sigr = dcblock2(sigr)

  declick:k = linseg:k(0, 0.05, 1, p3 - 0.1, 1, 0.05, 0)

  outch 1, sigl * declick
  outch 2, sigr * declick
endin
</CsInstruments>
<CsScore>
i 1 0  4  0.11 0.5 69     0.9 0.11
i 1 3  4  0.11 0.5 12     0.9 0.11
i 1 6  4  0.41 0.5 1      0.2 0.11
i 1 9  4  0.11 0.5 300    0.9 0.99
i 1 12 4  0.11 0.5 182    0.9 0.99
i 1 15 15 0.99 0.5 12.039 0.9 0.11

e
</CsScore>
</CsoundSynthesizer>
