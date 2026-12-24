<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-tlineto-modern.csd: A Glide with a Trigger
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1

  mtr:k = lfo:k(1, 0.5, 1)                // produce trigger signal
  ktr:k = trigger(mtr, 0.5, 0)            // with triangle wave

  time:k = p4
  freq:k = randh:k(1000, 3, 0.2, 0, 500)  // generate random values
  freq = tlineto(freq, time, ktr)         // different glissando times
  aout:a = poscil:a(0.4, freq, gSine)
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0  10 .2  // short glissando
i 1 11 10 .8  // longer glissande
e
</CsScore>
</CsoundSynthesizer>
