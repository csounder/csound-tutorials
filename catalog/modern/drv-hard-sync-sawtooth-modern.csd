<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-hard-sync-sawtooth-modern.csd: Hard Sync with One Table Read
// Ian Sayer. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, -1, 4092, 1, 4)

// Phasor
// by Ian Sayer

instr 1  // Hard Sync Sawtooth, Ian Sayer 20 Aug 2002

  // sync sweep start ratio, time, end ratio
  Sweep:a = line:a(8, p3, 1)

  // filter sweep
  kFc:k = expon:k(14700, p3 * 0.75, 3675)

  // use phasor+tablei pair
  aphs:a = phasor:a(p4)

  // use aSweep to scale table index, use table wrap mode (parameter 4 = 1)
  sync:a = tablei:a(aphs * Sweep, 1, 1, 0, 1)

  // lowpass filter
  lpf:a = lpf18(sync, kFc, 0, 0)

  // output result scaled to 14bits (1/2 full scale)
  outall (lpf * (2^14)) / 32768
endin
</CsInstruments>
<CsScore>
i 1 0   1   55
i 1 1   .5  330
i 1 1.5 .5  220
i 1 2   1   82.4
i 1 3   .5  247
i 1 3.5 1.5 110
i 1 5   3   41.2
e
</CsScore>
</CsoundSynthesizer>
