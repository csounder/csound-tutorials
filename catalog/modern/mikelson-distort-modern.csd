<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-distort-modern.csd: The distort1 Opcode
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  amp:i = p4
  fqc:i = cpspch(p5)
  tab1:i = p6

  sig:a = oscil:a(amp, fqc, tab1)
  aout:a = distort1(sig, 1, 1, 0.5, 0.5)

  outs aout / 38551

endin
</CsInstruments>
<CsScore>
//  Sta Dur Amp   Fqc  Table
i 1 0.0 1.0 10000 8.00 1
</CsScore>
</CsoundSynthesizer>
