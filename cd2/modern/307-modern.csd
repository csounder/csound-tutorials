<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 307-modern.csd: A Sub-Oscillator and a Filter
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

instr 307
  inote:i = p4                                            // the key from the score, or...
  vel:i = p5
  midinoteonkey inote, vel                                // ...from a MIDI keyboard
  bend:k init 0
  midipitchbend bend
  knote:k = cpsmidinn(inote + bend)
  iveloc:i = vel / 128 * 0.3
  ctl7:k init 127
  midicontrolchange 7, ctl7
  itab:i = table:i(vel, 6)
  env:k = linenr:k(1, 1, 2, 0.01)
  ctl16:k = line:k(p6, p3, p7)                            // controller 16, the filter
  midicontrolchange 16, ctl16
  kfilt:k = 200 + ctl16 / 127 * 2000                      // from 200 to 2200 HZ
  aout:a = oscil:a(iveloc * env, knote, itab)
  env2:k = linenr:k(1, (128 - vel) * 0.03125, 0.5, 0.01)  // a hard stroke has a fast attack
  out2:a = oscil:a(iveloc * env2 * 0.5, knote * 0.5, itab)
  afilt:a = tone(aout + out2, kfilt)
  outall afilt * ctl7 * 0.0078125 * 0.7
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  key  vel  filt1  filt2
i 307  0     3    48   120  0      127
i 307  0     3    55   120  0      127
i 307  4     5    48   70   127    0
i 307  4     5    60   70   127    0
i 307  10    4    43   110  20     100
i 307  10    4    58   110  20     100
i 307  10    4    65   110  20     100
</CsScore>
</CsoundSynthesizer>
