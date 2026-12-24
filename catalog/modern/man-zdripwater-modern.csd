<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-zdripwater-modern.csd: Dripping Water
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  maxshake:i = p4
  freq:i = p5
  freq1:i = p6
  freq2:i = p7

  // low amplitude
  drp:a = dripwater(0.1, 0.09, 10, 0.9, maxshake, freq, freq1, freq2)
  sig:a = clip(drp, 2, 0.9)  // avoid drips that drip too loud
  outs sig, sig

endin
</CsInstruments>
<CsScore>
{100 CNT

i 1 [0.1 * $CNT] 0.5 0.5 430 1000 800

}

e
</CsScore>
</CsoundSynthesizer>
