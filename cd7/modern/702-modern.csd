<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 702-modern.csd: The Logistic Map
// Michael Gogins. From The Csound Book, CD-ROM chapter 7. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave

instr 100                                 // the logistic map
  c:i = p4
  inc:i = (p5 - p4)/p6
  step:i = 0
  while step < p6 do
    y:i = 0.5                             // start each step at the same value of y
    count:i = 0
    while count < 100 do                  // iterate 100 times to find the attractor
      y = y*c*4*(1 - y)
      count += 1
    od
    count = 0
    while count < p7 do                   // make notes only from the attractor
      y = y*c*4*(1 - y)
      schedule(1, (step*p7 + count)*p8, 0.25, 6 + y*4, 60, 0)
      count += 1
    od
    c += inc                              // iterate c to explore chaos
    step += 1
  od
endin

instr 1  // FM instrument. p4 is a linear octave, p5 is in decibels
  attack:i = 0.02
  irelease:i = 0.05
  sustain:i = p3 - (attack + irelease)
  if sustain > 0 goto longenvelope
  sustain = 0.001
  p3 = attack + sustain + irelease
longenvelope:
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5 - 80) * 0.45
  indenv:k = expseg:k(0.000001, attack, 1, sustain, 0.125, irelease, 0.000001)
  outa:a = foscili(amp, freq, 1, 1.25, 5.4, 1)
  outb:a = foscili(amp, freq * 1.003, 1.004, 1.25, 5.4, 1)
  aout:a = (outa + outb) * indenv
  outch 1, aout * (1 - p6) / 2, 2, aout * (1 + p6) / 2
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  c1   c2  steps  notes  pulse
i 100  0     0    .66  1   120    10     .03

e 38  // time for the last notes
</CsScore>
</CsoundSynthesizer>
