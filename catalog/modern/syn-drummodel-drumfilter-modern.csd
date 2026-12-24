<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-drummodel-drumfilter-modern.csd: Sine and Noise Drum
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 513, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 513, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, .001, 513, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 513, .001)

// basic drum file
// p3 = duration        p4 = amplitude
// p5 = pitch in PCH

instr 1
  k1:k init 32
  nibw:i = 30
  bwchg:k = oscil1(0.0, 30, 0.2, 2)
  kbw:k = bwchg + nibw
loop:
  snd:a = oscili:a((p4 * 0.2), cpspch(p5), 1)
  arnd:a = rand:a(p4, -1)
  fltr1:a = reson(arnd, cpspch(p5), kbw, 2)
  fltr2:a = reson(fltr1, 0, 100, 2)
  fltr:a = balance(fltr2, arnd)

  if (k1 <= 0) kgoto resume
  k1 = k1 - 1
  kgoto loop
resume:
  drum:a = fltr + snd
  sig:a = envlpx:a(drum, 0.1, 0.2, 0.1, 2, 1, 0.01)
  outall sig
endin
</CsInstruments>
<CsScore>
// SINE WAVE
// LINEAR RISE
// LINEAR FALL
// EXPONENTIAL RISE
// EXPONENTIAL RISE
// INSTRUMENT CARDS
i 1 0.000 1.000 .854  5.11
i 1 0.001 0.998 .0854 6.11
e
</CsScore>
</CsoundSynthesizer>
