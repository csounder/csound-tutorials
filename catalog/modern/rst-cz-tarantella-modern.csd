<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-cz-tarantella-modern.csd: Tarantella for Two Accordions
// Anthony Kozar. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 16384, 10, 1, .5, .3333, .25, .2)
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, .5, .3333, .25, .5)
Tab4@global:i = ftgen(4, 0, 16384, 10, 1, .5, .3333, .25, .5, .2, .5, .1, .1, .1, .1)

// basic accordian attempt
instr 2

  dur:i = p3
  slur:i = p4                         // slurring parameter for Scot scores
  freq:i = cpspch(p5)
  amp:i = p6
  ifn:i = p7
  dummy:i = p8                        // dummy p8 for compatibility with instr 1
  bipolar:i = 1.0

  env:k = linseg:k(0, 0.10, 1.0, dur - 0.15, 1.0, 0.05, 0)
  osc:a = oscil:a(1.0, freq, ifn)

  // kmod  expseg  0.00001, 0.1, 1.0, idur-0.2, 1.0, 0.1, 0.00001
  mod:k = oscil:k(0.1, 3.0, 1)
  aout:a = pdclip(osc, 0.73 + mod, 0.0, bipolar)

  outall env * aout * amp
endin

// "french" accordian attempt
instr 1

  dur:i = p3
  slur:i = p4                         // slurring parameter for Scot scores
  freq:i = cpspch(p5)
  amp:i = p6 * 0.5
  ifn:i = p7
  detuneraw:i = (p8 != 0 ? p8 : 3)    // specify detune as an integer (default is 3),
  detune:i = 1.0 + 0.001 * detuneraw  // 2-10 sounds good to me
  bipolar:i = 1.0

  env:k = linseg:k(0, 0.10, 1.0, dur - 0.15, 1.0, 0.05, 0)
  osc:a = oscil:a(1.0, freq, ifn, rnd(1))
  osc2:a = oscil:a(1.0, freq * detune, ifn, rnd(1))

  // kmod  expseg  0.00001, 0.1, 1.0, idur-0.2, 1.0, 0.1, 0.00001
  mod:k = oscil:k(0.1, 3.0, 1, rnd(1))
  aout:a = pdclip(osc, 0.73 + mod, 0.0, bipolar)
  out2:a = pdclip(osc2, 0.73 + mod, 0.0, bipolar)

  outall amp * env * (aout + out2)
endin
</CsInstruments>
<CsScore>
// This score was generated with Scot.
// Email me for the original input file.

i 1.01 1.5  1   0 8.09 .244 3 3
i 1.01 2.5  0.5 0 8.09 .244 3 3
i 1.01 3    1   0 8.04 .244 3 3
i 1.01 4    0.5 0 8.04 .244 3 3
i 1.01 4.5  1   0 8.09 .244 3 3
i 1.01 5.5  0.5 0 8.09 .244 3 3
i 1.01 6    1.5 0 8.04 .244 3 3
i 1.01 7.5  1   0 8.04 .244 3 3
i 1.01 8.5  0.5 0 8.04 .244 3 3
i 1.01 9    1   0 8.05 .244 3 3
i 1.01 10   0.5 0 8.05 .244 3 3
i 1.01 10.5 0.5 0 8.05 .244 3 3
i 1.01 11   0.5 0 8.07 .244 3 3
i 1.01 11.5 0.5 0 8.05 .244 3 3
i 1.01 12   3   0 8.04 .244 3 3
t0 60 0 200

s
i 1.01 1.5  1   0 8.09 .244 3 3
i 1.02 1.5  1   0 8.04 .244 3 3
i 1.03 1.5  1   0 8.00 .244 3 3
i 1.01 2.5  0.5 0 8.09 .244 3 3
i 1.02 2.5  0.5 0 8.04 .244 3 3
i 1.03 2.5  0.5 0 8.00 .244 3 3
i 1.01 3    1   0 8.04 .244 3 3
i 1.02 3    1   0 8.00 .244 3 3
i 1.03 3    1   0 7.09 .244 3 3
i 1.01 4    0.5 0 8.04 .244 3 3
i 1.02 4    0.5 0 8.00 .244 3 3
i 1.03 4    0.5 0 7.09 .244 3 3
i 1.01 4.5  1   0 8.09 .244 3 3
i 1.02 4.5  1   0 8.04 .244 3 3
i 1.03 4.5  1   0 8.00 .244 3 3
i 1.01 5.5  0.5 0 8.09 .244 3 3
i 1.02 5.5  0.5 0 8.04 .244 3 3
i 1.03 5.5  0.5 0 8.00 .244 3 3
i 1.01 6    1.5 0 8.04 .244 3 3
i 1.02 6    1.5 0 8.00 .244 3 3
i 1.03 6    1.5 0 7.09 .244 3 3
i 1.01 7.5  1   0 8.04 .244 3 3
i 1.02 7.5  1   0 8.00 .244 3 3
i 1.01 8.5  0.5 0 8.04 .244 3 3
i 1.02 8.5  0.5 0 8.00 .244 3 3
i 1.01 9    1   0 8.05 .244 3 3
i 1.02 9    1   0 8.02 .244 3 3
i 1.01 10   0.5 0 8.05 .244 3 3
i 1.02 10   0.5 0 8.02 .244 3 3
i 1.01 10.5 0.5 0 8.05 .244 3 3
i 1.02 10.5 0.5 0 8.02 .244 3 3
i 1.01 11   0.5 0 8.07 .244 3 3
i 1.02 11   0.5 0 8.04 .244 3 3
i 1.01 11.5 0.5 0 8.05 .244 3 3
i 1.02 11.5 0.5 0 8.02 .244 3 3
i 1.01 12   1.5 0 8.04 .244 3 3
i 1.02 12   1.5 0 8.00 .244 3 3
i 1.01 14.5 0.5 0 8.04 .244 3 3
i 1.02 14.5 0.5 0 8.00 .244 3 3
i 1.01 15   1   0 8.04 .244 3 3
i 1.02 15   1   0 8.00 .244 3 3
i 1.01 16   0.5 0 8.02 .244 3 3
i 1.02 16   0.5 0 7.11 .244 3 3
i 1.01 16.5 1   0 8.02 .244 3 3
i 1.02 16.5 1   0 7.11 .244 3 3
i 1.01 17.5 0.5 0 8.02 .244 3 3
i 1.02 17.5 0.5 0 7.11 .244 3 3
i 1.01 18   1   0 8.02 .244 3 3
i 1.02 18   1   0 7.11 .244 3 3
i 1.01 19   0.5 0 8.00 .244 3 3
i 1.02 19   0.5 0 7.09 .244 3 3
i 1.01 19.5 1   0 8.00 .244 3 3
i 1.02 19.5 1   0 7.09 .244 3 3
i 1.01 20.5 0.5 0 8.00 .244 3 3
i 1.02 20.5 0.5 0 7.09 .244 3 3
i 1.01 21   1   0 8.00 .244 3 3
i 1.02 21   1   0 7.08 .244 3 3
i 1.01 22   0.5 0 7.11 .244 3 3
i 1.02 22   0.5 0 7.08 .244 3 3
i 1.02 22.5 0.5 0 7.11 .244 3 3
i 1.02 23   0.5 0 8.00 .244 3 3
i 1.02 23.5 0.5 0 7.11 .244 3 3
i 1.03 22.5 1.5 0 7.08 .244 3 3
i 1.01 24   1.5 0 7.09 .244 3 3
t0 60 0 200
</CsScore>
</CsoundSynthesizer>
