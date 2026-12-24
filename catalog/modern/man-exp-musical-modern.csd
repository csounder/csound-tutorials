<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-exp-musical-modern.csd: Exp: From One Note a Second to 148
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 2^10, 10, 1)          // table for a sine wave

instr 1                                            // master instrument
  oct:k = linseg:k(6, p3, 12)                      // octave register straight rising from 6 to 12
  kexp:k = linseg:k(0, p3 / 3, 5, p3 / 3, 5, p3 / 3, 0) // exponent goes from 0 to 5 and back
  dens:k = exp(kexp)                               // density is e to the power of kexp
  trig:k = metro(dens)                             // trigger single notes in kdens frequency
  if trig == 1 then
  // call instr 10 for 1/kdens duration, .5 amplitude and koct register
  event "i", 10, 0, 1 / dens, 0.5, oct
  endif
endin

instr 10                                           // performs one tone
  oct:i = rnd31:i(1, 0)                            // random deviation maximum one octave plus/minus
  env:a = transeg:a(p4, p3, -6, 0)                 // fast decaying envelope for p4 amplitude
  asin:a = poscil:a(env, cpsoct(p5 + oct), gsine)  // sine for p5 octave register plus random deviation
  outs asin, asin
endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
