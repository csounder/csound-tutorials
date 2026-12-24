<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-timedseq-modern.csd: A Sequence with Its Own Time
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gseq@global:i = ftgen(0, 0, 128, -2, 2, 0, 0.5, 8.00, 2, 1, 0.5, 8.02, 2, 2, 0.5, 8.04, 2, 3, 0.5, 8.05, 2, 4, 0.5, 8.07, 2, 5, 0.5, 8.09, 2, 6, 0.5, 8.11, 2, 7, 0.5, 9.00, 2, 8, 0.5, 8.00, -1, 8, -1, -1) // last line is a dummy event that indicates to timedseq when to loop back to the beginning

instr 1

  beats:i = 8                                           // lengths of sequence in beats
  itempo:i = p4                                         // tempo
  BPS:i = itempo / 60                                   // beats per second
  phase:k = phasor:k(BPS / beats)                       // phasor to move through table
  pointer:k = phase * beats                             // multiply phase (range 0 - 1) by the number of beats contained within the sequence
  kp1:k init 0
  kp2:k init 0
  kp3:k init 0
  kp4:k init 0
  ktrigger:k = timedseq(pointer, gseq, kp1, kp2, kp3, kp4)
  schedkwhen ktrigger, 0, 0, 2, 0, kp3 / abs(BPS), kp4  // p3 values have been scaled according to tempo so that they maesure beats rather than seconds
endin                                                   // abs(iBPS)(absolute value) is used because the tempo provided by the fourth note of the score is negative.

// Durations here should be positive, because negative values for duration would indicate a held note.
instr 2

  env:a = linseg:a(0, 0.01, 1, p3 - 0.01, 0)            // amplitude envelope
  sig:a = vco2(0.4, cpspch(p4), 4, 0.5)
  outs sig * env, sig * env
endin
</CsInstruments>
<CsScore>
i 1 0 4 120
i 1 + . 240
i 1 + . 480
i 1 + . -480  // when negative it plays backwards
e
</CsScore>
</CsoundSynthesizer>
