<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 701-modern.csd: The Logistic Equation
// Michael Gogins. From The Csound Book, CD-ROM chapter 7. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave

instr 100                                 // the score generator
  c:i = p4                                // the parameter of the logistic equation
  y:i = 0.5
  count:i = 0
  while count < p5 do
    y = y*c*4*(1 - y)                     // generate
    start:i = count*0.25                  // map to music: pulse = 0.25, bass = 6, range = 4
    octave:i = 6 + y*4
    schedule(1, start, 1, octave, 70, 0)  // render the score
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
// SCORES 1 TO 4: c IS .5, .75, .9 AND .95
//ins  strt  dur  c     notes
i 100  0     0    0.5   32
i 100  8     0    0.75  32
i 100  16    0    0.9   32
i 100  24    0    0.95  32

e 34  // time for the last notes
</CsScore>
</CsoundSynthesizer>
