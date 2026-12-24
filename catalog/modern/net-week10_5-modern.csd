<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week10_5-modern.csd: Lesson 10: Transpose
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, -1, "hellorcb.aif", 0, 4, 0)  // GEN-01 STATEMENT (ACCESSES 2 SEC FILE "TSE-U")

instr 1

  trans:i = cpspch(8.00) / cpspch(p5)                // ratio of orig to new pitch
  index:a = phasor:a((0.894 / 1.5) / (1.5 * trans))  // read once in table duration
  sig:a = table:a(index * 32768, 1)                  // read table 1
  outall sig                                         // output

endin
</CsInstruments>
<CsScore>
//       st       dur     amp        pitch

i 1 0 2 0 7.00  // C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
