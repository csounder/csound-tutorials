<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 304-modern.csd: A Volume Control and a Choice of Waveforms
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

instr 304
  note:i = p4                  // the key from the score, or...
  vel:i = p5
  midinoteonkey note, vel      // ...from a MIDI keyboard
  cps:i = cpsmidinn(note)
  iveloc:i = vel / 128 * 0.3
  ctl7:k = line:k(p6, p3, p7)  // controller 7, the volume
  midicontrolchange 7, ctl7
  ctl16:i = p8                 // controller 16, the waveform
  midicontrolchange 16, ctl16
  itab:i = table:i(ctl16, 6)
  aout:a = oscil:a(iveloc, cps, itab)
  outall aout * ctl7 * 0.0078125
endin
</CsInstruments>
<CsScore>
// CONTROLLER 16 MOVES UP
//ins  strt  dur  key  vel  vol1  vol2  wave
i 304  0     .8   60   110  127   127   0
i 304  0.9   .8   60   110  127   127   40
i 304  1.8   .8   60   110  127   127   70
i 304  2.7   .8   60   110  127   127   127

// CONTROLLER 7 MOVES DURING THE NOTE
//ins  strt  dur  key  vel  vol1  vol2  wave
i 304  3.6   .8   55   110  0     127   127
i 304  4.5   .8   55   110  127   20    70
</CsScore>
</CsoundSynthesizer>
