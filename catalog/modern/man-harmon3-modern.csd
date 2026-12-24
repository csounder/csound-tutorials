<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-harmon3-modern.csd: Harmonizer with Three Voices
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  low:i = p4                                   // lowest value to harmonize
  aout:a = diskin2:a("sing.wav", 1, 0, 1)
  oct:k, amp:k pitch aout, 0.01, 6, 10, 10     // track pitch
  sig:a = harmon3(aout, oct, 0.9, 1.5, 0.7, 0, low)
  outs (sig + aout) * 0.4, (sig + aout) * 0.4  // mix dry&wet signal

endin
</CsInstruments>
<CsScore>
i 1 0 2.2 8.8
i 1 3 2.2 8.2
i 1 6 2.2 7.0

e
</CsScore>
</CsoundSynthesizer>
