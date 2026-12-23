<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-dodgefig327-modern.csd: Risset Bell
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 512, .00097)

// ;; bell instrument based on risset
// ;; figure 3.27 from dodge & jerse, p.94

instr 1

  ka1:k = p4
  ka2:k = p4 * 0.67
  ka3:k = p4
  ka4:k = p4 * 1.8
  ka5:k = p4 * 2.67
  ka6:k = p4 * 1.67
  ka7:k = p4 * 1.46
  ka8:k = p4 * 1.33
  ka9:k = p4 * 1.33
  a10:k = p4
  a11:k = p4 * 1.33

  kd1:k = p3
  kd2:k = p3 * 0.9
  kd3:k = p3 * 0.65
  kd4:k = p3 * 0.55
  kd5:k = p3 * 0.325
  kd6:k = p3 * 0.35
  kd7:k = p3 * 0.25
  kd8:k = p3 * 0.2
  kd9:k = p3 * 0.15
  d10:k = p3 * 0.1
  d11:k = p3 * 0.075

  kf1:k = p5 * 0.56
  kf2:k = p5 * 0.56 + 1
  kf3:k = p5 * 0.92
  kf4:k = p5 * 0.92 + 1.7
  kf5:k = p5 * 1.19
  kf6:k = p5 * 1.7
  kf7:k = p5 * 2
  kf8:k = p5 * 2.74
  kf9:k = p5 * 3
  f10:k = p5 * 3.76
  f11:k = p5 * 4.07

  amp1:k = oscil:k(ka1, 1 / kd1, 2)
  amp2:k = oscil:k(ka2, 1 / kd2, 2)
  amp3:k = oscil:k(ka3, 1 / kd3, 2)
  amp4:k = oscil:k(ka4, 1 / kd4, 2)
  amp5:k = oscil:k(ka5, 1 / kd5, 2)
  amp6:k = oscil:k(ka6, 1 / kd6, 2)
  amp7:k = oscil:k(ka7, 1 / kd7, 2)
  amp8:k = oscil:k(ka8, 1 / kd8, 2)
  amp9:k = oscil:k(ka9, 1 / kd9, 2)
  amp10:k = oscil:k(a10, 1 / d10, 2)
  amp11:k = oscil:k(a11, 1 / d11, 2)

  sig1:a = oscil:a(amp1, kf1, 1)
  sig2:a = oscil:a(amp2, kf2, 1)
  sig3:a = oscil:a(amp3, kf3, 1)
  sig4:a = oscil:a(amp4, kf4, 1)
  sig5:a = oscil:a(amp5, kf5, 1)
  sig6:a = oscil:a(amp6, kf6, 1)
  sig7:a = oscil:a(amp7, kf7, 1)
  sig8:a = oscil:a(amp8, kf8, 1)
  sig9:a = oscil:a(amp9, kf9, 1)
  sig10:a = oscil:a(amp10, f10, 1)
  sig11:a = oscil:a(amp11, f11, 1)

  dd1:a = sig1 + sig2 + sig3 + sig4 + sig5 + sig6
  dd2:a = sig7 + sig8 + sig9 + sig10 + sig11
  add:a = dd1 + dd2
  aout:a = add
  outall aout
endin
</CsInstruments>
<CsScore>
// SCORE FOR 3.27

// INST START LENGTH AMP  FREQ
//p1 p2 p3 p4   p5
i 1  0  20 .061 200

e
</CsScore>
</CsoundSynthesizer>
