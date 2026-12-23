<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 606-modern.csd: CS11CUE: Blocks of Events at Time Cues
// Archer Endrich. From The Csound Book, CD-ROM chapter 6. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Wave@global:i = ftgen(1, 0, 8192, 10, 1, .5, .3)  // three partials

instr 1
  env:k = linen:k(p4, p6, p3, p7)
  outall oscili:a(env, p5, 1)
endin

Score@global:i[] = fillarray(                      // the input score: start, duration, amplitude, frequency
  0, 0.6, 0.06, 196,
  0.35, 0.6, 0.06, 233.1,
  0.7, 0.6, 0.06, 261.6,
  1.05, 0.6, 0.06, 293.7,
  1.4, 0.6, 0.06, 349.2,
  1.75, 0.6, 0.06, 392,
  2.1, 0.6, 0.06, 466.2,
  2.45, 0.6, 0.06, 523.3)
Cues@global:i[] = fillarray(0, 2.5, 3.25, 3.25, 1, 1, 0.5)  // the file of time cues

instr 100                                 // CS11CUE: a double loop
  ampf:i = p4
  num:i = lenarray(Score)/4
  start:i = 0
  i:i = 0
  while i < lenarray(Cues) do            // the outer loop: one block for each time cue
    start += Cues[i]                     // each cue is added to the start of the block before it
    j:i = 0
    while j < num do                      // the inner loop: every event of the block
      step:i = j == 0 ? 0 : (j < num/2 ? ampf : ampf*(num - 1 - j)/(num/2))
      amp:i = Score[j*4 + 2] + (i + 1)*step  // the crescendo and diminuendo grow with every block
      schedule(1, start + Score[j*4], Score[j*4 + 1], amp, Score[j*4 + 3], 0.01, 0.2)
      j += 1
    od
    i += 1
  od
endin
</CsInstruments>
<CsScore>
// the "command line" of the program
//ins  strt  dur  ampf
i 100  0     0    .02

e 15.05  // time for the last notes
</CsScore>
</CsoundSynthesizer>
