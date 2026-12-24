<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-rand-modern.csd: Rand: Random Numbers with a Seed
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine wave.

instr 1                                  // same values every time

  krnd:k = rand:k(100)
  aout:a = oscili:a(0.8, 440 + krnd, 1)  // & listen
  outs aout, aout

endin

instr 2                                  // different values every time

  krnd:k = rand:k(100, 10)               // seed from system clock
  aout:a = oscili:a(0.8, 440 + krnd, 1)  // & listen
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 2 1
e
</CsScore>
</CsoundSynthesizer>
