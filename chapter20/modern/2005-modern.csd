<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2005-modern.csd: Aliasing
// R. Erik Spjut. From The Csound Book, chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 8192, 10, 1)  // sine
Square@global:i   = ftgen(2, 0, 8192, 10, 1000, 0, 333, 0, 200, 0, 143, 0, 111, 0, 91, 0, 77, 0, 67, 0, 59, 0, 53, 0)  // square wave, 10 partials
Sawtooth@global:i = ftgen(3, 0, 8192, 10, 1000, 500, 333, 250, 200, 167, 143, 125, 111, 100, 91, 83, 77, 71, 67, 63, 59, 56, 53, 50)  // sawtooth wave, 20 partials
Pulse@global:i    = ftgen(4, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // like an impulse: 20 equal partials

instr 2005                                   // aliasing
  env:a = linseg(0, 0.01, 0.6, p3 - 0.02, 0.6, 0.01, 0, 1, 0)
  freq:a = expon(20, p3, 176400)             // from 20 Hz to four times the sampling rate
  outall(oscil(env, freq, p4))
endin
</CsInstruments>
<CsScore>
// SINE
//ins   strt  dur  wave
i 2005  0     20   1

// SQUARE
//ins   strt  dur  wave
i 2005  21    20   2

// SAWTOOTH
//ins   strt  dur  wave
i 2005  42    20   3

// IMPULSE-LIKE
//ins   strt  dur  wave
i 2005  63    20   4
</CsScore>
</CsoundSynthesizer>
