<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 602-modern.csd: MOSCIL as a User-Defined Opcode
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

// the same steps as sources 12 and 13
opcode myMoscil(ins:k, num:k, vel:k, dur:k, pause:k):void
  start:k init 0                          // start of the current note, in seconds
  last:k init 0                           // its duration and pause
  first:k init 1
  now:k = timeinsts()
  if first == 1 || now >= start + last then
    start = first == 1 ? now : start + last
    first = 0
    last = dur + pause
    event("i", ins, 0, dur, int(num), int(vel))  // note-on and note-off
  endif
endop

instr 602
  num:k = oscil:k(p5, p6, 1)              // the melody
  dur:k = linseg:k(p7, p3, p8)            // the notes become shorter or longer
  myMoscil(603, p4 + num, 100, dur, dur*p9)
endin

instr 603                                 // stands in for the external synthesizer
  env:k = linenr:k(p5/127*0.25, 0.003, 0.08, 0.01)
  outall foscili:a(env, cpsmidinn(p4), 1, 1, 3, 1)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  key  range  turn  dur1  dur2  pause
i 602  0     8    60   12     .3    .15   .05   1
i 602  8.5   8    48   7      .11   .05   .2    .2
</CsScore>
</CsoundSynthesizer>
