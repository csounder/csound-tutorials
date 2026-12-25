<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-grainy-noise-modern.csd: Grainy Noise
// Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// Grainy Noise
// Hans Mikelson November 2011

// Noise
instr 51

  dur:i = p3             // Duration
  iamp:i = p4            // Amplitude
  fqc:i = cpspch(p5)     // Pitch to frequency
  panr:i = sqrt(p6)      // Pan right
  panl:i = sqrt(1 - p6)  // Pan left
  gnexp:i = p7           // Gain Exponent
  pregn:i = p8           // Pre Gain
  pstgn:i = p9           // Post Gain

  kamp:k = linseg:k(0, dur * 0.3, 1, dur * 0.4, 1, dur * 0.3, 0)
  anz:a = noise(1, 0)    // Make some noise
  nz2:a = tanh((anz * 1.27)^gnexp) * pstgn

  outs nz2 * panl * kamp * iamp, nz2 * iamp * panr * kamp // Amplify and output

endin
</CsInstruments>
<CsScore>
// Wind Noise
// by Hans Mikelson November, 2011

// Grainy NOise
//  Sta Dur Amp   Pitch Pan GainExp Pre Gain Post Gain
i 51 0.00  30 .305  8.00 0.5 1000 1.3  30
i 51 0.00  30 -.305 8.00 0.5 1000 1.3  30
i 51 6.80  24 .305  8.00 1.0 100  1.27 2
i 51 7.20  26 .305  8.00 0.0 100  1.27 2
i 51 12.00 10 .305  8.00 0.5 1    1    1
i 1  0     10
</CsScore>
</CsoundSynthesizer>
