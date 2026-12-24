<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bool-filts-modern.csd: A Nervous Filter
// MJ Caselden. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, 0, 0.33, 0, 0.2, 0, 0.143, 0, 0.111, 0, 0.091)

// This Csound file was written by MJ Caselden. The file basically fills a wavetable with an approximate squarewave, and then
// uses randi to modulate the frequency of a cutoff filter in reson.

instr 1
  Len:i = p3
  Amp:i = p4
  Frq:i = cpspch(p5)
  Cut:i = p8

  RndAmt:i = p6
  RndFrq:i = p7

  kRnd:k = randi:k(RndAmt * Cut, RndFrq)
  Env:k = linseg:k(0, Len / 4, 1, Len / 2, 1, Len / 4, 0)
  kPan:k = line:k(0, Len / 2, 1)

  Sig:a = oscil:a(Amp * Env, Frq, 1)
  Filt:a = reson(Sig, Cut + kRnd, 90)

  outs (Filt * kPan) / 7282, (Filt * (1 - kPan)) / 7282
endin
</CsInstruments>
<CsScore>
// square wave

//inst# start iLen iAmp iFrq iRndAmt iRndFreq iCut
i 1     0     4    1    7.02 0.5     10       100
i 1     3     4    2    7.04 0.3     10       500
i 1     6     4    2    7.06 0.4     10       1000
</CsScore>
</CsoundSynthesizer>
