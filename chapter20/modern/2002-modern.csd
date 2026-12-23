<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2002-modern.csd: A Simple Oscillator with Four Waveforms
// R. Erik Spjut. From The Csound Book, chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 8192, 10, 1)  // one period of a sine wave
Sawtooth@global:i = ftgen(2, 0, 8192, 10, 1, 0.5, 0.333, 0.25, 0.2, 0.1667, 0.1429, 0.125, 0.111, 0.1)  // one period of an approximate sawtooth wave
Square@global:i   = ftgen(3, 0, 8192, 10, 1, 0, 0.333, 0, 0.2, 0, 0.1429, 0, 0.111, 0)  // one period of an approximate square wave
Triangle@global:i = ftgen(4, 0, 8192, 10, 1, 0, -0.111, 0, 0.04, 0, -0.0204, 0, 0.0123, 0, -0.0083, 0, 0.0059)  // one period of an approximate triangle wave

instr 2002                                   // simple 440 Hz oscillator
  outall(oscil:a(0.98, 440, p4))
endin
</CsInstruments>
<CsScore>
// SINE
//ins   strt  dur  wave
i 2002  0     5    1

// SAWTOOTH
//ins   strt  dur  wave
i 2002  6     5    2

// SQUARE
//ins   strt  dur  wave
i 2002  12    5    3

// TRIANGLE
//ins   strt  dur  wave
i 2002  18    5    4
</CsScore>
</CsoundSynthesizer>
