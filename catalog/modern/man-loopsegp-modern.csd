<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-loopsegp-modern.csd: A Melody Read by a Phasor
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 11, 1)
Tab2@global:i = ftgen(2, 0, 16384, 10, 1)

instr 1
  trig:k = metro(22 / 8)                              // triggers used to generate new direction values
  dir:k = trandom(trig, -2.99, 2.99)
  dir = 0.5 * int(dir)                                // kdir will either -1, -0.5, 0, 0.5 or 1
  // kphase - looping pointer
  phase:k = phasor:k(dir)
  // a loop sequence of midi note numbers and durations
  note:k = loopsegp(phase, 40, 1, 40, 0, 43, 1, 43, 0, 49, 2, 48, 0, 47, 1, 47, 0, 46, 1, 46, 0, 46, 1, 47, 0, 49, 1, 49, 0, 43, 1, 43, 0, 46, 1, 46, 0, 40, 1, 39, 0)
  mul:k = rspline:k(0.1, 0.8, 0.5, 5)                 // modulation of buzz tone
  sig:a = gbuzz(0.2, cpsmidinn(note), 30, 3, mul, 1)  // buzz tone
  outs sig * 2.9, sig * 2.9

  schedkwhen trig, 0, 0, 2, 0, 0.1                    // play metronome
endin

instr 2                                               // metronome
  cps:a = expon:a(180 + rnd(40), p3, 50)
  amp:a = expon:a(0.05 + rnd(0.05), p3, 0.001)
  sig:a = poscil:a(amp - 0.001, cps, 2)
  outs sig * 2.9, sig * 2.9
endin
</CsInstruments>
<CsScore>
// cosine wave.
// sine wave.

i 1 0 30 0.25

e
</CsScore>
</CsoundSynthesizer>
