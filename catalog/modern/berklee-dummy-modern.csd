<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-dummy-modern.csd: Four Ways to Change the Loudness
// Robert Walen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  distance:k = line:k(ftlen(1), p3, 0.00001)
  ampmod:k = tablei:k(distance, 1)
  amp:k = ampdb(p4) * ampmod
  a1:a = oscil:a(amp, cpspch(p5), 1)
  outall a1 / 32768

endin

instr 2
  distance:k = line:k(ftlen(1), p3, 0.00001)
  ampmod:k = tablei:k(distance, 1)
  amp:k = ampdb(p4 * ampmod)
  a1:a = oscil:a(amp, cpspch(p5), 1)
  outall a1 / 32768

endin

instr 3

  distance:k = line:k(0, p3, 1)
  sig:a = oscil:a(ampdb(p4 * distance), cpspch(p5), 1)
  outall sig / 32768

endin

instr 4

  distance:k = line:k(0, p3, 1)
  sig:a = oscil:a(ampdb(p4) * distance, cpspch(p5), 1)
  outall sig / 32768

endin
</CsInstruments>
<CsScore>
//      OPTION/SHIFT/3   FOR SCREENDUMP
i 1 .5 10 90 8.00
s
i 2 .5 10 90 8.00
s
i 3 .5 10 90 8.00
s
i 4 .5 10 90 8.00
e
</CsScore>
</CsoundSynthesizer>
