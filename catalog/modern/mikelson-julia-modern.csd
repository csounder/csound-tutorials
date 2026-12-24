<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-julia-modern.csd: Sound of the Julia Set
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab9@global:i = ftgen(9, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)

// Julia Set Instruments
// Coded by Hans Mikelson June 28, 1999

// Julia Set Waveform, Rastor Scan
instr 10

  dur:i = p3                        // Duration
  amp:a init p4                     // Amplitude
  fqc:i = cpspch(p5)                // Frequency
  xtrace:k init p6                  // X-Scan
  ytrace:k init p7                  // Y-Scan
  xstep:k init p8                   // X-Step size
  ystep:k init p9 * fqc / 55        // Y-Step size
  lpmax:i = p10                     // Maximum number of inner loops
  panl:i = sqrt(p11)                // Pan left
  panr:i = sqrt(1 - p11)            // Pan right
  kcx:k init p12                    // Real constant
  kcy:k init p13                    // Complex constant
  clk:k init 1                      // A square clock going from -1 to 1
  out2:a init 0                     // Output 2
  kdy:k init 1                      // Step direction because of the rastor scan
  out1:a init 0                     // step direction reverses each cycle.

  clkold:k = clk                    // Remember the previous clock value
  clk = oscil:k(1, fqc, 9)          // Obtain the new clock value

  dclick:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Declick envelope
  fco:k = linseg:k(500, 0.1, 2000, 0.2, 1400, dur - 0.3, 800)

  kcount:k = 0                      // Initialize loop counter
  kx:k = xtrace                     // Initialize X coordinate (real)
  ky:k = ytrace                     // Initialize Y coordinate (complex)

julialoop:                          // Iteration for calculating the Julia Set.

  kxx:k = kx * kx - ky * ky + kcx   // Compute Z^2 + C
  kyy:k = 2 * kx * ky + kcy         // (x+iy)^2=x^2+ixy-y^2
  kx = kxx
  ky = kyy
  kcount = kcount + 1

  if ((kx * kx + ky * ky < 4) && (kcount < lpmax)) goto julialoop // Check for loop exit

  // Update the traces.
  ytrace = ytrace + ystep * clk     // Continue the rastor scan

  if (clkold == clk) goto endif1    // If (kclkold != kclk) then
  xtrace = xtrace + xstep           // Update the X position
endif1:

  acount:a = kcount
  rez:a = rezzy(acount, fco, 20)    // Add resonant filter effect
  dcblk:a = butterhp(rez, 20)       // Remove the DC bias
  bal:a = balance(dcblk, amp)       // Try to compensate for varying amplitudes

  outs bal * panl * dclick, bal * panr * dclick // Declick, Pan and output

endin

// Julia Set Additive
instr 11

  dur:i = p3                        // Duration
  iamp:i = p4                       // Amplitude
  fqc:i = cpspch(p5)                // Frequency
  xtrace:k init p6                  // X-Scan
  ytrace:k init p7                  // Y-Scan
  xstep:k init p8 * 0.0002 / dur    // X-Step size
  ystep:k init p9                   // Y-Step size
  lpmax:i = p10                     // Maximum number of inner loops
  panl:i = sqrt(p11)                // Pan left
  panr:i = sqrt(1 - p11)            // Pan right
  kcx:k init p12                    // Real constant
  kcy:k init p13                    // Complex constant
  iport:i = p14                     // Portamento time

  dclick:k = linseg:k(0, 0.005, 1, dur - 0.01, 1, 0.005, 0) // Declick envelope

  // Loop1
  kx:k = xtrace                     // Initialize X coordinate (real)
  ky:k = ytrace                     // Initialize Y coordinate (complex)
  cnt1:k = 0                        // Initialize loop counter
julialoop1:                         // Iteration for calculating the Julia Set.

  kxx:k = kx * kx - ky * ky + kcx   // Compute Z^2 + C
  kyy:k = 2 * kx * ky + kcy         // (x+iy)^2=x^2+ixy-y^2
  kx = kxx
  ky = kyy
  cnt1 = cnt1 + 1

  if ((kx * kx + ky * ky < 4) && (cnt1 < lpmax)) goto julialoop1 // Check for loop exit

  // Loop2
  kx = xtrace                       // Initialize X coordinate (real)
  ky = ytrace + ystep               // Initialize Y coordinate (complex)
  cnt2:k = 0                        // Initialize loop counter
julialoop2:                         // Iteration for calculating the Julia Set.

  kxx = kx * kx - ky * ky + kcx     // Compute Z^2 + C
  kyy = 2 * kx * ky + kcy           // (x+iy)^2=x^2+ixy-y^2
  kx = kxx
  ky = kyy
  cnt2 = cnt2 + 1

  if ((kx * kx + ky * ky < 4) && (cnt2 < lpmax)) goto julialoop2 // Check for loop exit

  // Loop3
  kx = xtrace                       // Initialize X coordinate (real)
  ky = ytrace + ystep * 2           // Initialize Y coordinate (complex)
  cnt3:k = 0                        // Initialize loop counter
julialoop3:                         // Iteration for calculating the Julia Set.

  kxx = kx * kx - ky * ky + kcx     // Compute Z^2 + C
  kyy = 2 * kx * ky + kcy           // (x+iy)^2=x^2+ixy-y^2
  kx = kxx
  ky = kyy
  cnt3 = cnt3 + 1

  if ((kx * kx + ky * ky < 4) && (cnt3 < lpmax)) goto julialoop3 // Check for loop exit

  // Loop4
  kx = xtrace                       // Initialize X coordinate (real)
  ky = ytrace + ystep * 3           // Initialize Y coordinate (complex)
  cnt4:k = 0                        // Initialize loop counter
julialoop4:                         // Iteration for calculating the Julia Set.

  kxx = kx * kx - ky * ky + kcx     // Compute Z^2 + C
  kyy = 2 * kx * ky + kcy           // (x+iy)^2=x^2+ixy-y^2
  kx = kxx
  ky = kyy
  cnt4 = cnt4 + 1

  if ((kx * kx + ky * ky < 4) && (cnt4 < lpmax)) goto julialoop4 // Check for loop exit

  // Loop5
  kx = xtrace                       // Initialize X coordinate (real)
  ky = ytrace + ystep * 4           // Initialize Y coordinate (complex)
  cnt5:k = 0                        // Initialize loop counter
julialoop5:                         // Iteration for calculating the Julia Set.

  kxx = kx * kx - ky * ky + kcx     // Compute Z^2 + C
  kyy = 2 * kx * ky + kcy           // (x+iy)^2=x^2+ixy-y^2
  kx = kxx
  ky = kyy
  cnt5 = cnt5 + 1

  if ((kx * kx + ky * ky < 4) && (cnt5 < lpmax)) goto julialoop5 // Check for loop exit

  // Loop6
  kx = xtrace                       // Initialize X coordinate (real)
  ky = ytrace + ystep * 5           // Initialize Y coordinate (complex)
  cnt6:k = 0                        // Initialize loop counter
julialoop6:                         // Iteration for calculating the Julia Set.

  kxx = kx * kx - ky * ky + kcx     // Compute Z^2 + C
  kyy = 2 * kx * ky + kcy           // (x+iy)^2=x^2+ixy-y^2
  kx = kxx
  ky = kyy
  cnt6 = cnt6 + 1

  if ((kx * kx + ky * ky < 4) && (cnt6 < lpmax)) goto julialoop6 // Check for loop exit

  // Loop7
  kx = xtrace                       // Initialize X coordinate (real)
  ky = ytrace + ystep * 6           // Initialize Y coordinate (complex)
  cnt7:k = 0                        // Initialize loop counter
julialoop7:                         // Iteration for calculating the Julia Set.

  kxx = kx * kx - ky * ky + kcx     // Compute Z^2 + C
  kyy = 2 * kx * ky + kcy           // (x+iy)^2=x^2+ixy-y^2
  kx = kxx
  ky = kyy
  cnt7 = cnt7 + 1

  if ((kx * kx + ky * ky < 4) && (cnt7 < lpmax)) goto julialoop7 // Check for loop exit

  // Loop8
  kx = xtrace                       // Initialize X coordinate (real)
  ky = ytrace + ystep * 7           // Initialize Y coordinate (complex)
  cnt8:k = 0                        // Initialize loop counter
julialoop8:                         // Iteration for calculating the Julia Set.

  kxx = kx * kx - ky * ky + kcx     // Compute Z^2 + C
  kyy = 2 * kx * ky + kcy           // (x+iy)^2=x^2+ixy-y^2
  kx = kxx
  ky = kyy
  cnt8 = cnt8 + 1

  if ((kx * kx + ky * ky < 4) && (cnt8 < lpmax)) goto julialoop8 // Check for loop exit

  // Update the traces.
  xtrace = xtrace + xstep           // Update the X position

  ka1:k = port(cnt1, iport)         // Use portamento to avoid clicking
  ka2:k = port(cnt2, iport)         // as the different harmonics are turned on.
  ka3:k = port(cnt3, iport)
  ka4:k = port(cnt4, iport)
  ka5:k = port(cnt5, iport)
  ka6:k = port(cnt6, iport)
  ka7:k = port(cnt7, iport)
  ka8:k = port(cnt8, iport)

  ao1:a = oscil:a(ka1, fqc, 1)      // Fundamental
  ao2:a = oscil:a(ka2, fqc * 2, 1)  // 1st harmonic
  ao3:a = oscil:a(ka3, fqc * 3, 1)  // 2nd harmonic
  ao4:a = oscil:a(ka4, fqc * 4, 1)  // 3rd harmonic
  ao5:a = oscil:a(ka5, fqc * 5, 1)  // 4th harmonic
  ao6:a = oscil:a(ka6, fqc * 6, 1)  // 5th harmonic
  ao7:a = oscil:a(ka7, fqc * 7, 1)  // 6th harmonic
  ao8:a = oscil:a(ka8, fqc * 8, 1)  // 7th harmonic

  aamp:a init iamp                  // balance needs arate so convert here.
  bal:a = balance(ao1 + ao2 + ao3 + ao4 + ao5 + ao6 + ao7 + ao8, aamp, 100) // Try to compensate for varying amplitudes

  outs bal * panl * dclick, bal * panr * dclick // Declick, Pan and output

endin
</CsInstruments>
<CsScore>
//   Sta Dur Amp  Pitch XCorner YCorner XStep YStep MaxLoop Pan CX  CY
i 10 0   0.4 .122 7.00  -0.6    -0.8    .0002 .002  400     1.0 .35 0.12
i 10 +   0.4 .    7.00  -0.6    -0.8    .0002 .002  400     0.0 .35 0.12
i 10 .   0.2 .    7.03  -0.6    -0.8    .0002 .002  400     1.0 .34 0.13
i 10 .   0.2 .    7.05  -0.6    -0.8    .0002 .002  400     0.0 .33 0.13
i 10 .   0.4 .    7.07  -0.6    -0.8    .0002 .002  400     1.0 .32 0.14
i 10 .   0.4 .    7.00  -0.6    -0.8    .0002 .002  400     0.0 .31 0.12
i 10 .   0.2 .    7.05  -0.6    -0.8    .0002 .002  400     1.0 .39 0.10
i 10 .   0.4 .    7.03  -0.6    -0.8    .0002 .002  400     0.0 .38 0.10
i 10 .   0.2 .    7.02  -0.6    -0.8    .0002 .002  400     1.0 .37 0.10
i 10 .   0.4 .    7.00  -0.6    -0.8    .0002 .002  400     0.0 .37 0.10
s

//   Sta Dur Amp  Pitch XCorner YCorner XStep YStep MaxLoop Pan CX    CY    Port
i 11 .5  1   .183 7.00  -1.5    -1.2    .8    .2    200     1.0 -1.07 -.294 .005
i 11 +   .25 .    7.07  -1.0    -.8     .7    .2    200     0.0 -1.07 -.397 .01
i 11 .   .25 .    7.06  -1.0    -.8     .7    .2    200     1.0 -1.00 -.344 .005
i 11 .   2   .    7.07  -1.0    -.8     .5    .2    200     0.0 -1.10 -.257 .01
i 11 .   .25 .    7.06  -1.0    -.8     .4    .2    200     1.0 -0.85 -.344 .005
i 11 .   .25 .    7.05  -1.0    -.8     .4    .2    200     0.0 -1.00 -.257 .008
i 11 .   .25 .    7.06  -1.0    -.8     .4    .2    200     1.0 -1.00 -.342 .004
i 11 .   .25 .    7.05  -1.0    -.8     .3    .2    200     0.0 -0.98 -.255 .008
i 11 .   2   .    7.00  -1.0    -.8     .3    .2    200     1.0 -1.20 -.247 .006
</CsScore>
</CsoundSynthesizer>
