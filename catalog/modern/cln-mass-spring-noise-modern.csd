<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cln-mass-spring-noise-modern.csd: A Mass and a Spring, Shaken by Noise
// Hans Mikelson. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// Mass Spring Model
// Coded by Hans Mikelson April, 2000
// Mass Spring with Noise
instr 1
  dur:i = p3                       // Duration
  amp:i = p4                       // Amplitude
  iks:i = p5                       // Spring/Mass constant
  dmp:i = p6                       // Damping factor
  ih:i = p7                        // Diff eq step size

  axs:a init 0                     // Mass spring starts at zero
  vxs:a init 0                     // Not moving either

  dclck:k = linseg:k(0, 0.02, 1, dur - 0.04, 1, 0.02, 0) // Declick envelope

  arnd:a = rand:a(2, 0.5, 1)       // Generate noise

  aaxs:a = -iks * axs + (arnd - 1) // Update acceleration
  vxs = dmp * vxs + aaxs * ih      // Update velocity
  axs = axs + vxs * ih             // Update X location

  aout:a = axs * amp * dclck * 10  // Apply amp envelope and declick

  outs aout, aout                  // Output the sound
endin
</CsInstruments>
<CsScore>
// Waveguide Flute with Mass Spring Fipple
//  Sta Dur Amp  K/Mass Damp   Step
i 1 0   2   .732 90     .99999 .005
i 1 +   .   .    100    .      .
i 1 .   .   .    120    .      .
i 1 .   .   .    150    .      .
</CsScore>
</CsoundSynthesizer>
