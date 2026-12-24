<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-maskingleveldifferences-modern.csd: Two Ears Hear More
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SINE WAVE
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 512, 1)  // PANNED RIGHT
Tab3@global:i = ftgen(3, 0, 512, 7, 0, 512, 0)  // PANNED LEFT
Tab4@global:i = ftgen(4, 0, 512, 9, 1, 1, 180)  // SIGNAL INVERTED

// masking level differences
// binaural hearing helps us to receive auditory signals in noisy environments. licklider (1948)
// discovered the phenomenon called "masking level difference" for speech; hirsh (1948) demonstrated
// it for sinusoidal signals, as in the demonstration.
// the first example in the demonstration begins by playing a 500HZ signal of 100ms duration in the
// left ear. then this signal is masked by noise. the staircase procedure is used, so that you can
// count the level at which the signal becomes inaudible. the staircase contains 10 steps; the first
// step is -10db, and the remaining 9 steps are -3db each.
// in the third example, noise is added to the other ear. the noise now appears to have a different
// spatial location (albeit inside the head) from the signal, and the signal is much easier to hear.
// in the fourth example, the signal is again made difficult to hear by adding a signal to the noise
// in the right ear, so that the auditory images of the signal and noise again coincide.
// the fifth example demonstrates theat inverting the signal at one of the ears places the noise and
// signal in different auditory locations. in this configuration, the signal is easy to hear.
// the signal, which is similar to no. 11 in the "harvard tapes" can be summarized,as follows: 1) s(l)
// 2) s(l)n(l); 3) s(l)n(l,r); 4) s(l,r)n(l,r); 5) s(l)(r)n(l,r), where s = signal,  = signal of
// reversed phase, n = noise, l = left, r = right. the signal is more easily heard in examples 1, 3,
// and 5. in the original harvard tapes, the demonstration is repeated at 2000HZ, where the effect has
// faded, thus demonstrating the strong frequency dependence of masking level difference (hirsh, 1948).
// header

instr 1

  amp:i = ampdb(p4)                      // p4 = amplitude in db
  func:i = p5                            // p5 = function
  // p6 = panning function for signal

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  a1:a = oscili:a(k1, 500, p5)
  k2:k = oscili:k(1, p3, p6)
  kleft:k = sqrt(k2)
  kright:k = sqrt(1 - k2)
  aleft:a = a1 * kleft
  aright:a = a1 * kright
  outs aleft / 14895, aright / 14895
endin

instr 2

  amp:i = ampdb(p4)                      // p4 = amplitude in db
  // p5 = panning function for signal

  k1:k = linen:k(amp, 0.01, p3, 0.01)
  anoise:a = randi:a(k1, 0.998 * 10010)  // noise with a bandwidth from 20 - 20khz
  a1:a = oscil:a(anoise, anoise, 1)
  k2:k = oscili:k(1, p3, p5)
  kleft:k = sqrt(k2)
  kright:k = sqrt(1 - k2)
  aleft:a = a1 * kleft
  aright:a = a1 * kright
  outs aleft / 14895, aright / 14895
endin
</CsInstruments>
<CsScore>
// MASKING LEVEL DIFFERNCES
// SIGNAL(L)
//    p1      p2      p3      p4      p5      p6
//inst strt dur amp ifunc panfunc
i 1    1.0  .1  70  1     3
i 1    1.5  .1  60  1     3
i 1    2.0  .1  57  1     3
i 1    2.5  .1  54  1     3
i 1    3.0  .1  51  1     3
i 1    3.5  .1  48  1     3
i 1    4.0  .1  45  1     3
i 1    4.5  .1  42  1     3
i 1    5.0  .1  39  1     3
i 1    5.5  .1  36  1     3
i 1    6.0  .1  33  1     3
s
//    p1      p2      p3      p4      p5      p6
//inst strt dur amp ifunc panfunc
i 1    3.0  .1  70  1     3
i 1    3.5  .1  60  1     3
i 1    4.0  .1  57  1     3
i 1    4.5  .1  54  1     3
i 1    5.0  .1  51  1     3
i 1    5.5  .1  48  1     3
i 1    6.0  .1  45  1     3
i 1    6.5  .1  42  1     3
i 1    7.0  .1  39  1     3
i 1    7.5  .1  36  1     3
i 1    8.0  .1  33  1     3
s

// SIGNAL(L)NOISE(L)
//    p1      p2      p3      p4      p5      p6
//inst strt dur  amp ifunc panfunc
i 2    4.0  20.0 80  3
i 1    8.0  .1   70  1     3
i 1    8.5  .1   60  1     3
i 1    9.0  .1   57  1     3
i 1    9.5  .1   54  1     3
i 1    10.0 .1   51  1     3
i 1    10.5 .1   48  1     3
i 1    11.0 .1   45  1     3
i 1    11.5 .1   42  1     3
i 1    12.0 .1   39  1     3
i 1    12.5 .1   36  1     3
i 1    13.0 .1   33  1     3
i 1    16.0 .1   70  1     3
i 1    16.5 .1   60  1     3
i 1    17.0 .1   57  1     3
i 1    17.5 .1   54  1     3
i 1    18.0 .1   51  1     3
i 1    18.5 .1   48  1     3
i 1    19.0 .1   45  1     3
i 1    19.5 .1   42  1     3
i 1    20.0 .1   39  1     3
i 1    20.5 .1   36  1     3
i 1    21.0 .1   33  1     3
s
// SIGNAL(L)NOISE(L,R)
//    p1      p2      p3      p4      p5      p6
//inst strt dur  amp ifunc panfunc
i 2    4.0  20.0 80  3
i 2    4.0  20.0 80  2
i 1    8.0  .1   70  1     3
i 1    8.5  .1   60  1     3
i 1    9.0  .1   57  1     3
i 1    9.5  .1   54  1     3
i 1    10.0 .1   51  1     3
i 1    10.5 .1   48  1     3
i 1    11.0 .1   45  1     3
i 1    11.5 .1   42  1     3
i 1    12.0 .1   39  1     3
i 1    12.5 .1   36  1     3
i 1    13.0 .1   33  1     3
i 1    16.0 .1   70  1     3
i 1    16.5 .1   60  1     3
i 1    17.0 .1   57  1     3
i 1    17.5 .1   54  1     3
i 1    18.0 .1   51  1     3
i 1    18.5 .1   48  1     3
i 1    19.0 .1   45  1     3
i 1    19.5 .1   42  1     3
i 1    20.0 .1   39  1     3
i 1    20.5 .1   36  1     3
i 1    21.0 .1   33  1     3
s
// SIGNAL(L,R)NOISE(L,R)
//    p1      p2      p3      p4      p5      p6
//inst strt dur  amp ifunc panfunc
i 2    4.0  20.0 80  3
i 2    4.0  20.0 80  2
i 1    8.0  .1   70  1     3
i 1    8.0  .1   70  1     2
i 1    8.5  .1   60  1     3
i 1    8.5  .1   60  1     2
i 1    9.0  .1   57  1     3
i 1    9.0  .1   57  1     2
i 1    9.5  .1   54  1     3
i 1    9.5  .1   54  1     2
i 1    10.0 .1   51  1     3
i 1    10.0 .1   51  1     2
i 1    10.5 .1   48  1     3
i 1    10.5 .1   48  1     2
i 1    11.0 .1   45  1     3
i 1    11.0 .1   45  1     2
i 1    11.5 .1   42  1     3
i 1    11.5 .1   42  1     2
i 1    12.0 .1   39  1     3
i 1    12.0 .1   39  1     2
i 1    12.5 .1   36  1     3
i 1    12.5 .1   36  1     2
i 1    13.0 .1   33  1     3
i 1    13.0 .1   33  1     2
i 1    16.0 .1   70  1     3
i 1    16.0 .1   70  1     2
i 1    16.5 .1   60  1     3
i 1    16.5 .1   60  1     2
i 1    17.0 .1   57  1     3
i 1    17.0 .1   57  1     2
i 1    17.5 .1   54  1     3
i 1    17.5 .1   54  1     2
i 1    18.0 .1   51  1     3
i 1    18.0 .1   51  1     2
i 1    18.5 .1   48  1     3
i 1    18.5 .1   48  1     2
i 1    19.0 .1   45  1     3
i 1    19.0 .1   45  1     2
i 1    19.5 .1   42  1     3
i 1    19.5 .1   42  1     2
i 1    20.0 .1   39  1     3
i 1    20.0 .1   39  1     2
i 1    20.5 .1   36  1     3
i 1    20.5 .1   36  1     2
i 1    21.0 .1   33  1     3
i 1    21.0 .1   33  1     2
s
// SIGNAL(L)SIGNAL(R)NOISE(L,R)
//    p1      p2      p3      p4      p5      p6
//inst strt dur  amp ifunc panfunc
i 2    4.0  20.0 80  3
i 2    4.0  20.0 80  2
i 1    8.0  .1   70  1     3
i 1    8.0  .1   70  4     2
i 1    8.5  .1   60  1     3
i 1    8.5  .1   60  4     2
i 1    9.0  .1   57  1     3
i 1    9.0  .1   57  4     2
i 1    9.5  .1   54  1     3
i 1    9.5  .1   54  4     2
i 1    10.0 .1   51  1     3
i 1    10.0 .1   51  4     2
i 1    10.5 .1   48  1     3
i 1    10.5 .1   48  4     2
i 1    11.0 .1   45  1     3
i 1    11.0 .1   45  4     2
i 1    11.5 .1   42  1     3
i 1    11.5 .1   42  4     2
i 1    12.0 .1   39  1     3
i 1    12.0 .1   39  4     2
i 1    12.5 .1   36  1     3
i 1    12.5 .1   36  4     2
i 1    13.0 .1   33  1     3
i 1    13.0 .1   33  4     2
i 1    16.0 .1   70  1     3
i 1    16.0 .1   70  4     2
i 1    16.5 .1   60  1     3
i 1    16.5 .1   60  4     2
i 1    17.0 .1   57  1     3
i 1    17.0 .1   57  4     2
i 1    17.5 .1   54  1     3
i 1    17.5 .1   54  4     2
i 1    18.0 .1   51  1     3
i 1    18.0 .1   51  4     2
i 1    18.5 .1   48  1     3
i 1    18.5 .1   48  4     2
i 1    19.0 .1   45  1     3
i 1    19.0 .1   45  4     2
i 1    19.5 .1   42  1     3
i 1    19.5 .1   42  4     2
i 1    20.0 .1   39  1     3
i 1    20.0 .1   39  4     2
i 1    20.5 .1   36  1     3
i 1    20.5 .1   36  4     2
i 1    21.0 .1   33  1     3
i 1    21.0 .1   33  4     2
e
</CsScore>
</CsoundSynthesizer>
