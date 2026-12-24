<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-waveset-modern.csd: Waveset
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  rep:k init p4
  sig:a = soundin("flute.aiff")
  aout:a = waveset(sig, rep)
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 3  1  // no repetitions
i 1 + 10 3  // stretching 3 times
i 1 + 14 6  // 6 times

e
</CsScore>
</CsoundSynthesizer>
