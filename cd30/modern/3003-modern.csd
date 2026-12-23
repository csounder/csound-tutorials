<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3003-modern.csd: Metal Birds in FM
// Kim Cascone. From The Csound Book, CD-ROM chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(11, 0, 2048, 10, 1)  // SINE
Reverse@global:i = ftgen(18, 0, 512, 5, 1, 512, 256)  // REVERSE ENVELOPE

grvbsig@global:a init 0                            // to the reverb

instr 5                                            // FM with a reverse envelope
  cps:k = p4
  car:k = p5
  mod:k = p6
  ndx:k = p8
  amp:k = p9
  rvb:k = p10
  afm:a = foscili(amp, cps, car, mod, ndx, 11)     // F11 = hires sine wave
  fm1:a = oscil:a(afm, 1 / p3, 18)
  fm2:a = fm1 * 400 / 6554                         // this increases the gain of the foscili OUTX400
  theta:i = (p7 - 0.5) * 1.5708                    // from -45 to 45 degrees
  rtl:k = sqrt(2) / 2 * (cos(theta) + sin(theta))  // constant power panning
  rtr:k = sqrt(2) / 2 * (cos(theta) - sin(theta))  // from c. roads, cm tutorial, p. 460
  al:a = fm2 * rtl
  ar:a = fm2 * rtr
  outch 1, al, 2, ar
  grvbsig = grvbsig + (fm2 * rvb)                  // send amount was .2
endin

instr 99                                           // global reverb
  a1:a = reverb2(grvbsig, p4, p5)
  outch 1, a1, 2, a1
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  freq  car   mod   pan  index  amp   rvb
i 5    0     0.8  4500  3.25  1.1   0    9.7    4     0.09
i 5    0.85  0.8  5040  2.3   2.25  1    8.3    4     0.09
i 5    1     1    6340  3.3   1.35  0    8.2    4     0.09
i 5    1.75  1    2600  3.6   1.26  1    3.2    3.5   0.09
i 5    2.25  1    2750  2.74  1.33  0    2.33   3.25  0.09
i 5    5     1    5000  4     2.23  1    7.5    3     0.5
i 5    6     1.5  6000  5.25  2.76  0    8.9    3     0.5
//ins  strt  dur   time  hfdiff
i 99   0     11.5  6     .2
</CsScore>
</CsoundSynthesizer>
