<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-binauralbeats-modern.csd: Binaural Beats
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 512, 1)
Tab3@global:i = ftgen(3, 0, 512, 7, 0, 512, 0)

// binaural beats
// an important issue in the study of sound localization concerns the ear's ability to process
// phase differences in the ears. one way to study this phenomenon is to present two sinusoids of
// slightly different frequencies, one to each ear. at low frequencies the sound may appear to
// fluctuate or beat slowly at a rate equal to the frequency difference between the two tones.
// note that these "binaural beats" are quite unlike the physical beats that can be heard by a sin
// gle ear. there, the small difference in the two frequencies causes the physical stimulus to wax
// and wane in intensity; if this fluctuation is slow enough, it is experienced as a beating sensa
// tion. with binaural beats, however, the interaction between the two tones occurs because of
// some kind of interaction in the nervous system of the inputs from each ear.
// one might expect that these binaural beats would occur only at low frequencies, since at higher
// frequencies it is difficult to imagine that the nervous system can preserve the temporal struc
// ture of the waveform at each ear, a condition that must be met for their interaction to be notice
// able. this conjecture is supported by quantitative measurements (licklider, webster, and hedlun,
// 1950). they found that the best binaural beats  occured at frequency separations of about 30HZ near
// 400HZ and much smaller frequency separations at the higher frequencies. no binaural beats are evi
// dent above 1500HZ. tobias (1965) found that men appear to perceive binaural beats at higher fre
// quency than woman, but this needs more exploration.
// in this demonstration a 250HZ tone is presented to the right ear, while 251HZ tone is presented to
// the left ear.
// header

instr 1

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency
  // p6 = panning function for signal

  k1:k = linen:k(amp, 0.05, p3, 0.05)
  a1:a = oscili:a(k1, freq, 1)
  k2:k = oscili:k(1, p3, p6)
  kleft:k = sqrt(k2)
  kright:k = sqrt(1 - k2)
  aleft:a = a1 * kleft
  aright:a = a1 * kright
  outs aleft, aright
endin
</CsInstruments>
<CsScore>
// ALL RIGHT
// ALL LEFT

// BINAURAL BEATS
//    p1      p2      p3     p4      p5        p6
//inst strt dur  amp ifreq panfunc
i 1    1.0  30.0 -10 250   2
i 1    4.0  23.0 -10 251   3
e
</CsScore>
</CsoundSynthesizer>
