<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-deltapn-modern.csd: A Delay Counted in Samples
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  amp:i = p4
  fqc:i = cpspch(p5)
  itab:i = p6
  tim1:i = p7 / sr

  sig:a = oscil:a(amp, fqc, itab)
  lfo1:a = oscil:a(10, 2, 1)

  alfo:a = lfo1 + 19

  tmp:a delayr tim1
  del:a = deltapn(alfo)
  delayw sig

  outs sig, del

endin
</CsInstruments>
<CsScore>
i 1 0 1 .305 7.00 1 35
</CsScore>
</CsoundSynthesizer>
