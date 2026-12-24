<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-random-notes-modern.csd: A Note Generator
// Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 65537, 10, 1)

// generate a melody with random note numbers
instr 2
  Low:i = p4                  // lowest note for random selection
  High:i = p5                 // highest note for random selection
  bpm:k = p6                  // tempo in beats per minute
  ktempo:k = bpm / 60         // tempo in ticks per second
  Trig:k = metro(ktempo)      // generate metronome pulse
  if Trig == 0 kgoto done
  Note:k = rnd31:k(1, 1)      // random note
  Note = int(Note * (High - Low)) + Low // scale and transpose to the desired range, skip the int() if you want microtonal intervals
  Dur:k = (1 / ktempo) * 0.9  // here, note duration is 90% of the time until the next note
  Amp:k = -15                 // amp in decibel
  instrNum:i = 31             // instrument to be triggered
  event "i", instrNum, 0, Dur, Amp, Note
done:
endin

// sine wave instrument
instr 31

  // input parameters
  iamp:i = ampdbfs(p4)        // amp in dB, relative to 0dbfs
  Note:i = p5                 // p5 used as "midi note number"
  cps:i = cpsmidinn(Note)     // get cps from midi note number

  // envelope
  Attack:i = 0.005
  Decay:i = 0.3
  Sustain:i = 0.3
  iRelease:i = 0.1
  amp:a = madsr:a(Attack, Decay, Sustain, iRelease)

  // audio generator
  a1:a = oscil3:a(amp * iamp, cps, gSine)

  outs a1 * 4.1, a1 * 4.1

endin
</CsInstruments>
<CsScore>
//  start dur low high bpm
i 2 0     8   60  72   160

e
</CsScore>
</CsoundSynthesizer>
