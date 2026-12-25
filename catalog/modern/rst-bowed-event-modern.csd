<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-bowed-event-modern.csd: A Bow that Fades
// Shengzheng Zhang. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

tmp:i = ftgen(1, 0, 1024, 10, 1)

gele1@global:k init 0

instr 4

  trig:k = metro(1)
  if (trig != 1) goto even

  event "i", 5, 0, 3

even:
  trig = 0
  gele1 = 7.11
endin

instr 5

  amp:k = expon:k(1, p3, 0.01)
  ele1:k = gele1
  ele1 = cpspch(ele1)
  // a1 vco2 10000*kamp, kele1
  a1:a = wgbow(1.34 * amp, ele1, amp * 5, 0.127236, 8, 0.01 * amp, 1, 110)

  outs a1, a1

endin
</CsInstruments>
<CsScore>
i 4 0 5
</CsScore>
</CsoundSynthesizer>
