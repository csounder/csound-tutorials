<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 703-modern.csd: On the Border of Chaos: c = .965
// Michael Gogins. From The Csound Book, CD-ROM chapter 7. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave

instr 100
  c:i = p4
  high:i = c                              // the highest value of the attractor...
  low:i = 4*c*c*(1 - c)                   // ...and the lowest
  y:i = 0.5
  count:i = 0
  while count < 100 do
    y = y*c*4*(1 - y)
    count += 1
  od
  count = 0
  while count < p5 do
    y = y*c*4*(1 - y)
    octave:i = 6 + (y - low)/(high - low)*6          // six octaves...
    octave = round(octave*12)/12                     // ...in twelve-tone equal temperament
    schedule(1, count*p6, 0.75, octave, 70, 0)
    count += 1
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
//ins  strt  dur  c     notes  pulse
i 100  0     0    .965  1000   .25

e 252  // time for the last notes
</CsScore>
</CsoundSynthesizer>
