<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3008-modern.csd: Cascade of Harmonics
// Kim Cascone. From The Csound Book, CD-ROM chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Square@global:i = ftgen(20, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7)  // ALMOST SQUARE

grvbsig@global:a init 0                // to the reverb

instr 8                                // cascade of harmonics
  i1:i = p6                            // init values correspond to freq.
  i2:i = 2 * p6                        // offsets for oscillators based on original p6
  i3:i = 3 * p6
  i4:i = 4 * p6
  mpenv:a = linen:a(p5, 30, p3, 30)    // envelope
  a1:a = oscili:a(mpenv, p4, 20)
  a2:a = oscili:a(mpenv, p4 + i1, 20)  // nine oscillators with the same ampenv
  a3:a = oscili:a(mpenv, p4 + i2, 20)  // and waveform, but slightly different
  a4:a = oscili:a(mpenv, p4 + i3, 20)  // frequencies to create the beating effect
  a5:a = oscili:a(mpenv, p4 + i4, 20)
  a6:a = oscili:a(mpenv, p4 - i1, 20)  // p4 = freq of fundamental (HZ)
  a7:a = oscili:a(mpenv, p4 - i2, 20)  // p5 = amp
  a8:a = oscili:a(mpenv, p4 - i3, 20)  // p6 = initial offset of freq - .03 HZ
  a9:a = oscili:a(mpenv, p4 - i4, 20)
  snd:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9) / 9
  outch 1, a1 + a3 + a5 + a7 + a9, 2, a2 + a4 + a6 + a8
  grvbsig = grvbsig + (snd * 0.85)
endin

instr 99                               // global reverb
  a1:a = reverb2(grvbsig, p4, p5)
  outch 1, a1, 2, a1
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  freq  amp      offset
i 8    0     60   93    0.13733  0.03
//ins  strt  dur  time  hfdiff
i 99   0     64   6     .2
</CsScore>
</CsoundSynthesizer>
