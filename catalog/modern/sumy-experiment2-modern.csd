<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-experiment2-modern.csd: Left or Right?
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1, .5, 0, .2)  // SIMPLE TONE
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 512, 1)  // PANNED RIGHT
Tab3@global:i = ftgen(3, 0, 512, 7, 0, 512, 0)  // PANNED LEFT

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
// in the first example, 2 millisecond pulse (heard as a "click" is presented with an interaural
// time difference that cycles , so that the sound source of the click appears to move between left
// and right. this experiment will try to define the threshold of movement by varying the time difference
// with very small values. listener should wear headphones vs. using a speaker system.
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
</CsInstruments>
<CsScore>
// BINAURAL LATERIZATION

// INTERAURAL TIME DIFFERENCE
//    p1      p2        p3    p4        p5         p6        p7
//inst strt    dur  amp ifreq panfunc ifunc
i 1    1.0     .002 -5  2000  2       1
i 1    1.00020 .002 -5  2000  3       1
i 1    1.5     .002 -5  2000  2       1
i 1    1.5     .002 -5  2000  3       1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.0     .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 3 1
i 1 1.50020 .002 -5 2000 2 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.00009 .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 2 1
i 1 1.5     .002 -5 2000 3 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.0     .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 3 1
i 1 1.50009 .002 -5 2000 2 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.00008 .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 2 1
i 1 1.5     .002 -5 2000 3 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.0     .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 3 1
i 1 1.50008 .002 -5 2000 2 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.00006 .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 2 1
i 1 1.5     .002 -5 2000 3 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.0     .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 3 1
i 1 1.50006 .002 -5 2000 2 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.00004 .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 2 1
i 1 1.5     .002 -5 2000 3 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.0     .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 3 1
i 1 1.50004 .002 -5 2000 2 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.00003 .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 2 1
i 1 1.5     .002 -5 2000 3 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.0     .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 3 1
i 1 1.50003 .002 -5 2000 2 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.00002 .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 2 1
i 1 1.5     .002 -5 2000 3 1
s
i 1 1.0     .002 -5 2000 2 1
i 1 1.0     .002 -5 2000 3 1
i 1 1.5     .002 -5 2000 3 1
i 1 1.50002 .002 -5 2000 2 1
e
</CsScore>
</CsoundSynthesizer>
