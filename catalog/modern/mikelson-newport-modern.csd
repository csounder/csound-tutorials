<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-newport-modern.csd: Glides in Just Intonation
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 9, 1, 1, 0, 2.5, .5, 0, 3.5, .333, 0, 4.5, .25, 0, 5.5, .20)

// orchestra
zakinit 50, 50                                  // Initialize the zak system

// Sends out a ratio signal on the appropriate channel
instr 1

  ratio:k = p4                                  // Ratio
  ioutch:i = p5                                 // Output channel

  zkw ratio, ioutch                             // Write k-rate zak array

endin

// Instrument 2 reads it's pitch from instrument 1 zak channel
instr 2

  amp:i = p4                                    // Amplitude
  fqc:i = p5                                    // Base frequency
  irt:i = p6                                    // Initial ratio
  iinch:i = p7                                  // Input zak channel

  rt1:k = zkr(iinch)                            // Read the zak channel
  krt:k = port(rt1, 0.2, irt)                   // Portamento glide for .2 seconds

  outl:a = poscil:a(amp, fqc * krt * 1.002, 1)  // Run the oscillator
  outr:a = poscil:a(amp, fqc * krt * 0.998, 1)  // How about some stereo?

  outs outl, outr

endin
</CsInstruments>
<CsScore>
// SCORE

//inst start dur ratio  OutCh
i 1    0     8   1.125  1
i 1    0     8   1.875  2
i 1    0     8   1.5    3
i 1    8     8   1.2    1
i 1    8     8   1.7778 2
i 1    8     8   1.5    3
i 1    16    8   1.125  1
i 1    16    8   1.875  2
i 1    16    8   1.5    3

// Just turn on instr 2 and leave it on
// use instr 1 to change the ratios.
//inst start dur amp  freq InitRatio InCh
i 2    0     24  .305 220  1.125     1
i 2    0     24  .305 110  1.875     2
i 2    0     24  .305 110  1.5       3

e
</CsScore>
</CsoundSynthesizer>
