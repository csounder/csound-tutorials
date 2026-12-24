<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-finaltoot25a-modern.csd: Piece for Four Toots
// Haddad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 8, -2, 8.03, 8.05, 8.07, 8.08, 8.10, 9.00, 9.02, 9.03)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1, 1, .25, .3, .125, 1)  // SAW

instr 22
  rvbgain:i = p11
  istart:i = 0.9                // vib.start
  sus:i = istart + 0.9          // vib.sus
  rel:i = 0.7                   // vib.rel
  attack:i = 0.5
  iseed:i = p8                  // iseed=emph.
  iamp:i = ampdb(p4)            // p4=amp in db
  direct:k = p5                 // p5=pitch
  meth:i = p6                   // p6=method being used
  lforate:i = p7                // p7=LFO rate,random rate
  itab:i = 2
  tablesize:i = 8
  ibalance:i = p10

  if (ibalance == 1) kgoto lefttoright
  if (ibalance == 0) kgoto righttoleft
  if (ibalance == 0.5) kgoto center

lefttoright:
  k4:k = linseg:k(ibalance, p3 * 0.333, 0, p3 * 0.333, 1, p3 * 0.333, 0.5)
  kgoto contin
righttoleft:
  k4 = linseg:k(ibalance, p3 * 0.333, 1, p3 * 0.333, 0, p3 * 0.333, 0.5)
  kgoto contin
center:
  k4 = linseg:k(ibalance, p3 * 0.333, 0, p3 * 0.333, 1, p3 * 0.333, 0.5)
  kgoto contin

contin:
  index:k = phasor:k(lforate)
  kpitch:k = table:k(index * tablesize, itab)

  k2:k = linseg:k(0, istart, sus, rel, p4)
  k1:k = oscili:k(k2, p9, 1)    // p9=vib rate
  kamp:k = linseg:k(0, p3 * 0.1, iamp, p3 * 0.9, 0) // amp env.
  sig:a = oscili:a(kamp, cpspch(kpitch) + k1, 1) // audio osc
  outs ((sig + attack) * k4) / 32768, ((sig + attack) * (1 - k4)) / 32768
  grvbsig@global:a = (sig + attack) * rvbgain
endin

instr 20
  rvbgain:i = p10
  func:i = p8                   // p8=waveform
  ibalance:i = p9               // panning= 1=left .5=mid 0=right
  amp:i = ampdb(p4)             // p4=amp in db
  note:i = cpspch(p5)           // p5=freq.
  iscale:i = amp * 0.345
  if (ibalance == 1) kgoto lefttoright
  if (ibalance == 0) kgoto righttoleft
  if (ibalance == 0.5) kgoto center

lefttoright:
  k4:k = linseg:k(ibalance, p3 * 0.333, 0, p3 * 0.333, 1, p3 * 0.333, 0.5)
  kgoto contin
righttoleft:
  k4 = linseg:k(ibalance, p3 * 0.333, 1, p3 * 0.333, 0, p3 * 0.333, 0.5)
  kgoto contin
center:
  k4 = linseg:k(ibalance, p3 * 0.333, 0, p3 * 0.333, 1, p3 * 0.333, 0.5)
  kgoto contin

contin:
  k1:k = linen:k(iscale, p6, p3, p7) // p6=attack time
  a3:a = oscili:a(k1, note * 0.996, func) // p7=release time
  a2:a = oscili:a(k1, note * 1.004, func)
  a1:a = oscili:a(k1, note, func)
  a1 = a1 + a2 + a3
  outs (a1 * k4) / 32768, (a1 * (1 - k4)) / 32768
  grvbsig = a1 * rvbgain
endin

instr 21
  rvbgain:i = p10
  ibalance:i = p9
  func:i = p8                   // p8=wavetable
  parm1:i = 0.7                 // pluck streched
  amp:i = ampdb(p4)             // p4=amp in db
  note:i = cpspch(p5)
  attack:i = p6                 // p5=freq.
  iscale:i = amp * 0.333        // scale amp at init.
  istart:i = attack * 0.333     // vib. start
  sus:i = istart * 0.555        // vib.sus
  rel:i = 0.07
  if (ibalance == 1) kgoto lefttoright
  if (ibalance == 0) kgoto righttoleft
  if (ibalance == 0.5) kgoto center

lefttoright:
  k4:k = linseg:k(ibalance, p3 * 0.333, 0, p3 * 0.333, 1, p3 * 0.333, 0.5)
  kgoto contin
righttoleft:
  k4 = linseg:k(ibalance, p3 * 0.333, 1, p3 * 0.333, 0, p3 * 0.333, 0.5)
  kgoto contin
center:
  k4 = linseg:k(ibalance, p3 * 0.333, 0, p3 * 0.333, 1, p3 * 0.333, 0.5)
  kgoto contin
contin:                         // vib.rel
  sig1:a = pluck(ampdb(p4), p5, p5, 0, 2, 1)
  k3:k = linseg:k(0, istart, sus, rel, p4) // p6=attack for note
  k2:k = oscil:k(k3, p7, func)  // p7=vib rate
  k1:k = linen:k(iscale, p6, p3, p9)
  a2:a = oscili:a(k1, note * 1.004 + k2, func)
  a1:a = oscili:a(k1, note + k2, func)
  a1 = a1 + a2
  outs ((a1 + (sig1 * 0.5)) * k4) / 32768, ((a1 + (sig1 * 0.5)) * (1 - k4)) / 32768
  grvbsig = (a1 + (sig1 * 0.5)) * rvbgain
endin

instr 23
  rvbgain:i = p13
  amp:i = ampdb(p4)             // p4=amp in db
  note:i = cpspch(p5)           // p5=freq.
  note2:i = cpspch(p9)          // pend rel. note
  func:i = p10                  // p10=wavetable
  ifunc2:i = p11                // p11=crossfade table
  fad:i = p3 - (p12 * p3)       // p12=fade time
  fad2:i = p3 - fad
  attack:i = p6
  rel:i = p7
  iscale:i = amp * 0.333        // scales amp at init.
  ibalance:i = p8               // p8=panning 0=right.5=cen.1=left
  if (ibalance == 1) kgoto lefttoright
  if (ibalance == 0) kgoto righttoleft
  if (ibalance == 0.5) kgoto center

lefttoright:
  k4:k = linseg:k(ibalance, p3 * 0.333, 0, p3 * 0.333, 1, p3 * 0.333, 0.5)
  kgoto contin
righttoleft:
  k4 = linseg:k(ibalance, p3 * 0.333, 1, p3 * 0.333, 0, p3 * 0.333, 0.5)
  kgoto contin
center:
  k4 = linseg:k(ibalance, p3 * 0.333, 0, p3 * 0.333, 1, p3 * 0.333, 0.5)
  kgoto contin
contin:
  k2:k = linen:k(iscale, p6, p3, p7)
  k1:k = line:k(p5, p3, p9)
  a2:a = oscili:a(k2, note + k1, ifunc2)
  a1:a = oscili:a(k2, note + k1, func)
  fade:k = linseg:k(1, fad, 0, fad2, 1)
  func1:a = fade * a1
  afunc2:a = (1 - fade) * a2
  outs ((func1 + afunc2) * k4) / 32768, ((func1 + afunc2) * (1 - k4)) / 32768
  grvbsig = (func1 + afunc2) * rvbgain
endin

instr 77
  grvbsig init 0
  dur:i = p3
  rvbtime:i = p4
  sig:a = reverb(grvbsig, rvbtime)
  outs sig / 32768, sig / 32768
endin
</CsInstruments>
<CsScore>
f 4 1 1024 10 1 0 1 0 0 1 0 1  // SQUARE
//ins strt dur  rvbtime
i 77  0    18.3 1.4
t 0 67 5 99 7 60
// METHOD 2- LFO INDEX OF TABLES
//ins start dur amp index method lfort. rndseed vib.rt. ibalance rvbgain
i 22  0     3   77  0     2      5      0       0       1        .2
i 22  2.4   2   73  3     2      3      .       .
i 22  3.9   3   77  2     2      10     .       .
i 22  6.4   2   69  0     2      7      .       .
i 22  11    2   77  2     2      8      0       .

//ins start dur amp freq. atck rel. func balance rvbgain
i 20  1.5   2   65  8.03  .5   .7   4    1       .2
i 20  3.9   2   76  7.10  .2   .5   3    0       .
i 20  5.4   2   77  7.10  .5   .2   1    .5      .
i 20  6.3   3   79  8.03  .3   .5   3    1       .
i 20  7     3   75  8.04  .2   .4   1    0       .
i 20  8.5   2   78  8.05  .3   .3   4    .5      .
i 20  10    3   76  7.11  .2   .4   3    .5      .
i 20  11    2   79  8.00  .2   .7   4    1       .

// ins  start  dur  amp  freq.  atck.  vib rt.  func  bal.       rvbtime
i 21 2.75 3 77 7.05 .3 7  3 1  .2
i 21 4.5  2 80 7.07 .2 7  1 0  .
i 21 5.8  3 75 7.09 .4 6  4 .5 .
i 21 6    3 77 7.11 .3 8  1 1  .
i 21 8    3 77 7.10 .4 9  4 0  .
i 21 9.5  2 78 8.03 .5 8  3 .5 .
i 21 11   2 79 8.00 .2 .7 4 1  .

// ins  start  dur  amp  freq.  atck.  rel.  bal.  inote2  ifunc  ifunc2  xfade x     rvbtime
i 23 3    2 77 9.00 .3 .7 1  8.11 1 4 .3 .2
i 23 6.4  2 79 8.04 .3 .5 .5 8.10 4 3 .7 .
i 23 8.3  3 80 8.00 .4 .2 1  8.04 1 4 .7 .
i 23 11   2 77 8.00 .4 .6 .5 9.00 4 3 .7 .
i 23 12.9 4 79 7.00 .3 .8 1  7.01 3 4 .9 .

e
</CsScore>
</CsoundSynthesizer>
