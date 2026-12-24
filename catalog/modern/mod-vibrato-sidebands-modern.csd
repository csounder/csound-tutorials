<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-vibrato-sidebands-modern.csd: From Vibrato to Sidebands
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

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
  if trig == 1 then

  endif
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
