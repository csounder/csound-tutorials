<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2603-modern.csd: Karplus-Strong, Built by Hand
// Eduardo Reck Miranda. From The Csound Book, CD-ROM chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                     // a karplus-strong string by russell pinkston
  cps:i = cpspch(p5)
  sig:a init 0
  kcount:k init 1 / cps * kr // initialize loop counter
  del:a delayr 1 / cps      // delay of 1/icps seconds
  sig = tone(del, sr / 2)   // low-pass filter the output
  if kcount < 0 kgoto fill  // skip after delay line is filled
kloop:                      // fill delay with white noise
  sig = rand:a(p4, -1)
  kcount = kcount - 1
fill:
  delayw sig                // delay write in
  if kcount >= 0 kgoto kloop
  outall sig
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp   pch
i 1    0     2    0.61  6.00
i 1    2     2    0.61  7.00
i 1    4     2    0.61  8.00
i 1    6     2    0.61  9.00
</CsScore>
</CsoundSynthesizer>
