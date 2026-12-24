<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-crickets-modern.csd: Crickets
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 306, 1, 306, 0, 412, 0)
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 153, .97, 153, .92, 306, .85, 412, 1)
Tab4@global:i = ftgen(4, 0, 1024, 7, 1, 43, 1, 10, .5, 961, .5, 10, 1)
Tab5@global:i = ftgen(5, 0, 1024, 7, .5, 43, .5, 10, .8, 240, 1, 10, 0, 721, 0, 10, .5)  // LOOP ENVELOPE
Tab8@global:i = ftgen(8, 0, 1024, 7, .5, 43, .5, 10, .8, 300, 1, 10, 0, 661, 0, 10, .5)  // LOOP ENVELOPE
Tab6@global:i = ftgen(6, 0, 1024, 7, .9, 43, .9, 10, 1, 961, 1, 10, .9)
Tab7@global:i = ftgen(7, 0, 1024, 7, 1, 1024, 1)

// crickets
// coded by hans mikelson september, 1999

// cricket 2
instr 14

  dur:i = p3                                              // duration
  iamp:i = p4                                             // amplitude
  fqc:i = p5                                              // frequency modification
  puls:i = p6                                             // pulse table
  ftab:i = p7                                             // frequency table
  loop:i = p8                                             // loop time
  ltab:i = p9                                             // loop table
  lpetab:i = p10                                          // loop envelope table
  fetab:i = p11                                           // frequency envelope table
  basef:i = 19                                            // base pulse frequency
  panl:i = sqrt(p12)                                      // pan left
  panr:i = sqrt(1 - p12)                                  // pan right
  iv:i = iamp / 10000                                     // high shelf level

  kaf:k = oscili:k(2, 1 / loop, ltab)                     // pulse envelope FM
  amp1:k = oscili:k(1, 1 / loop, lpetab)                  // loop envelope
  fenv:k = oscili:k(1, 1 / loop, fetab)                   // loop frequency envelope

  amp2:k = oscili:k(1, basef * kaf, puls)                 // generate pulse stream
  kamp:k = sqrt(amp1 * amp2)                              // make it rounded

  fqc1:k = oscil:k(4800 * fenv * fqc, basef * kaf, ftab)  // fundamental fqc
  fqc2:k = oscil:k(9500 * fenv * fqc, basef * kaf, ftab)  // overtone

  dclck:k = linseg:k(0, 0.005, 1, dur - 0.01, 1, 0.005, 0) // declick envelope

  fnd:a = oscil:a(kamp, fqc1, 1)                          // fundamental oscillator
  hrm:a = oscil:a(kamp, fqc2, 1)                          // overtone oscillator

  aout:a = pareq((fnd + hrm * 0.04) * iamp * dclck, 7000, iv, 0.707, 2) // set high shelf filter low for distant crickets

  outs (aout * panl) / 32768, (aout * panr) / 32768       // output the sound with panning

endin
</CsInstruments>
<CsScore>
// SCO

// CRICKET
//   Sta  Dur Amp  Fqc PlsTab FqcTab Loop LoopFM LoopEnv FqcEnv Pan
i 14 0    .4  8000 1   2      3      .6   4      5       6      1
i 14 2    .4  8000 1   2      3      .6   4      5       6      1
i 14 4    3   8000 1   2      3      .6   4      5       6      1
i 14 13.8 6   8000 1   2      3      .6   4      5       6      1
i 14 23.8 4.3 7000 1   2      3      .6   4      5       6      1
i 14 29.8 4.3 6000 1   2      3      .6   4      5       6      1

i 14 16.2 1   9000 .98 2 3 .6 4 5 6 .5
i 14 18.2 3   8000 .98 2 3 .6 4 5 6 .5
i 14 24.2 4.5 7000 .98 2 3 .6 4 5 6 .5
i 14 29.2 4.5 6000 .98 2 3 .6 4 5 6 .5

i 14 8.5 3   7000 1.1 2 3 .5 4 8 6 0
i 14 13  7   7000 1.1 2 3 .5 4 8 6 0
i 14 24  4.2 7000 1.1 2 3 .5 4 8 6 0
i 14 29  4.2 6000 1.1 2 3 .5 4 8 6 0

i 14 23.2 5 5300 1.05 2 3 .5 4 8 6 .8
i 14 29.2 5 3000 1.05 2 3 .5 4 8 6 .8

i 14 30.5 5.2 3500 .992 2 3 .6 4 5 6 .6
i 14 22.1 5.3 4100 .985 2 3 .6 4 5 6 .2
i 14 29.1 5.3 4100 .985 2 3 .6 4 5 6 .2

i 14 24.2 5.2 3200 1.0 2 3 .5 4 8 6 .9
i 14 30.2 5.2 3200 1.0 2 3 .5 4 8 6 .9
i 14 29.5 5.4 5000 1.1 2 3 .6 4 5 6 .1
</CsScore>
</CsoundSynthesizer>
