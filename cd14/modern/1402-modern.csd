<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1402-modern.csd: A Program That Writes a Scale
// David Rossiter. From The Csound Book, CD-ROM chapter 14. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1                                   // the orchestra that the program writes
  env:k = linseg:k(0, 0.01, 0.3, p3 - 0.03, 0.3, 0.02, 0)
  outall oscil:a(env, p4, 1)
endin

instr 100                                 // the loop of the program
  dur:i = p6
  start:i = 0
  for cps:i in [p4 ... p5 - 1] do
    schedule(1, start, dur, cps)
    start += dur
  od
endin
</CsInstruments>
<CsScore>
// FROM 50 TO 150 Hz IN STEPS OF 1 Hz
//ins  strt  dur  start  end   notedur
i 100  0     0    50     150   .5

// FROM 200 TO 1200 Hz, MUCH FASTER
//ins  strt  dur  start  end   notedur
i 100  51    0    200    1200  .01

e 62  // time for the last notes
</CsScore>
</CsoundSynthesizer>
