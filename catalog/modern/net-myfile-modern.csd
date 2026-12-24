<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-myfile-modern.csd: Oscillator, Envelope, ADSR
// The Csound Magazine. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine

instr 1                            // Instrument 1 begins here
  aout:a = oscil:a(0.854, 440, 1)  // An oscillator
  outs aout, aout                  // Output the results to a stereo sound file
endin                              // Instrument 1 ends here

instr 2                            // Instrument 2 begins here
  amp:i = p4                       // Amplitude
  fqc:i = p5                       // Frequency
  tabl1:i = p6                     // Waveform Table
  aout:a = oscil:a(amp, fqc, tabl1) // An oscillator
  outs aout, aout                  // Output the results to a stereo sound file
endin                              // Instrument 2 ends here

instr 3                            // Instrument 1 begins here
  dur:i = p3                       // Duration
  iamp:i = p4                      // Amplitude
  fqc:i = cpspch(p5)               // Frequency
  tabl1:i = p6                     // Waveform

  // attack decay sustain release envelope

  kamp:k = linseg:k(0, 0.1, 1, 0.2, 0.8, p3 - 0.5, 0.8, 0.2, 0)
  aout:a = oscil:a(iamp, fqc, tabl1) // An oscillator
  outs aout * kamp, aout * kamp    // Output the results to a stereo sound file
endin                              // Instrument 3 ends here
</CsInstruments>
<CsScore>
// SCORE

// Table# Start TableSize TableGenerator Parameter  Comment

// Instrument# Start Duration
i 1 0 1

// Instrument#(p1) Start(p2) Duration(p3) Amplitude(p4) Frequency(p5) Table(p6)
i 2 1 1 .854 440 1

//Instr Sta Dur Amp  Freq Table
i 2     2   1   .171 330  1
i 2     3   1   .342 440  1
i 2     4   1   .513 600  1
i 2     5   1   .684 660  1

//Instr Sta Dur Amp  Freq Table
i 3     6   1   .684 8.00 1
i 3     +   .   .598 8.02 .
i 3     .   .   .513 8.04 .
i 3     .   .   .684 8.05 .
</CsScore>
</CsoundSynthesizer>
