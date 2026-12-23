<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1203-modern.csd: The First Version: Three Resolutions and a Bass
// Mark Ballora, Bruce Pennycook, Leon Glass. From The Csound Book, CD-ROM chapter 12. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Glassy@global:i = ftgen(1, 0, 8192, 9, 1, 1, 0, 4, .2, 0, 9, .1, 0, 12, .1, 0, 15, .1, 0, 21, .1, 45)  // glassy
Square@global:i = ftgen(4, 0, 8192, 10, 1, 0, .3, 0, .2, 0, .143, 0, .111)  // square
Saw@global:i    = ftgen(5, 0, 8192, 10, 1, .5, .333, .25, .2, .167, .143, .125, .111, .1)  // sawtooth
Sine@global:i   = ftgen(6, 0, 8192, 10, 1)  // sine wave
HRV@global:i    = ftgen(10, 0, 4096, -23, "hrv.txt")  // 3552 heart beats: the seconds between one and the next

instr 100                                 // the first version: events at regular intervals
  ins:i, num:i = p4, p5                   // instrument, and average of this many beats
  step:i = p6*num                         // seconds from note to note
  beat:i = 0
  while beat < 3552 do
    sum:i = 0
    count:i = 0
    while count < num do
      sum += table:i(beat + count, HRV)
      count += 1
    od
    schedule(ins, beat/num*step, step, sum/num)
    beat += num
  od
endin
instr 1  // all the beats: a glassy tone, center
  env:k = linen:k(0.15, 0.002, p3, 0.002)
  a1:a = oscili:a(env, p4 * 440, 1)
  outall a1
endin

instr 2  // averages of two: a sawtooth, right
  env:k = linen:k(0.1, 0.002, p3, 0.002)
  a1:a = oscili:a(env, p4 * 440, 5)
  outch 2, a1
endin

instr 3  // averages of four: a square wave, left
  env:k = linen:k(0.1, 0.002, p3, 0.002)
  a1:a = oscili:a(env, p4 * 440, 4)
  outch 1, a1
endin

instr 4  // the bass: FM with the heart as ratio
  env:k = linen:k(0.25, 0.002, p3, 0.002)
  a1:a = foscili(env, p4 * 110, 1, p4, 3, 6)
  outall a1
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  instr  average  step
i 100  0     0    1      1        .01
i 100  0     0    2      2        .01
i 100  0     0    3      4        .01
i 100  0     0    4      8        .01

e 36  // time for the last notes
</CsScore>
</CsoundSynthesizer>
