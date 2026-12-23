<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 601-modern.csd: CS3EVLST: a List of Events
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

instr 100                                 // CS3EVLST: write a list of events
  start:i = 0
  num:i, dur:i = p4, p5
  freq:i = 440                            // pitch of the first event
  rise:i = 0.1
  decay:i = 0.1
  i:i = 0
  while i < num do
    schedule(1, start, dur, 0.3, freq, rise, decay)
    freq += freq*0.01                     // a non-diatonic rising sequence
    rise += 0.01                          // extend the rise and the decay with each event
    decay += 0.01
    start += dur                          // the next event starts when this one ends
    i += 1
  od
endin
</CsInstruments>
<CsScore>
// the "command line" of the program
//ins  strt  dur  num  notedur
i 100  0     0    20   .6
i 100  12.5  0    10   1

e 23  // time for the last notes
</CsScore>
</CsoundSynthesizer>
