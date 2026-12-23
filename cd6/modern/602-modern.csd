<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 602-modern.csd: CS4SCALE: a Rising Quarter-Tone Scale
// Archer Endrich. From The Csound Book, CD-ROM chapter 6. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Wave@global:i = ftgen(1, 0, 8192, 10, 1, .5, .3)  // three partials

instr 1
  env:k = linen:k(p4, p6, p3, p7)
  outall oscili:a(env, cpspch(p5), 1)
endin

instr 100                                 // CS4SCALE: make a scale in a loop
  start:i = 0
  pch:i = 8.00                            // middle C
  beat:i = 60/p4                          // the tempo statement of the score: t 0 76
  i:i = 0
  while i <= 24 do
    schedule(1, start*beat, 0.1*beat, 0.45, pch, 0.005, 0.02)
    start += 0.083
    pch += 0.005                          // add a quarter tone
    i += 1
  od
endin
</CsInstruments>
<CsScore>
// the "command line" of the program
//ins  strt  dur  tempo
i 100  0     0    76

e 2.152  // time for the last notes
</CsScore>
</CsoundSynthesizer>
