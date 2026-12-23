<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 305-modern.csd: Velocity Switching and a Release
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

instr 305
  inote:i = p4                       // the key from the score, or...
  vel:i = p5
  midinoteonkey inote, vel           // ...from a MIDI keyboard
  bend:k init 0
  midipitchbend bend
  knote:k = cpsmidinn(inote + bend)  // THE SAME AS cpsmidib
  iveloc:i = vel / 128 * 0.3
  ctl7:k init 100
  midicontrolchange 7, ctl7
  itab:i = table:i(vel, 6)           // the velocity chooses the waveform
  env:k = linenr:k(1, 1, 2, 0.01)
  aout:a = oscil:a(iveloc * env, knote, itab)
  outall aout * ctl7 * 0.0078125
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  key  vel
i 305  0     2    60   30
i 305  2.2   2    64   60
i 305  4.4   2    67   90
i 305  6.6   2    72   120
</CsScore>
</CsoundSynthesizer>
