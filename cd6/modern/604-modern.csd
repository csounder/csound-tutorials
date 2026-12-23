<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 604-modern.csd: CS8TRANS: a Score and Its Transposition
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
  0, 0.5, 0.16, 261.6,
  0.5, 0.5, 0.18, 293.7,
  1, 0.5, 0.2, 311.1,
  1.5, 1, 0.22, 392,
  2.5, 0.5, 0.2, 370,
  3, 0.5, 0.18, 311.1,
  3.5, 1.5, 0.16, 293.7)

opcode newPch(freq:i, ratio:i):i           // the function that changes the pitch
  xout freq*ratio
endop

instr 100                                 // CS8TRANS: call a function for every note
  ratio:i = p4
  i:i = 0
  while i < lenarray(Score)/4 do
    st:i = Score[i*4]
    dur:i = Score[i*4 + 1]
    amp:i = Score[i*4 + 2]
    freq:i = Score[i*4 + 3]
    schedule(1, st, dur, amp, freq, 0.02, 0.08)                     // the original section
    schedule(1, 6 + st, dur, amp, freq, 0.02, 0.08)                 // a copy of the original...
    schedule(1, 6 + st, dur, amp, newPch(freq, ratio), 0.02, 0.08)  // ...and the altered block
    i += 1
  od
endin
</CsInstruments>
<CsScore>
// the "command line" of the program
//ins  strt  dur  ratio
i 100  0     0    1.498

e 11.5  // time for the last notes
</CsScore>
</CsoundSynthesizer>
