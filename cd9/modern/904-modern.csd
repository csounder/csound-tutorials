<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 904-modern.csd: Tutorials 3 and 4: P-Fields
// Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 904
  sig:a = oscili:a(p4, p5, 1)  // p4 is the amplitude and p5 the pitch
  outall sig
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  cps
i 904  0     3    .15  500
i 904  1     2    .06  750
i 904  2     2    .21  100
i 904  2.5   3    .15  4000
</CsScore>
</CsoundSynthesizer>
