<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-01c02-modern.csd: A Feedback That Controls Itself
// Joachim Heintz and Martin Neukom. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by Martin Neukom, adapted by Joachim Heintz

gSine@global:i = ftgen(0, 0, 2^10, 10, 1) // table with a sine wave

instr 1
  a3:a init 0
  amp:k = linseg:k(0, 1.5, 0.2, 1.5, 0)  // envelope for initial input
  snd:a = poscil:a(amp, 440, gSine)      // initial input
  if p4 == 1 then                        // choose between two sines ...
  del1:a = poscil:a(0.0523, 0.023, gSine)
  del2:a = poscil:a(0.073, 0.023, gSine, 0.5)
  else                                   // or a random movement for the delay lines
  del1 = randi:a(0.05, 0.1, 2)
  del2 = randi:a(0.08, 0.2, 2)
  endif
  a0:a delayr 1                          // delay line of 1 second
  a1:a = deltapi(del1 + 0.1)             // first reading
  a2:a = deltapi(del2 + 0.1)             // second reading
  krms:k = rms(a3)                       // rms measurement
  delayw snd + exp(-krms) * a3           // feedback depending on rms
  a3 = reson(-(a1 + a2), 3000, 7000, 2)  // calculate a3
  aout:a = linen:a(a1 / 3, 1, p3, 1)     // apply fade in and fade out
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0  60 1  // two sine movements of delay with feedback
i 1 61 .  2  // two random movements of delay with feedback
</CsScore>
</CsoundSynthesizer>
