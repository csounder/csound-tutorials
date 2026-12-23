<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-binaurlaterization-modern.csd: Time and Loudness between the Ears
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1, .5, 0, .2)  // SIMPLE TONE
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 512, 1)  // PANNED RIGHT
Tab3@global:i = ftgen(3, 0, 512, 7, 0, 512, 0)  // PANNED LEFT
Tab4@global:i = ftgen(4, 0, 512, 10, 1, 0, .2)  // SIMPLE TONE B
Tab5@global:i = ftgen(5, 0, 512, 9, 1, 1, 45, 2, 0, 45, 3, .2, 45)  // SIMPLE TONE B 45 DEGREE SHIFT
Tab6@global:i = ftgen(6, 0, 512, 10, 1)  // SINE WAVE

// binaural laterization
// the most important benefit we derive from binaural hearing is the sense of localiztion of the sound
// source. although some degree of localization is possible in monoaural listening, binaural listening
// greatly enhances our ability to sense the direction of the sound source.
// although localization also includes up-down and front and back discrimination, most attention is fo
// cused on side to side discrimination or "laterization". when we listen with headphones , we lose
// front-back information, so that laterization becomes exagerated; the image of the sound source ap
// pears to switch from one side of the head to the other by moving 'through the head', or the sound
// source apperas to be 'in the head'.
// lord raliegh (1907) was one of the first to recognize the importance of time and intensity cues at
// low frequency and high frequency, respectively. low-frequency sounds are lateralized mainly on the
// basis of interaural time difference, whereas high-frequency sounds are localized mainly on the basis
// of interaural intensity differences.
// in the first example, tones of 500HZ and then 2000HZ are heard with alternating interaural phases of
// plus and minus 45 degrees. at 500HZ, the image switches from side to side as the phase changes. at
// 2000HZ, on the other hand, no such movement is perceived without headphones. (the interaural time
// difference varies from delta(t) = delta(alpha)/2pif = 250 to -250 microseconds in the first case, but only 62.5 to
// only 62.5 to -62.5 microseconds at 2000HZ).
// in the second example, a 2 millisecond pulse (heard as a "click" is presented with an interaural
// time difference that cycles, so that the sound source of the click appears to move between left
// and right.
// the third example uses tones of 250 and 4000HZ to illustrate the effects of interaural intensity
// difference at low and high frequency. the interaural intensity changes (in 1.25s) from 32db to -32db.
// in the both cases, the image moves from side to side. although the auditory system processes inter
// aural intensity cues at both low and high frequency, the head does not cast much of an acoustic
// shadow at low frequency ( due to diffraction), and hence there is little intensity difference even
// when the source is located to one side of the head.
// header

instr 1

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency
  func:i = p7          // p6 = panning function for signal
  dur:i = p3           // p7 = function

  k1:k = linen:k(amp, 0, p3, 0)
  a1:a = oscili:a(k1, freq, func)
  k2:k = oscili:k(1, p3, p6)
  kleft:k = sqrt(k2)
  kright:k = sqrt(1 - k2)
  aleft:a = a1 * kleft
  aright:a = a1 * kright
  outs aleft, aright
endin

instr 2

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency
  func:i = p7          // p6 = panning function for signal
  dur:i = p3           // p7 = function

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  a1:a = oscili:a(k1, freq, func)
  k2:k = oscili:k(1, p3, p6)
  kleft:k = sqrt(k2)
  kright:k = sqrt(1 - k2)
  aleft:a = a1 * kleft
  aright:a = a1 * kright
  outs aleft, aright
endin

instr 3

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency
  func:i = p7          // p6 = panning function for signal
  dur:i = p3           // p7 = function

  k1:k = linen:k(amp, 0.02, p3, 0.02)
  a1:a = oscili:a(k1, freq, func)
  k2:k = oscili:k(1, p3, p6)
  kleft:k = sqrt(k2)
  kright:k = sqrt(1 - k2)
  aleft:a = a1 * kleft
  aright:a = a1 * kright
  outs aleft, aright
endin

instr 4

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency
  func:i = p7          // p6 = panning function for signal
  dur:i = p3           // p7 = function

  k1:k = expseg:k((amp / 2.8125), dur / 10, amp, dur / 10, (amp / 2.81285), dur / 10, amp, dur / 10, (amp / 2.8125), dur / 10, amp, dur / 10, (amp / 2.8125), dur / 10, amp, dur / 10, (amp / 2.8125), dur / 10, amp, dur / 10, (amp / 2.8125))
  a1:a = oscili:a(k1, freq, func)
  k2:k = oscili:k(1, p3, p6)
  kleft:k = sqrt(k2)
  kright:k = sqrt(1 - k2)
  aleft:a = a1 * kleft
  aright:a = a1 * kright
  outs aleft, aright
endin

instr 5

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency
  func:i = p7          // p6 = panning function for signal
  dur:i = p3           // p7 = function

  k1:k = expseg:k(amp, dur / 10, (amp / 2.81285), dur / 10, amp, dur / 10, (amp / 2.81285), dur / 10, amp, dur / 10, (amp / 2.81285), dur / 10, amp, dur / 10, (amp / 2.81285), dur / 10, amp, dur / 10, (amp / 2.81285), dur / 10, amp)
  a1:a = oscili:a(k1, freq, func)
  k2:k = oscili:k(1, p3, p6)
  kleft:k = sqrt(k2)
  kright:k = sqrt(1 - k2)
  aleft:a = a1 * kleft
  aright:a = a1 * kright
  outs aleft, aright
endin
</CsInstruments>
<CsScore>
// BINAURAL LATERIZATION

// INTERAURAL PHASE DIFFERENCE
//    p1      p2      p3    p4     p5       p6         p7
//inst strt dur amp ifreq panfunc ifunc
i 2    1.0  1.0 -20 500   2       4
i 2    1.0  1.0 -20 500   3       5
i 2    2.1  1.0 -20 500   2       5
i 2    2.1  1.0 -20 500   3       4
i 2    3.2  1.0 -20 500   2       4
i 2    3.2  1.0 -20 500   3       5
i 2    4.3  1.0 -20 500   2       5
i 2    4.3  1.0 -20 500   3       4
i 2    5.4  1.0 -20 500   2       4
i 2    5.4  1.0 -20 500   3       5
i 2    6.5  1.0 -20 500   2       5
i 2    6.5  1.0 -20 500   3       4
i 2    7.6  1.0 -20 500   2       4
i 2    7.6  1.0 -20 500   3       5
i 2    8.7  1.0 -20 500   2       5
i 2    8.7  1.0 -20 500   3       4
s
i 2 1.0 1.0 -20 2000 2 4
i 2 1.0 1.0 -20 2000 3 5
i 2 2.1 1.0 -20 2000 2 5
i 2 2.1 1.0 -20 2000 3 4
i 2 3.2 1.0 -20 2000 2 4
i 2 3.2 1.0 -20 2000 3 5
i 2 4.3 1.0 -20 2000 2 5
i 2 4.3 1.0 -20 2000 3 4
i 2 5.4 1.0 -20 2000 2 4
i 2 5.4 1.0 -20 2000 3 5
i 2 6.5 1.0 -20 2000 2 5
i 2 6.5 1.0 -20 2000 3 4
i 2 7.6 1.0 -20 2000 2 4
i 2 7.6 1.0 -20 2000 3 5
i 2 8.7 1.0 -20 2000 2 5
i 2 8.7 1.0 -20 2000 3 4
s
// INTERAURAL TIME DIFFERENCE
//    p1      p2        p3    p4        p5         p6        p7
//inst strt     dur  amp ifreq panfunc ifunc
i 1    1.0      .002 -5  2000  2       1
i 1    1.001    .002 -5  2000  3       1
i 1    1.5      .002 -5  2000  2       1
i 1    1.5007   .002 -5  2000  3       1
i 1    2.0      .002 -5  2000  2       1
i 1    2.00055  .002 -5  2000  3       1
i 1    2.5      .002 -5  2000  2       1
i 1    2.5      .002 -5  2000  3       1
i 1    3.0      .002 -5  2000  3       1
i 1    3.00055  .002 -5  2000  2       1
i 1    3.5      .002 -5  2000  3       1
i 1    3.5007   .002 -5  2000  2       1
i 1    4.0      .002 -5  2000  3       1
i 1    4.001    .002 -5  2000  2       1
i 1    4.5      .002 -5  2000  3       1
i 1    4.5007   .002 -5  2000  2       1
i 1    5.0      .002 -5  2000  3       1
i 1    5.00055  .002 -5  2000  2       1
i 1    5.5      .002 -5  2000  3       1
i 1    5.5      .002 -5  2000  2       1
i 1    6.0      .002 -5  2000  2       1
i 1    6.00055  .002 -5  2000  3       1
i 1    6.5      .002 -5  2000  2       1
i 1    6.5007   .002 -5  2000  3       1
i 1    7.0      .002 -5  2000  2       1
i 1    7.001    .002 -5  2000  3       1
i 1    7.5      .002 -5  2000  2       1
i 1    7.5007   .002 -5  2000  3       1
i 1    8.0      .002 -5  2000  2       1
i 1    8.00055  .002 -5  2000  3       1
i 1    8.5      .002 -5  2000  2       1
i 1    8.5      .002 -5  2000  3       1
i 1    9.0      .002 -5  2000  3       1
i 1    9.00055  .002 -5  2000  2       1
i 1    9.5      .002 -5  2000  3       1
i 1    9.5007   .002 -5  2000  2       1
i 1    10.0     .002 -5  2000  3       1
i 1    10.001   .002 -5  2000  2       1
i 1    10.5     .002 -5  2000  3       1
i 1    10.5007  .002 -5  2000  2       1
i 1    11.0     .002 -5  2000  3       1
i 1    11.0055  .002 -5  2000  2       1
i 1    11.5     .002 -5  2000  3       1
i 1    11.5     .002 -5  2000  2       1
i 1    12.0     .002 -5  2000  2       1
i 1    12.00055 .002 -5  2000  3       1
i 1    12.5     .002 -5  2000  2       1
i 1    12.5007  .002 -5  2000  3       1
i 1    13.0     .002 -5  2000  2       1
i 1    13.001   .002 -5  2000  3       1
i 1    13.5     .002 -5  2000  2       1
i 1    13.5007  .002 -5  2000  3       1
i 1    14.0     .002 -5  2000  2       1
i 1    14.00055 .002 -5  2000  3       1
i 1    14.5     .002 -5  2000  2       1
i 1    14.5     .002 -5  2000  3       1
s
// INTERAURAL INTENSITY DIFFERENCE

t 0 30

//    p1      p2      p3    p4     p5       p6         p7
//inst strt dur   amp ifreq panfunc ifunc
i 4    1.0  12.50 -26 250   2       6
i 5    1.0  12.50 -26 250   3       6
s
t 0 30
i 4 1.0 12.50 -26 4000 2 6
i 5 1.0 12.50 -26 4000 3 6
e
</CsScore>
</CsoundSynthesizer>
