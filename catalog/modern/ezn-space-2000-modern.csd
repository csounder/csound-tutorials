<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-space-2000-modern.csd: Sounds Moving around a Listener
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab4@global:i = ftgen(4, 0, 1024, -7, 16000, 128, 12000, 384, 3000, 128, 8000, 256, 20000, 256, 16000)  // HRTF Left
Tab5@global:i = ftgen(5, 0, 1024, -7, 8000, 128, 3000, 384, 12000, 128, 16000, 256, 20000, 256, 8000)  // HRTF Right
Tab10@global:i = ftgen(10, 0, 1024, -7, 10, 512, -10, 512, 10)  // X Diamond
Tab11@global:i = ftgen(11, 0, 1024, -7, 0, 256, 10, 512, -10, 256, 0)  // Y Diamond
Tab12@global:i = ftgen(12, 0, 1024, -7, 5, 512, 3.2, 512, 2.9)  // X Zoom in then pan left
Tab13@global:i = ftgen(13, 0, 1024, -7, 5, 512, 4.2, 512, 4.0)  // Y Zoom in then pan left
Tab14@global:i = ftgen(14, 0, 1024, 9, 1, 1, 0, 2, .5, 0)  // X Wobbly circle
Tab15@global:i = ftgen(15, 0, 1024, 9, 1, 1, 45)  // Y Wobbly circle

// Spatial Audio
// Coded by Hans Mikelson October 1998 Updated April 2000
// This spatial audio system included the following features:
// 1. Moving sound source with table supplied moving X and Y coordinates
// 2. Volume decreases as 1/r^2
// 3. Filtering of sound due to air absorption
// 4. Doppler effect due to moving sound
// 5. Simplified HRTF for head shadow filtering
// 6. Inter ear time delay
// 7. Speaker cross-talk cancellation based on both inter ear time delay & head shadowing

zakinit 50, 50

// Envelope
instr 2

  dur:i = p3
  amp:i = p4
  rate:i = p5
  tab1:i = p6
  ioutch:i = p7

  env1:k = oscili:k(amp, rate / dur, tab1)
  zkw env1, ioutch
endin

// Disk Input Mono
instr 3

  amp:i = p4                                              // Amplitude
  rate:i = p5                                             // Read rate
  sndin:i = p6                                            // Sound input file
  ioutch:i = p7                                           // Output channel

  ain:a = diskin:a(sndin, rate, 0, 1)                     // Read stereo input with wrap around

  zawm ain, ioutch                                        // Output to audio channel

endin

// Spatial Audio
instr 20

  dur:i = p3                                              // Duration
  iamp:i = p4                                             // Amplitude
  exl:i = p5                                              // Fixed left ear location X coordinate
  exr:i = exl + 0.23                                      // Fixed right ear location X coordinate
  iey:i = p6                                              // Fixed ear location Y coordinate (facing +Y axis)
  sxchn:i = p7                                            // Moving source table for X coordinate in m
  sychn:i = p8                                            // Moving source table for Y coordinate in m
  iinch:i = p9                                            // Audio input channel
  hrtabl:i = p10                                          // Head shadowing filter for left ear
  hrtabr:i = p11                                          // Head shadowing filter for right ear
  rvchl:i = p12                                           // Reverb channel left
  rvchr:i = p13                                           // Reverb channel right
  imax:i = 500                                            // Maximum delay time in ms
  ipi:i = 3.14159265                                      // Pi
  ics:i = 0.333                                           // Approx. speed of sound in m/ms

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Declick Enevelope

  ksx:k = zkr(sxchn)                                      // Moving Source X
  ksy:k = zkr(sychn)                                      // Moving Source Y

  smexl:k = ksx - exl                                     // Delta X left
  smexr:k = ksx - exr                                     // Delta X right
  smey:k = ksy - iey                                      // Delta Y
  distl:k = sqrt(smexl * smexl + smey * smey)             // Distance from left ear to source
  distr:k = sqrt(smexr * smexr + smey * smey)             // Distance from right ear to source
  distlnz:k = (distl == 0 ? 1 : distl)                    // Avoid divide by zero problem
  distrnz:k = (distr == 0 ? 1 : distr)                    // Avoid divide by zero problem

  angl:k = cosinv(smexl / distlnz)                        // Get the magnitude of the angle (0 to Pi)
  angr:k = cosinv(smexr / distrnz)                        // Get the magnitude of the angle (0 to Pi)
  smeynz:k = (smey == 0 ? 1 : smey)                       // Make sure it is not zero
  sign:k = smeynz / abs(smeynz) / 2 / ipi                 // Get the sign
  anglel:k = angl * sign                                  // Get the true angle -Pi to Pi
  angler:k = angr * sign                                  // Get the true angle -Pi to Pi
  dd4l:k = distl / 4                                      // Factor for distance and air absorption
  dd4r:k = distr / 4                                      // Factor for distance and air absorption

  ain:a = zar(iinch)                                      // Input audio

  doppl:a = vdelay3(ain / (1 + distl * distl), distl / ics, imax) // Volume decreases as distance^2.
  doppr:a = vdelay3(ain / (1 + distr * distr), distr / ics, imax) // Volume decreases as distance^2.
  // arrival time is delayed by speed of sound, doppler effect
  dplrvb:a = vdelay3(ain / (1 + sqrt(abs(distl))), distl / ics, imax) // Reverb decreases as distance.
  dprrvb:a = vdelay3(ain / (1 + sqrt(abs(distr))), distr / ics, imax) // Reverb decreases as distance.

  zawm dplrvb, rvchl                                      // Output to left reverb channel
  zawm dprrvb, rvchr                                      // Output to right reverb channel

  fltail:a = pareq(doppl, 20000 / (1 + dd4l), 1 / (1 + dd4l), 0.707, 2) // Air absorption of distant sound
  fltair:a = pareq(doppr, 20000 / (1 + dd4r), 1 / (1 + dd4r), 0.707, 2) // Air absorption of distant sound

  khrtfl:k = tablei:k(anglel, hrtabl, 1, 0.5)             // Get the "poor man's" HRTF for left ear
  khrtfr:k = tablei:k(angler, hrtabr, 1, 0.5)             // Get the "poor man's" HRTF for right ear

  ahrtfl:a = butterlp(fltail, khrtfl)                     // Apply the filter for head shadowing left ear
  ahrtfr:a = butterlp(fltair, khrtfr)                     // Apply the filter for head shadowing right ear

  sctcl:a = butterlp(ahrtfl, 8000)                        // Simplified head shadowing for speaker cross-talk
  sctcr:a = butterlp(ahrtfr, 8000)                        // Simplified head shadowing for speaker cross-talk

  sctcdl:a = delay(sctcl, 0.0003)                         // Speaker cross-talk cancellation delay left
  sctcdr:a = delay(sctcr, 0.0003)                         // Speaker cross-talk cancellation delay right

  outs (ahrtfl - sctcdr * 0.4) * kamp, (ahrtfr - sctcdl * 0.4) * kamp // Cancel speaker cross-talk and ouput

endin

// 3 Delay Multiple Feedback Reverb
instr 37

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 3
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  fco3:i = p7 * p9 / (p9 + p11 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  tim3:i = p11 / 1000
  ioutch:i = p12

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0

  sig:a = zar(iinch)

  del1:a = delay(sig + (flt1 - flt2 - flt3) * fdbk, tim1) // Loop 1
  del2:a = delay(sig + (-flt1 + flt2 - flt3) * fdbk, tim2) // Loop 2
  del3:a = delay(sig + (-flt1 - flt2 + flt3) * fdbk, tim3) // Loop 3

  flt1 = pareq(del1, fco1, 0.5, 0.4, 2)
  flt2 = pareq(del2, fco2, 0.5, 0.4, 2)
  flt3 = pareq(del3, fco3, 0.5, 0.4, 2)

  aout:a = butterhp(flt1 + flt2 + flt3, 140)              // Combine outputs
  zaw aout, ioutch

endin

// Output For Stereo Reverb
instr 91

  dur:i = p3
  igain:i = p4
  inch1:i = p5
  inch2:i = p6

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  in1:a = zar(inch1)
  in2:a = zar(inch2)
  outs in1 * dclik, in2 * dclik

endin

// Clear Zak
instr 99
  zacl 0, 50
  zkcl 0, 50
endin
</CsInstruments>
<CsScore>
// Spatial Audio
// Coded by Hans Mikelson October 1998 updated April 2000
// This spatial audio system included the following features:
// 1. Moving sound source with table supplied moving X and Y coordinates
// 2. Volume decreases as 1/r^2
// 3. Filtering of sound due to air absorption
// 4. Doppler effect due to moving sound
// 5. Simplified HRTF for head shadow filtering
// 6. Inter ear time delay
// 7. Speaker cross-talk cancellation based on both inter ear time delay & head shadowing

// Spatial Audio
// X-Y coordinates

//  Sta Dur Amp Rate Table OutKCh
i 2 0   16  .5  3    10    1  // Algcmp L
i 2 0   16  .3  3    11    2  // Algcmp R
i 2 0   16  1   1    12    3  // lim 1/x, x->0 L
i 2 0   16  1   1    13    4  // lim 1/x, x->0 R
i 2 0   16  5   4    14    5  // Helium lim 1/x, x->0 L
i 2 0   16  5   4    15    6  // Helium lim 1/x, x->0 R

// Sample input
//  Sta Dur Amp Rate InCh         OutACh
i 3 0   16  1   1    "algcmp.wav" 1
i 3 0   16  1   1    "limit.wav"  2
i 3 0   16  1   1.5  "limit.wav"  3

// Spatial sound system
//   Sta Dur   Amp EarX EarY SrcKX SrcKY InACh HRTFL HRTFR RvrbAChL RvrbAChR
i 20 0   16.05 5   3    4    1     2     1     4     5     4        5
i 20 0   16.05 .5  3    4    3     4     2     4     5     4        5
i 20 0   16.05 .5  3    4    5     6     3     4     5     4        5

// Live Large Room Reverb
//   Sta Dur   Amp InCh FdBack Fco1 Fadj Time1 Time2 Time3 OutACh
i 37 0   16.05 1   2    .9     8070 .8   98    184   373   5
i 37 0   16.05 1   3    .9     8260 .8   91    182   377   6

//   Sta Dur   Amp InACh1 InACh2
i 91 0   16.05 .05 5      6

// Clear ZAK
i 99 0 16.05
</CsScore>
</CsoundSynthesizer>
