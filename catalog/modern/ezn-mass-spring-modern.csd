<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-mass-spring-modern.csd: A Mass on a Spring, Driven by an Oscillator
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// Runge-Kutta Mass Spring Stimulated by an oscillator
// Coded by Hans Mikelson April, 2000

// Mass Spring with Oscil (RK)
instr 4
  setksmps 1

  dur:i = p3                     // Duration
  amp:i = p4 * 4                 // Amplitude
  iks:i = p5                     // Spring/Mass constant
  dmp:i = p6                     // Damping factor
  ih:i = p7                      // Diff eq step size
  panl:i = sqrt(p8)              // Pan left
  panr:i = sqrt(1 - p8)          // Pan right
  fqc:i = cpspch(p9)             // Pitch to frequency

  axs:a init 0                   // Mass spring starts at zero
  vxs:a init 0                   // Not moving either

  dclck:k = linseg:k(0, 0.02, 1, dur - 0.04, 1, 0.02, 0) // Declick envelope

  // arnd   rand      2, .5, 1          ; Generate noise
  asin:a = oscil:a(1, fqc, 1)    // Sine wave

  // aaxs   =         -iks*axs+asin     ; Update acceleration (Euler's)
  // R-K Acceleration
  ak1:a = ih * (-iks * axs + asin)
  ak2:a = ih * (-iks * (axs + 0.5 * ak1) + asin)
  ak3:a = ih * (-iks * (axs + 0.5 * ak2) + asin)
  ak4:a = ih * (-iks * (axs + ak3) + asin)
  aaxs:a = (ak1 + 2 * ak2 + 2 * ak3 + ak4) / 6

  // avxs   =         idmp*avxs+aaxs*ih       ; Update velocity (Euler's)
  // R-K Velocity
  vk1:a = ih * aaxs
  vk2:a = ih * (aaxs + 0.5 * vk1)
  vk3:a = ih * (aaxs + 0.5 * vk2)
  vk4:a = ih * (aaxs + vk3)
  vxs = dmp * vxs + (vk1 + 2 * vk2 + 2 * vk3 + vk4) / 6

  axs = axs + vxs                // Update X location

  aout:a = axs * amp * dclck * 10 // Apply amp envelope and declick

  outs aout * panl, aout * panr  // Output the sound

endin
</CsInstruments>
<CsScore>
// Runge-Kutta Mass Spring Stimulated by an oscillator
// Coded by Hans Mikelson April, 2000

// Mass spring
//     Sta     Dur  Amp    Spring/Mass  Damp   h     Pan  Pitch
i 4 0.000 1 6.33 500 .9999 .001 .5 7.07
i 4 +     . .    .   .     .    .  7.10
i 4 .     . .    .   .     .    .  8.00
i 4 .     . .    .   .     .    .  8.02
i 4 .     . .    .   .     .    .  8.03
i 4 .     . .    .   .     .    .  8.05
</CsScore>
</CsoundSynthesizer>
