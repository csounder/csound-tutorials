<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 905-modern.csd: Tutorial 5: Dynamic Changes
// Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 905                          // p4 and p5 are now the starting points
  amp:k = line:k(p4, p3, 0)        // goes from p4 to 0 (a linear fade)
  kpitch:k = line:k(p5, p3, 1000)  // goes from p5 to 1000 Hz
  sig:a = oscili:a(amp, kpitch, 1)
  outall sig
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  cps
i 905  0     3    .15  500
i 905  1     2    .06  750
i 905  2     2    .21  100
i 905  2.5   3    .15  4000
</CsScore>
</CsoundSynthesizer>
