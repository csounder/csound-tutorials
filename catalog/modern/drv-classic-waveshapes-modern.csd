<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-classic-waveshapes-modern.csd: The Classic Waveforms
// Reginald Bain. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine wave, f0
Tab2@global:i = ftgen(2, 0, 16384, 10, 0, 1)  // Sine wave, 2f0
Tab3@global:i = ftgen(3, 0, 16384, 10, 0, 0, 1)  // Sine wave, 3f0
Tab4@global:i = ftgen(4, 0, 16384, 10, 0, 0, 0, 1)  // Sine wave, 4f0
Tab5@global:i = ftgen(5, 0, 16384, 10, 0, 0, 0, 0, 1)  // Sine wave, 5f0
Tab6@global:i = ftgen(6, 0, 16384, 10, 1, 1, 1, 1, 1)  // Complex tone: f0, 2f0, 3f0, 4f0, 5f0
Tab7@global:i = ftgen(7, 0, 16384, 10, 0, 1, 1, 1, 1)  // Complex tone, fundamental missing:
Tab11@global:i = ftgen(11, 0, 16384, 9, 100, 1, 0)  // Sine wave, f0
Tab12@global:i = ftgen(12, 0, 16384, 9, 201, 1, 0)  // Sine wave, 2.01f0
Tab13@global:i = ftgen(13, 0, 16384, 9, 295, 1, 0)  // Sine wave, 2.95f0
Tab14@global:i = ftgen(14, 0, 16384, 9, 402, 1, 0)  // Sine wave, 4.02f0
Tab15@global:i = ftgen(15, 0, 16384, 9, 495, 1, 0)  // Sine wave, 4.95f0
Tab16@global:i = ftgen(16, 0, 16384, 9, 100, 1, 0, 201, 1, 0, 295, 1, 0, 402, 1, 0, 495, 1, 0)  // Complex tone:
Tab21@global:i = ftgen(21, 0, 16384, 9, 100, 1, 0)  // Sine wave, f0
Tab22@global:i = ftgen(22, 0, 16384, 9, 230, 1, 0)  // Sine wave, 2.3f0
Tab23@global:i = ftgen(23, 0, 16384, 9, 260, 1, 0)  // Sine wave, 2.6f0
Tab24@global:i = ftgen(24, 0, 16384, 9, 440, 1, 0)  // Sine wave, 4.4f0
Tab25@global:i = ftgen(25, 0, 16384, 9, 470, 1, 0)  // Sine wave, 4.7f0
Tab26@global:i = ftgen(26, 0, 16384, 9, 100, 1, 0, 230, 1, 0, 260, 1, 0, 440, 1, 0, 470, 1, 0)  // Complex tone:
Tab30@global:i = ftgen(30, 0, 16384, 10, 1)  // Sine wave
Tab31@global:i = ftgen(31, 0, 16384, 10, 1, .5, .333333, .25, .2, .166667, .142857, .125, .111111, .1, .090909, .083333, .076923)  // Band-limited sawtooth wave
Tab32@global:i = ftgen(32, 0, 16384, 7, 1, 16385, -1)  // Ideal sawtooth wave
Tab33@global:i = ftgen(33, 0, 16384, 10, 1, 0, .333333, 0, .2, 0, .142857, 0, .111111, 0, .090909, 0, .076923)  // Band-limited square wave
Tab34@global:i = ftgen(34, 0, 16384, 7, 1, 8192, 1, 0, -1, 8192, -1)  // Ideal square wave
Tab35@global:i = ftgen(35, 0, 16384, 10, 1, 0, .111111, 0, .04, 0, .020408, 0, .012345, 0, .008264, 0, .005917)  // Band-limited triangle wave
Tab36@global:i = ftgen(36, 0, 16384, 7, 0, 4096, 1, 8192, -1, 4097, 0)  // Ideal triangle wave
Tab37@global:i = ftgen(37, 0, 16384, 10, 1, .5, .333333, 0, .25, .2, 0, .142857, .125, 0, .1, .090909, 0)  // Band-limited pulse with 1:3 duty cycle
Tab38@global:i = ftgen(38, 0, 16384, 7, 1, 5462, 1, 0, -1, 10923, -1)  // Ideal pulse with with 1:3 duty cycle
Tab50@global:i = ftgen(50, 0, 16384, 10, 0, .8, .5, 0, .3, 0, 0, .2, 0, 0, 0, 0, .1)
Tab51@global:i = ftgen(51, 0, 16384, 10, 1.3, .8, .5, 0, .3, 0, 0, .2, 0, 0, 0, 0, .1, 0, 0, 0, 0, 0, 0, 0, .1)
Tab60@global:i = ftgen(60, 0, 16384, 9, 130, .89, 0, 210, .55, 0, 340, .34, 0, 550, .21, 0, 890, .13, 0, 1440, .05, 0, 233, .05, 0)
Tab61@global:i = ftgen(61, 0, 16384, 9, 110, 1, 0, 180, .89, 0, 290, .55, 0, 470, .34, 0, 760, .21, 0, 1230, .13, 0, 1990, .08, 0)
Tab90@global:i = ftgen(90, 0, 1025, 7, 0, 128, 1, 128, .8, 256, .6, 256, .6, 257, 0)  // Linear envelope
Tab91@global:i = ftgen(91, 0, 1025, 7, 0, 128, 1, 128, .8, 256, .5, 384, .3, 129, 0)  // Linear envelope with Fibonacci relationships
Tab92@global:i = ftgen(92, 0, 1025, 7, 0, 128, 1, 128, .7, 256, .4, 384, .3, 129, 0)  // Linear envelope with Lucas relationships

// Beginners Classic Waveshapes and Spectra Demo
// by Reginald Bain April 2002

// Instrument for complex tones with harmonic partial relationships

instr 1

  dur:i = p3                           // Duration
  amp:i = p4                           // Amplitude
  fqc:i = cpspch(p5)                   // Convert pitch to frequency
  itable:i = p6                        // Waveform f-table number
  ienv:i = p7                          // Envelope shape number

  sig:a = oscili:a(amp, fqc, itable)

  kenv:k = oscili:k(1, 1 / dur, ienv)  // Generate the envelope
  outs sig * kenv, sig * kenv          // Shape the signal with the envelope before output

endin

// Instrument for nearly harmonic and inharmonic complex tones

instr 2

  dur:i = p3                           // Duration
  amp:i = p4                           // Amplitude
  fqc:i = cpspch(p5)                   // Frequency in Hz.
  itable:i = p6                        // Waveform f-table number
  ienv:i = p7                          // Envelope shape number

  sig:a = oscili:a(amp, fqc * 0.01, itable) // Scale ifqc to work with GEN09 partial specification

  kenv:k = oscili:k(1, 1 / dur, ienv)  // Generate the envelope
  outs sig * kenv, sig * kenv          // Shape the signal with the envelope before output

endin
</CsInstruments>
<CsScore>
// Beginners Classic Waveshapes and Spectra Demo
// by Reginald Bain April 2002

// Harmonic partial relationships

// 2f0, 3f0, 4f0, 5f0

// Nearly harmonic partial relationships

// f0, 2.01f0, 2.95f0, 4.02f0, 4.95f0
// Inharmonic partial relationships

// f0, 2.3f0, 2.6f0, 4.4f0, 4.7f0

// Classic waveforms: sine, sawtooth, square, triangle, and pulse with 1:3 duty cycle

//  c o m p l e x  t o n e s  d e r i v e d  f r o m  t h e  f i b o n a c c i  &  l u c a s  s e q u e n c e 

// Harmonic partial relationships and relative amplitudes dervied from the Fibonacci sequence

//  Partial No.  1    2   3   4  5   6  7  8   9  10  11 12  13  14  15  6  17  18  19  20  21

// Inarmonic partial relationships and relative amplitudes dervied from the Fibonacci sequence

//  Fibonacci Partials 1.3        2.1        3.4        5.5        8.9        14.4        23.3

// Inarmonic partial relationships and relative amplitudes dervied from the Lucas sequence

//  Lucas Partials     1.1      1.8        2.9        4.7        7.6        12.3        19.9

//  A M P L I T U D E  E N V E L O P E S 

// Complex tone with harmonic partial relationships
//  Sta Dur Amp  Pitch Table Env
i 1 0   1   .854 8.09  1     90  // f0, f0 = 440 Hz.
i 1 +   .   .854 8.09  2     90  // 2f0
i 1 +   .   .854 8.09  3     90  // 3f0
i 1 +   .   .854 8.09  4     90  // 4f0
i 1 +   .   .854 8.09  5     90  // 5f0
i 1 +   4   .854 8.09  6     90  // f0, 2f0, 3f0, 4f0, 5f0
i 1 +   4   .854 8.09  6     90  // 2f0, 3f0, 4f0, 5f0 (fundamental missing)
s

// Complex tone with nearly harmonic partial relationships
//  Sta Dur Amp  Pitch Table Env
i 2 0   1   .854 8.09  11    90
i 2 +   .   .854 8.09  12    90
i 2 +   .   .854 8.09  13    90
i 2 +   .   .854 8.09  14    90
i 2 +   .   .854 8.09  15    90
i 2 +   4   .854 8.09  16    90
s

// Complex tone with inharmonic partial relationships
//  Sta Dur Amp  Pitch Table Env
i 2 0   1   .854 8.09  21    90
i 2 +   .   .854 8.09  22    90
i 2 +   .   .854 8.09  23    90
i 2 +   .   .854 8.09  24    90
i 2 +   .   .854 8.09  25    90
i 2 +   4   .854 8.09  26    90
s

// Classic waveforms: sine, sawtooth, square, triangle, and pulse with 1:3 duty cycle (DC)
//  Sta Dur Amp  Pitch Table Env
i 1 0   2   .854 8.09  1     90  // Sine wave
i 1 +   .   .854 8.09  31    90  // Band-limited sawtooth
i 1 +   .   .854 8.09  32    90  // Ideal sawtooth
i 1 +   .   .854 8.09  33    90  // Band-limited square (DC=1:2)
i 1 +   .   .854 8.09  34    90  // Ideal square (DC=1:2)
i 1 +   .   .854 8.09  35    90  // Band-limited triangle
i 1 +   .   .854 8.09  36    90  // Ideal triangle
i 1 +   .   .854 8.09  37    90  // Band-limited pulse (DC=1:3)
i 1 +   .   .854 8.09  38    90  // Ideal pulse (DC=1:3)
s

// Complex tone with harmonic partial relationships and ADDSR amplitude envelope derived from the Fibonacci sequence
//  Sta Dur Amp  Pitch Table Env
i 1 0   4   .854 8.09  50    91
i 1 +   .   .854 8.09  51    91
s

// Complex tone with inharmonic partial relationships and ADDSR amplitude envelope derived from the Fibonacci sequence
//  Sta Dur Amp  Pitch Table Env
i 2 0   4   .854 8.09  60    91
s

// Complex tone with inharmonic partial relationships and ADDSR amplitude envelope derived from the Lucas sequence
//  Sta Dur Amp  Pitch Table Env
i 2 0   4   .854 8.09  61    92
s
</CsScore>
</CsoundSynthesizer>
