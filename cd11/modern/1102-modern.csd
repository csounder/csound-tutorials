<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1102-modern.csd: A Cybil Score inside Csound
// Jean Piché. From The Csound Book, CD-ROM chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

seed(11)

instr 100                                 // the Cybil commands, one by one
  dur:i = p4
  start:i = 0
  count:i = 0
  while count < dur*10 do
    length:i = 2*0.1                      // p3 {sq 2 60s}* {pa 2};
    freq:i = int(random:i(100, 900))      // p4 {sq {ran i 100 900} 60s};
    db:i = 40*(90/40)^(start/dur)         // p5 {lo f 40 90 60s};
    schedule(1, start, length, freq, db)
    start += 0.1                          // p2 {sq .1 60s};
    count += 1
  od
endin

instr 1
  env:k = expseg:k(0.001, 0.005, 1, p3 - 0.005, 0.001)
  outall foscili:a(env*ampdb(p5 - 90)*0.45, p4, 1, 1.5, 2*env, 1)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  seconds
i 100  0     0    60

e 61  // time for the last notes
</CsScore>
</CsoundSynthesizer>
