<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 210-modern.csd: 53 Tones for a MIDI Keyboard
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 210
  note:i = p5                   // the note number from the score...
  vel:i = p4 * 127
  midinoteonkey note, vel       // ...or from a MIDI keyboard
  fact:i = pow:i(2, note / 53)  // each note is one step in 53tet
  freq:i = fact * cpspch(7.00)  // 7.00 is the lowest pitch available
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  sig:a = vco2(p4 * env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin
</CsInstruments>
<CsScore>
// A JUST MAJOR SCALE
//ins  strt  dur    amp  note
i 210  0     0.525  .4   53
i 210  0.35  0.525  .4   62
i 210  0.7   0.525  .4   70
i 210  1.05  0.525  .4   75
i 210  1.4   0.525  .4   84
i 210  1.75  0.525  .4   92
i 210  2.1   0.525  .4   101
i 210  2.45  0.525  .4   106

// ONE WHOLE TONE HAS NINE STEPS
//ins  strt  dur    amp  note
i 210  3.2   0.375  .4   53
i 210  3.45  0.375  .4   54
i 210  3.7   0.375  .4   55
i 210  3.95  0.375  .4   56
i 210  4.2   0.375  .4   57
i 210  4.45  0.375  .4   58
i 210  4.7   0.375  .4   59
i 210  4.95  0.375  .4   60
i 210  5.2   0.375  .4   61
i 210  5.45  0.375  .4   62
</CsScore>
</CsoundSynthesizer>
