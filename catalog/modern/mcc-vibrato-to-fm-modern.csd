<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-vibrato-to-fm-modern.csd: From Vibrato to Sidebands
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                    // Play Example
// min | max | step | type | width | height | x  | y
gVibratoDepth@global:k init 0             // Vibrato Depth, 0 to 2000
gVibratoFreq@global:k init 0              // Vibrato Rate (Hz.), 0 to 2000

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 129, 10, 1)  // a sine wave (interpolating oscillator opcodes are used therefore a small table size (+1) can be used)
instr 1
  freq:i = 300                            // frequency of the carrier
  // vibrato depth - gradually increases - when vibrato frequency is high (more than about 15 Hz), increases in vibrato depth are perceived as increases in the strength and numbers of the side bands, i.e. spectral richness/brightness of the timbre
  VibratoDepth:k = expseg:k(0.001, (4), 30, (8), 1000, (25), 1000, (8), 3000)
  // vibrato frequency - gradually builds, eventually we are no longer able to perceive the pitch fluctuations but instead hear 'side bands'
  VibratoFreq:k = expseg:k(2, (9), 7, (8), 350, (20), 1000, (8), 1000)
  // the modulator waveform is created
  aVibrato:a = oscili:a(VibratoDepth, VibratoFreq, gsine)
  // THE AUDIO OUTPUT OF THE MODULATOR WAVEFORM (aModulator) IS ADDED TO THE FREQUENCY OF THE CARRIER WAVEFORM
  Signal:a = oscili:a(0.2, freq + aVibrato, gsine)
  outs Signal * 4.3, Signal * 4.3
  trig:k = metro(10)                      // create a repeating trigger signal

endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
