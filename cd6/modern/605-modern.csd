<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 605-modern.csd: CS10ALTR: Four Functions for Four P-fields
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

opcode newStart(st:i, factor:i):i
  xout st*factor
endop
opcode newDur(dur:i, factor:i):i
  xout dur*factor
endop
opcode newAmp(amp:i, factor:i):i           // the amplitude is the only one that adds
  xout amp + factor
endop
opcode newFreq(freq:i, factor:i):i
  xout freq*factor
endop

instr 100                                 // CS10ALTR: the original, and every p-field altered
  i:i = 0
  while i < lenarray(Score)/4 do
    st:i = Score[i*4]
    dur:i = Score[i*4 + 1]
    amp:i = Score[i*4 + 2]
    freq:i = Score[i*4 + 3]
    schedule(1, st, dur, amp, freq, 0.02, 0.08)
    if p4 >= 0 then
      schedule(1, newStart(st, p4), newDur(dur, p5), newAmp(amp, p6), newFreq(freq, p7), 0.02, 0.08)
    endif
    i += 1
  od
endin
</CsInstruments>
<CsScore>
// the "command line" of the program
//ins  strt  dur  startf  durf  ampf  freqf
i 100  0     0    -1      0     0     0
i 100  6     0    1.5     .4    .08   2
i 100  15    0    0       4     -.1   .5

e 21.5  // time for the last notes
</CsScore>
</CsoundSynthesizer>
