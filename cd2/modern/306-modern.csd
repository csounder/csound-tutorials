<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 306-modern.csd: A Pitch Bend of One Octave
// Michael Berry. From The Csound Book, CD-ROM chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 4096, 10, 1)  // sine wave
Triangle@global:i = ftgen(2, 0, 4096, 10, 1, 0, .111, 0, .04, 0, .02)  // triangle wave
Square@global:i   = ftgen(3, 0, 4096, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111)  // square wave
Saw@global:i      = ftgen(4, 0, 4096, 10, 1, .5, .333, .25, .2, .167, .143, .125, .111, .1)  // sawtooth wave
Steps@global:i    = ftgen(6, 0, 128, -17, 0, 1, 32, 2, 64, 3, 96, 4)  // chooses a waveform for each of the 128 values

instr 306
  inote:i = p4                                            // the key from the score, or...
  vel:i = p5
  midinoteonkey inote, vel                                // ...from a MIDI keyboard
  bend:k = linseg:k(0, p3 * 0.3, 0, p3 * 0.3, p6, p3 * 0.4, 0) // the wheel, from -1 to 1
  bend = int(bend * 64) / 64                              // it sends only 128 steps
  midipitchbend bend
  knote:k = cpsmidinn(inote + bend * 12)                  // up to 12 semitones
  cps:i = cpsmidinn(inote)
  iveloc:i = vel / 128 * 0.3
  ctl7:k init 100
  midicontrolchange 7, ctl7
  itab:i = table:i(vel, 6)
  anote:a = interp(knote, cps)                            // the corners of the steps become smooth
  env:k = linenr:k(1, 0.1, 1, 0.01)
  aout:a = oscil:a(iveloc * env, anote, itab)
  outall aout * ctl7 * 0.0078125
endin
</CsInstruments>
<CsScore>
// ONE OCTAVE UP AND BACK
//ins  strt  dur  key  vel  bend
i 306  0     3    60   60   1

// ONE OCTAVE DOWN AND BACK
//ins  strt  dur  key  vel  bend
i 306  4     3    60   60   -1

// A FIFTH BENDS BY SEVEN SEMITONES
//ins  strt  dur  key  vel  bend
i 306  8     4    55   110  .59
i 306  8     4    62   110  .59
</CsScore>
</CsoundSynthesizer>
