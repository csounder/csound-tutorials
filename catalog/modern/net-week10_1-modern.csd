<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week10_1-modern.csd: Lesson 10: Read a Recording
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, -1, "hellorcb.aif", 0, 4, 0)  // GEN-01 STATEMENT (ACCESSES 2 SEC FILE "TSE-U")

instr 1

  index:a = phasor:a((0.894 / 1.5) / p3)  // read through once in the total duration
  sig:a = table:a(index * 32768, 1)       // read table 1 (with raw values)
  outall sig                              // output

endin
</CsInstruments>
<CsScore>
//        st      dur

i 1 0 2
</CsScore>
</CsoundSynthesizer>
