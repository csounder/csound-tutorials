<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-spiro-modern.csd: Spirograph
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// instrument section

instr 3                                                  // hypocycloid or spirograph curve
  // this set of parametric equations defines the path traced
  // by a point on a circle of radius b rotating inside a
  // circle of radius a.

  // kphi          init      0

  ifqc:i = cpspch(p5)                                    // root frequency
  ia:i = p6                                              // radius a
  ib:i = p7                                              // radius b

  // amp envelope
  ampenv:k = linseg:k(0, 0.1, p4, p3 - 0.2, p4, 0.1, 0)  // amp envelope
  ptchenv:k = linseg:k(0.1, 0.2 * p3, 1, 0.8 * p3, 1)    // pitch envelope
  vibenv:k = linseg:k(0, 0.3 * p3, 0, 0.2 * p3, 1, 0.5 * p3, 1) // vibrato envelope
  kvibr:k = oscil:k(20, 8, 1)                            // vibrato
  kfqc:k = ifqc * ptchenv + kvibr * vibenv               // frequency

  // x equation
  cos1:a = oscil:a(ia - ib, kfqc, 1, 0.25)
  cos2:a = oscil:a(ib, (ia - ib) / ib * kfqc, 1, 0.25)
  ax:a = cos1 + cos2

  // y equation
  sin1:a = oscil:a(ia - ib, kfqc, 1)
  sin2:a = oscil:a(ib, (ia - ib) / ib * kfqc, 1)
  ay:a = sin1 - sin2

  outs ampenv * ax, ampenv * ay

endin
</CsInstruments>
<CsScore>
// SCORE

t 0 100

//  Start Dur Amp   Frqc A   B
i 3 0     6   .0305 8.00 10  2
i 3 4     4   .0458 7.11 5.6 .4
i 3 +     4   .061  8.05 2   8.5
i 3 .     2   .122  8.02 4   5
i 3 .     2   .122  8.02 5   .5
</CsScore>
</CsoundSynthesizer>
