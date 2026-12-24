<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-toot22-modern.csd: Toot 22: Two Ways to Read a Table
// Haddad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 8, -2, 8.03, 8.05, 8.07, 8.08, 8.10, 9.00, 9.02, 9.03)

instr 22
  istart:i = 0.9                                  // vib.start
  sus:i = istart + 0.9                            // vib.sus
  rel:i = 0.7                                     // vib.rel
  attack:i = 0.5
  iseed:i = p8                                    // iseed=emph.
  iamp:i = ampdb(p4)                              // p4=amp in db
  direct:k = p5                                   // p5=pitch
  meth:i = p6                                     // p6=method being used
  lforate:i = p7                                  // p7=lfo rate,random rate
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
  k1:k = oscili:k(k2, p9, 1)                      // p9=vib rate
  kamp:k = linseg:k(0, p3 * 0.1, iamp, p3 * 0.9, 0) // amp env.
  sig:a = oscili:a(kamp, cpspch(kpitch) + k1, 1)  // audio osc
  outs ((sig + attack) * k4) / 6183, ((sig + attack) * (1 - k4)) / 6183
endin
</CsInstruments>
<CsScore>
// METHOD 2- LFO INDEX OF TABLES
//ins start dur amp index method lfort. rndseed vib.rt. ibalance
i 22  0     3   77  0     2      5      0       0       1
i 22  2.4   2   73  3     2      3      .
i 22  3.9   3   77  2     2      10     .
i 22  6.4   2   69  0     2      7      .

e
</CsScore>
</CsoundSynthesizer>
