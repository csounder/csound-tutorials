<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-wind-keys-modern.csd: Wind in the Distance
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

gmaxamp@global:i = 32000

instr 1
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc * 12, 0, 0.2, 0.01)
  dist:k = expon:k(1000, 5, 1)
  fswp:k = expon:k(20000, 5, 10000)
  ran:a = randi:a(1, note)
  wind:a = tone(ran, fswp)

  revb:a = reverb(wind, 1)
  rev:a = revb / 9

  // distance cue
  dryamt:k = 1 / dist
  revamt:k = 1 / sqrt(dist)

  sig:a = (wind * dryamt) + (rev * revamt) * gmaxamp

  pwrl:k = linseg:k(0.4, 5, 0)
  lsig:a = sig * iveloc
  rsig:a = sig * (1 - iveloc)
  outs (lsig * gate) / 68267, (rsig * gate) / 68267
endin
</CsInstruments>
<CsScore>
// TEST SCORE FOR FM EXPERIMENTS

// SINE TABLE
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
