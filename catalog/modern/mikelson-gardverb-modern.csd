<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-gardverb-modern.csd: Speech in a Large Hall
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 65536, 10, 1, .1, .2, .4, .1, .5)

// Csound system for implementing reverbs based on nested all-pass filters
// similar to those used by William Gardner (MIT)
// Coded by Hans Mikelson 12/2/97-3/8/98
// use floats rescaled to 16-bit integers
// 1. Noise Click
// 2. Disk Input Mono
// 3. Disk Input Stereo
// 5. Band Limited Impulse
// 8. Simple Sum
// 9. Feedback Filter
// 10. Delay
// 11. Simple All-Pass Filter
// 12. Nested All-Pass Filter
// 13. Double Nested All-Pass Filter
// 15. Output
// 21. Small Room Reverb
// 22. Medium Room Reverb
// 23. Large Room Reverb
// 25. Small  Room Reverb with input control
// 26. Medium Room Reverb with input control
// 27. Large  Room Reverb with input control

zakinit 30, 30

// Noise Click for testing the decay curve of the reverb.
instr 1

  dur:i = p3
  iamp:i = p4
  ioutch:i = p5
  fco:i = p6

  kamp:k = linseg:k(0, 0.002, iamp, 0.01, 0, dur - 0.012, 0)
  aout:a = rand:a(kamp)

  filt:a = butterlp(aout, fco)
  zaw filt, ioutch
  outs aout, aout

endin

// Disk Input Mono
instr 2

  amp:i = p4
  rate:i = p5
  sndin:i = p6
  ioutch:i = p7

  ain:a = diskin:a("hamlet.aif", rate)
  zaw ain, ioutch
  outs ain * amp, ain * amp

endin

// Disk Input Stereo
instr 3

  amp:i = p4
  rate:i = p5
  sndin:i = p6
  outch1:i = p7
  outch2:i = p8

  in1:a = diskin:a("hamlet.aif", rate)

  in2:a = in1

  zaw in1, outch1
  zaw in2, outch2
  outs in1 * amp, in2 * amp

endin

// Band-Limited Impulse
instr 5

  amp:i = p4
  fqc:i = cpspch(p5)
  ioutch:i = p6

  pulse:a = buzz(1, fqc, sr / 2 / fqc, 1)           // Avoid aliasing

  zaw pulse * amp, ioutch
  outs pulse * amp, pulse * amp

endin

// Simple Table
instr 6

  iamp:i = p4
  fqc:i = cpspch(p5)
  tab1:i = p6
  ioutch:i = p7

  kamp:k = linseg:k(0, 0.005, iamp, p3 - 0.01, iamp, 0.05, 0)

  sin1:a = oscil:a(kamp, fqc, tab1)

  zaw sin1, ioutch

endin

// Simple Sum--Add 2 channels together and output to a third channel.
instr 8

  dur:i = p3
  inch1:i = p4
  inch2:i = p5
  ioutch:i = p6

  in1:a = zar(inch1)
  in2:a = zar(inch2)
  zaw in1 + in2, ioutch

endin

// Feedback Filter
instr 9

  dur:i = p3
  fco:i = p4
  igain:i = p5
  inch1:i = p6
  inch2:i = p7
  ioutch:i = p8

  in1:a = zar(inch1)
  in2:a = zar(inch2)                                // Read in two channels

  filt:a = butterbp(in2, fco, fco / 2)              // Bandpass filter one channel
  zaw in1 + igain * filt, ioutch                    // Adjust filter level add & output

endin

// Delay  -- Simple Delay
instr 10

  dur:i = p3
  dtime:i = p4 / 1000
  igain:i = p5
  iinch:i = p6
  ioutch:i = p7

  ain:a = zar(iinch)                                // Read the channel
  aout:a = delay(ain, dtime)                        // Delay for time
  zaw aout, ioutch                                  // Output the channel

endin

// Simple All-Pass Filter
instr 11

  dur:i = p3
  time:i = p4 / 1000
  igain:i = p5
  iinch:i = p6
  ioutch:i = p7
  del1:a init 0

  ain:a = zar(iinch)

  aout:a = del1 - igain * ain                       // Feed Forward
  del1 = delay(ain + igain * aout, time)            // Delay and Feedback

  zaw aout, ioutch

endin

// Single Nested All-Pass Filter
instr 12

  dur:i = p3
  time1:i = p4 / 1000 - p6 / 1000
  gain1:i = p5
  time2:i = p6 / 1000
  gain2:i = p7
  iinch:i = p8
  ioutch:i = p9
  del1:a init 0
  del2:a init 0

  ain:a = zar(iinch)

  asum:a = del2 - gain2 * del1                      // Feed Forward (Inner all-pass)
  aout:a = asum - gain1 * ain                       // Feed Forward (Outer all-pass)

  del1 = delay(ain + gain1 * aout, time1)           // Feedback (Outer all-pass)
  del2 = delay(del1 + gain2 * asum, time2)          // Feedback (Inner all-pass)

  zaw aout, ioutch

endin

// Double Nested All-Pass Filter (1 outer with 2 inner in series)
instr 13

  dur:i = p3
  time1:i = p4 / 1000 - p6 / 1000 - p8 / 1000
  gain1:i = p5
  time2:i = p6 / 1000
  gain2:i = p7
  time3:i = p8 / 1000
  gain3:i = p9
  iinch:i = p10
  ioutch:i = p11
  del1:a init 0
  del2:a init 0
  del3:a init 0

  ain:a = zar(iinch)

  sum1:a = del2 - gain2 * del1                      // First Inner Feed Forward
  sum2:a = del3 - gain3 * sum1                      // Second Inner Feed Forward
  aout:a = sum2 - gain1 * ain                       // Outer Feed Forward

  del1 = delay(ain + gain1 * aout, time1)           // Outer Feedback
  del2 = delay(del1 + gain2 * sum1, time2)          // First Inner Feedback
  del3 = delay(sum1 + gain3 * sum2, time3)          // Second Inner Feedback

  zaw aout, ioutch

endin

// Single Nested All-Pass Filter
instr 14

  dur:i = p3
  time1:i = p4 / 1000 - p6 / 1000
  gain1:i = p5
  time2:i = p6 / 1000
  gain2:i = p7
  iinch:i = p8
  ioutch:i = p9
  fco:i = p10
  del1:a init 0
  del2:a init 0

  ain:a = zar(iinch)

  asum:a = del2 - gain2 * del1                      // Feed Forward (Inner all-pass)
  aout:a = butterlp(asum - gain1 * ain, fco)        // Feed Forward (Outer all-pass)

  del1 = delay(ain + gain1 * aout, time1)           // Feedback (Outer all-pass)
  del2 = delay(del1 + gain2 * asum, time2)          // Feedback (Inner all-pass)

  zaw aout, ioutch

endin

// 2D Echos
instr 17

  dur:i = p3
  iamp:i = p4
  iex:i = p5
  iey:i = p6
  isx:i = p7
  isy:i = p8
  iwx:i = p9
  iwy:i = p10
  iinch:i = p11
  outch1:i = p12
  outch2:i = p13
  ipi:i = 3.14159265
  nv2pi:i = 1 / 2 / 3.14159265

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)

  ain:a = zar(iinch)

  emsx:i = iex - isx
  emsy:i = iey - isy
  epsx:i = iex + isx
  epsy:i = iey + isy
  w2x:i = 2 * iwx - iex - isx
  w2y:i = 2 * iwy - iey - isy

  ang0:i = taninv2(emsx, emsy)
  dist0:i = sqrt(emsx * emsx + emsy * emsy)
  ang1:i = taninv2(emsx, epsy)
  dist1:i = sqrt(emsx * emsx + epsy * epsy)
  ang2:i = taninv2(emsy, epsx)
  dist2:i = sqrt(emsy * emsy + epsx * epsx)
  ang3:i = taninv2(emsx, w2y)
  dist3:i = sqrt(emsx * emsx + w2y * w2y)
  ang4:i = taninv2(emsy, w2x)
  dist4:i = sqrt(emsy * emsy + w2x * w2x)

  del0:a = delay(ain / (1 + dist0 / 2), dist0 / 333)
  del1:a = delay(ain / (1 + dist1 / 4), dist1 / 333)
  del2:a = delay(ain / (1 + dist2 / 4), dist2 / 333)
  del3:a = delay(ain / (1 + dist3 / 4), dist3 / 333)
  del4:a = delay(ain / (1 + dist4 / 4), dist4 / 333)

  // al1, ar1 hrtfer   adel1, kang1, 0, "hrtfcomp"
  // al2, ar2 hrtfer   adel2, kang2, 0, "hrtfcomp"
  // al3, ar3 hrtfer   adel3, kang3, 0, "hrtfcomp"
  // al4, ar4 hrtfer   adel4, kang4, 0, "hrtfcomp"

  al0:a = del0 * sqrt((ang0 + ipi) * nv2pi)
  ar0:a = del0 * sqrt(1 - (ang0 + ipi) * nv2pi)
  al1:a = del1 * sqrt((ang1 + ipi) * nv2pi)
  ar1:a = del1 * sqrt(1 - (ang1 + ipi) * nv2pi)
  al2:a = del2 * sqrt((ang2 + ipi) * nv2pi)
  ar2:a = del2 * sqrt(1 - (ang2 + ipi) * nv2pi)
  al3:a = del3 * sqrt((ang3 + ipi) * nv2pi)
  ar3:a = del3 * sqrt(1 - (ang3 + ipi) * nv2pi)
  al4:a = del4 * sqrt((ang4 + ipi) * nv2pi)
  ar4:a = del4 * sqrt(1 - (ang4 + ipi) * nv2pi)

  outl:a = (al0 + al1 + al2 + al3 + al4) * kamp
  outr:a = (ar0 + ar1 + ar2 + ar3 + ar4) * kamp

  outs outl, outr
  zaw outl, outch1
  zaw outr, outch2

endin

// 2D Echos Rotating
instr 18

  dur:i = p3
  iamp:i = p4
  kex:k init p5
  key:k init p6
  isx:i = p7
  isy:i = p8
  iwx:i = p9
  iwy:i = p10
  iinch:i = p11
  outch1:i = p12
  outch2:i = p13
  ipi:i = 3.14159265
  nv2pi:i = 1 / 2 / 3.14159265
  maxdel:i = sqrt(iwx * iwx + iwy * iwy) * 2

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  ramp:k = linseg:k(0.3, 0.2, 1, p3 / 2 - 0.2, 0.3, 0.2, 1, p3 / 2 - 0.2, 0.5)

  ks1:k = oscil:k(20, ramp, 1)
  kc1:k = oscil:k(20, ramp, 1, 0.25)
  ksx:k = kc1 + isx
  ksy:k = ks1 + isy

  ain:a = zar(iinch)

  emsx:k = kex - ksx
  emsy:k = key - ksy
  epsx:k = kex + ksx
  epsy:k = key + ksy
  w2x:k = 2 * iwx - kex - ksx
  w2y:k = 2 * iwy - key - ksy

  ang0:k = taninv2(emsx, emsy)
  dist0:k = sqrt(emsx * emsx + emsy * emsy)
  ang1:k = taninv2(emsx, epsy)
  dist1:k = sqrt(emsx * emsx + epsy * epsy)
  ang2:k = taninv2(emsy, epsx)
  dist2:k = sqrt(emsy * emsy + epsx * epsx)
  ang3:k = taninv2(emsx, w2y)
  dist3:k = sqrt(emsx * emsx + w2y * w2y)
  ang4:k = taninv2(emsy, w2x)
  dist4:k = sqrt(emsy * emsy + w2x * w2x)

  deli0:a = vdelay(ain, dist0 / 0.333, maxdel)
  deli1:a = vdelay(ain, dist1 / 0.333, maxdel)
  deli2:a = vdelay(ain, dist2 / 0.333, maxdel)
  deli3:a = vdelay(ain, dist3 / 0.333, maxdel)
  deli4:a = vdelay(ain, dist4 / 0.333, maxdel)

  del0:a = deli0 / (1 + dist0 / 4)
  del1:a = deli1 / (1 + dist1 / 4)
  del2:a = deli2 / (1 + dist2 / 4)
  del3:a = deli3 / (1 + dist3 / 4)
  del4:a = deli4 / (1 + dist4 / 4)

  // al1, ar1 hrtfer   adel1, kang1, 0, "hrtfcomp"
  // al2, ar2 hrtfer   adel2, kang2, 0, "hrtfcomp"
  // al3, ar3 hrtfer   adel3, kang3, 0, "hrtfcomp"
  // al4, ar4 hrtfer   adel4, kang4, 0, "hrtfcomp"

  al0:a = del0 * sqrt((ang0 + ipi) * nv2pi)
  ar0:a = del0 * sqrt(1 - (ang0 + ipi) * nv2pi)
  al1:a = del1 * sqrt((ang1 + ipi) * nv2pi)
  ar1:a = del1 * sqrt(1 - (ang1 + ipi) * nv2pi)
  al2:a = del2 * sqrt((ang2 + ipi) * nv2pi)
  ar2:a = del2 * sqrt(1 - (ang2 + ipi) * nv2pi)
  al3:a = del3 * sqrt((ang3 + ipi) * nv2pi)
  ar3:a = del3 * sqrt(1 - (ang3 + ipi) * nv2pi)
  al4:a = del4 * sqrt((ang4 + ipi) * nv2pi)
  ar4:a = del4 * sqrt(1 - (ang4 + ipi) * nv2pi)

  outl:a = (al0 + al1 + al2 + al3 + al4) * kamp
  outr:a = (ar0 + ar1 + ar2 + ar3 + ar4) * kamp

  outs outl, outr
  zaw (deli0 + deli1 + deli2), outch1
  zaw (deli0 + deli3 + deli4), outch2

endin

// Small Room Reverb
instr 21

  dur:i = p3
  amp:i = p4
  iinch:i = p5

  out41:a init 0
  del01:a init 0
  del11:a init 0
  del21:a init 0
  del22:a init 0
  del23:a init 0
  del41:a init 0
  del42:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  // Initialize
  sig0:a = zar(iinch)
  flt01:a = butterlp(sig0, 6000)                    // Pre-Filter
  flt02:a = butterbp(0.5 * out41, 1600, 800)        // Feed-Back Filter
  sum01:a = flt01 + 0.5 * flt02                     // Initial Mix

  // Delay 1
  del11 = delay(sum01, 0.024)

  // Double Nested All-Pass
  sum21:a = del22 - 0.25 * del21                    // First Inner Feedforward
  sum22:a = del23 - 0.30 * sum21                    // Second Inner Feedforward
  out21:a = sum22 - 0.15 * del11                    // Outer Feedforward
  del21 = delay(del11 + 0.15 * out21, 0.0047)       // Outer Feedback
  del22 = delay(del21 + 0.25 * sum21, 0.022)        // First Inner Feedback
  del23 = delay(sum21 + 0.30 * sum22, 0.0083)       // Second Inner Feedback

  // Single Nested All-Pass
  sum41:a = del42 - 0.3 * del41                     // Inner Feedforward
  out41 = sum41 - 0.08 * out21                      // Outer Feedforward
  del41 = delay(out21 + 0.08 * out41, 0.036)        // Outer Feedback
  del42 = delay(del41 + 0.3 * sum41, 0.030)         // Inner Feedback

  // Output
  aout:a = 0.6 * out41 + 0.5 * out21

  outs aout * dclick, -aout * dclick

endin

// Medium Room Reverb
instr 22

  dur:i = p3
  amp:i = p4
  iinch:i = p5

  del71:a init 0
  del11:a init 0
  del12:a init 0
  del13:a init 0
  del31:a init 0
  del61:a init 0
  del62:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  // Initialize
  sig0:a = zar(iinch)
  flt01:a = butterlp(sig0, 6000)                    // Pre-Filter
  flt02:a = butterbp(0.4 * del71, 1000, 500)        // Feed-Back Filter
  sum01:a = flt01 + 0.5 * flt02                     // Initial Mix

  // Double Nested All-Pass
  sum11:a = del12 - 0.35 * del11                    // First Inner Feedforward
  sum12:a = del13 - 0.45 * sum11                    // Second Inner Feedforward
  out11:a = sum12 - 0.25 * sum01                    // Outer Feedforward
  del11 = delay(sum01 + 0.25 * out11, 0.0047)       // Outer Feedback
  del12 = delay(del11 + 0.35 * sum11, 0.0083)       // First Inner Feedback
  del13 = delay(sum11 + 0.45 * sum12, 0.022)        // Second Inner Feedback

  del21:a = delay(out11, 0.005)                     // Delay 1

  // All-Pass 1
  sub31:a = del31 - 0.45 * del21                    // Feedforward
  del31 = delay(del21 + 0.45 * sub31, 0.030)        // Feedback

  del41:a = delay(sub31, 0.067)                     // Delay 2
  del51:a = delay(0.4 * del41, 0.015)               // Delay 3
  out51:a = flt01 + del41

  // Single Nested All-Pass
  sum61:a = del62 - 0.35 * del61                    // Inner Feedforward
  out61:a = sum61 - 0.25 * out51                    // Outer Feedforward
  del61 = delay(out51 + 0.25 * out61, 0.0292)       // Outer Feedback
  del62 = delay(del61 + 0.35 * sum61, 0.0098)       // Inner Feedback

  aout:a = 0.5 * out11 + 0.5 * del41 + 0.5 * out61  // Combine Outputs

  del71 = delay(out61, 0.108)                       // Delay 4

  outs aout * dclick, -aout * dclick                // Final Output

endin

// Large Room Reverb
instr 23

  dur:i = p3
  amp:i = p4
  iinch:i = p5

  out91:a init 0
  del01:a init 0
  del11:a init 0
  del51:a init 0
  del52:a init 0
  del91:a init 0
  del92:a init 0
  del93:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  // Initialize
  sig0:a = zar(iinch)
  flt01:a = butterlp(sig0, 4000)                    // Pre-Filter
  flt02:a = butterbp(0.5 * out91, 1000, 500)        // Feed-Back Filter
  sum01:a = flt01 + 0.5 * flt02                     // Initial Mix

  // All-Pass 1
  sub01:a = del01 - 0.3 * sum01                     // Feedforward
  del01 = delay(sum01 + 0.3 * sub01, 0.008)         // Feedback

  // All-Pass 2
  sub11:a = del11 - 0.3 * sub01                     // Feedforward
  del11 = delay(sub01 + 0.3 * sub11, 0.012)         // Feedback

  del21:a = delay(sub11, 0.004)                     // Delay 1
  del41:a = delay(del21, 0.017)                     // Delay 2

  // Single Nested All-Pass
  sum51:a = del52 - 0.25 * del51                    // Inner Feedforward
  out51:a = sum51 - 0.5 * del41                     // Outer Feedforward
  del51 = delay(del41 + 0.5 * out51, 0.025)         // Outer Feedback
  del52 = delay(del51 + 0.25 * sum51, 0.062)        // Inner Feedback

  del61:a = delay(out51, 0.031)                     // Delay 3
  del81:a = delay(del61, 0.003)                     // Delay 4

  // Double Nested All-Pass
  sum91:a = del92 - 0.25 * del91                    // First Inner Feedforward
  sum92:a = del93 - 0.25 * sum91                    // Second Inner Feedforward
  out91 = sum92 - 0.5 * del81                       // Outer Feedforward
  del91 = delay(del81 + 0.5 * out91, 0.120)         // Outer Feedback
  del92 = delay(del91 + 0.25 * sum91, 0.076)        // First Inner Feedback
  del93 = delay(sum91 + 0.25 * sum92, 0.030)        // Second Inner Feedback

  aout:a = 0.8 * out91 + 0.8 * del61 + 1.5 * del21  // Combine outputs

  outs aout * dclick, -aout * dclick                // Final Output

endin

// Small Room Reverb with controls
instr 25

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  decay:i = p6
  dense:i = p7
  dense2:i = p8
  preflt:i = p9
  hpfqc:i = p10
  lpfqc:i = p11
  ioutch:i = p12

  out41:a init 0
  del01:a init 0
  del11:a init 0
  del21:a init 0
  del22:a init 0
  del23:a init 0
  del41:a init 0
  del42:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  // Initialize
  sig0:a = zar(iinch)
  flt01:a = butterlp(sig0, preflt)                  // Pre-Filter
  flt02:a = butterhp(0.5 * out41 * dense2, hpfqc)   // Feed-Back Filter
  flt03:a = butterlp(0.5 * flt02, lpfqc)            // Feed-Back Filter
  sum01:a = flt01 + 0.5 * flt03                     // Initial Mix

  // Delay 1
  del11 = delay(sum01, 0.024 * decay)

  // Double Nested All-Pass
  sum21:a = del22 - 0.25 * del21 * dense            // First Inner Feedforward
  sum22:a = del23 - 0.30 * sum21 * dense            // Second Inner Feedforward
  out21:a = sum22 - 0.15 * del11 * dense            // Outer Feedforward
  del21 = delay(del11 + 0.15 * out21 * dense, 0.0047 * decay) // Outer Feedback
  del22 = delay(del21 + 0.25 * sum21 * dense, 0.0220 * decay) // First Inner Feedback
  del23 = delay(sum21 + 0.30 * sum22 * dense, 0.0083 * decay) // Second Inner Feedback

  // Single Nested All-Pass
  sum41:a = del42 - 0.30 * del41 * dense            // Inner Feedforward
  out41 = sum41 - 0.08 * out21 * dense              // Outer Feedforward
  del41 = delay(out21 + 0.08 * out41 * dense, 0.036 * decay) // Outer Feedback
  del42 = delay(del41 + 0.30 * sum41 * dense, 0.030 * decay) // Inner Feedback

  // Output
  aout:a = 0.6 * out41 + 0.5 * out21
  zaw aout * dclick, ioutch

endin

// Medium Room Reverb with controls
instr 26

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  decay:i = p6
  dense:i = p7
  dense2:i = p8
  preflt:i = p9
  hpfqc:i = p10
  lpfqc:i = p11
  ioutch:i = p12

  del71:a init 0
  del11:a init 0
  del12:a init 0
  del13:a init 0
  del31:a init 0
  del61:a init 0
  del62:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  // Initialize
  sig0:a = zar(iinch)
  flt01:a = butterlp(sig0, preflt)                  // Pre-Filter
  flt02:a = butterhp(0.4 * del71 * dense2, hpfqc)   // Feed-Back Filter
  flt03:a = butterlp(0.4 * flt02, lpfqc)            // Feed-Back Filter
  sum01:a = flt01 + 0.5 * flt03                     // Initial Mix

  // Double Nested All-Pass
  sum11:a = del12 - 0.35 * del11 * dense            // First Inner Feedforward
  sum12:a = del13 - 0.45 * sum11 * dense            // Second Inner Feedforward
  out11:a = sum12 - 0.25 * sum01 * dense            // Outer Feedforward
  del11 = delay(sum01 + 0.25 * out11 * dense, 0.0047 * decay) // Outer Feedback
  del12 = delay(del11 + 0.35 * sum11 * dense, 0.0083 * decay) // First Inner Feedback
  del13 = delay(sum11 + 0.45 * sum12 * dense, 0.0220 * decay) // Second Inner Feedback

  del21:a = delay(out11, 0.005 * decay)             // Delay 1

  // All-Pass 1
  sub31:a = del31 - 0.45 * del21 * dense            // Feedforward
  del31 = delay(del21 + 0.45 * sub31 * dense, 0.030 * decay) // Feedback

  del41:a = delay(sub31, 0.067 * decay)             // Delay 2
  del51:a = delay(0.4 * del41, 0.015 * decay)       // Delay 3
  out51:a = flt01 + del41

  // Single Nested All-Pass
  sum61:a = del62 - 0.35 * del61 * dense            // Inner Feedforward
  out61:a = sum61 - 0.25 * out51 * dense            // Outer Feedforward
  del61 = delay(out51 + 0.25 * out61 * dense, 0.0292 * decay) // Outer Feedback
  del62 = delay(del61 + 0.35 * sum61 * dense, 0.0098 * decay) // Inner Feedback

  aout:a = 0.5 * out11 + 0.5 * del41 + 0.5 * out61  // Combine Outputs

  del71 = delay(out61, 0.108 * decay)               // Delay 4

  zaw aout * dclick, ioutch

endin

// Large Room Reverb
instr 27

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  decay:i = p6
  dense:i = p7
  dense2:i = p8
  preflt:i = p9
  hpfqc:i = p10
  lpfqc:i = p11
  ioutch:i = p12

  out91:a init 0
  del01:a init 0
  del11:a init 0
  del51:a init 0
  del52:a init 0
  del91:a init 0
  del92:a init 0
  del93:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  // Initialize
  sig0:a = zar(iinch)
  flt01:a = butterlp(sig0, preflt)                  // Pre-Filter
  flt02:a = butterhp(0.5 * out91, hpfqc)            // Feed-Back Filter
  flt03:a = butterlp(flt02, lpfqc)                  // Feed-Back Filter
  sum01:a = flt01 + 0.5 * dense2 * flt03            // Initial Mix

  // All-Pass 1
  sub01:a = del01 - 0.3 * dense * sum01             // Feedforward
  del01 = delay(sum01 + 0.3 * dense * sub01, 0.008 * decay) // Feedback

  // All-Pass 2
  sub11:a = del11 - 0.3 * dense * sub01             // Feedforward
  del11 = delay(sub01 + 0.3 * dense * sub11, 0.012 * decay) // Feedback

  del21:a = delay(sub11, 0.004 * decay)             // Delay 1
  del41:a = delay(del21, 0.017 * decay)             // Delay 2

  // Single Nested All-Pass
  sum51:a = del52 - 0.25 * del51 * dense            // Inner Feedforward
  out51:a = sum51 - 0.50 * del41 * dense            // Outer Feedforward
  del51 = delay(del41 + 0.50 * out51 * dense, 0.025 * decay) // Outer Feedback
  del52 = delay(del51 + 0.25 * sum51 * dense, 0.062 * decay) // Inner Feedback

  del61:a = delay(out51, 0.031 * decay)             // Delay 3
  del81:a = delay(del61, 0.003 * decay)             // Delay 4

  // Double Nested All-Pass
  sum91:a = del92 - 0.25 * del91 * dense            // First Inner Feedforward
  sum92:a = del93 - 0.25 * sum91 * dense            // Second Inner Feedforward
  out91 = sum92 - 0.50 * del81 * dense              // Outer Feedforward
  del91 = delay(del81 + 0.50 * out91 * dense, 0.120 * decay) // Outer Feedback
  del92 = delay(del91 + 0.25 * sum91 * dense, 0.076 * decay) // First Inner Feedback
  del93 = delay(sum91 + 0.25 * sum92 * dense, 0.030 * decay) // Second Inner Feedback

  aout:a = 0.8 * out91 + 0.8 * del61 + 1.5 * del21  // Combine outputs

  zaw aout * dclick, ioutch

endin

// Output For reverb
instr 90

  dur:i = p3
  igain:i = p4
  iinch:i = p5

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  ain:a = zar(iinch)
  outs ain * dclik, -ain * dclik                    // Inverting one side makes the sound
endin                                               // seem to come from all around you.

// This may cause some problems with certain
// surround sound systems

// Output For reverb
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

instr 99
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// Reverbs derived from those presented by Bill Gardner
// using nested all-pass filters.
// Coded by Hans Mikelson 1998

// 1. Noise Click
// 2. Disk Input Mono
// 3. Disk Input Stereo
// 8. Simple Sum
// 9. Feedback Filter
// 10. Delay
// 11. Simple All-Pass Filter
// 12. Nested All-Pass Filter
// 13. Double Nested All-Pass Filter
// 15. Output
// 17. 2D First Echo
// 21. Small Room Reverb
// 22. Medium Room Reverb
// 23. Large Room Reverb
// 25. Small Room Reverb with controls
// 26. Medium Room Reverb with controls
// 27. Large Room Reverb with controls

//    Sta  Dur  Amp  Pitch  SoundIn  OutCh
// i2  0.0  2.7  0.0  .5     5      1

// Small Room Reverb
//     Sta  Dur  Amp  InCh
// i21  0.0  2.2  1.0  1

// Medium Room Reverb
//     Sta  Dur  Amp  InCh
// i22  0.0  2.5  1.0  1

// Large Room Reverb
//     Sta  Dur  Amp  InCh
// i23  0.0  2.8  1.0  1

// Sound In Stereo
//    Sta  Dur  Amp  Pitch  SoundIn  OutCh1  OutCh2
// I3  0.0  8.69 0.8  1      11       1       2

// Sound In Mono
//    Sta  Dur  Amp  Pitch  SoundIn  OutCh
// i2  0.0  1.0  0.0  1      11       1

// Simple Sine
//    Sta  Dur  Amp    Pitch  Table  OutCh
// i6  0.0  1.7  10000  9.00   2      1

// Simple Sum
//   Sta  Dur  InCh1  InCh2  OutCh
// i8 0    4.0  1      2      3

// Sound In Stereo
//  Sta Dur   Amp Pitch SoundIn      OutCh
i 2 0.0 20.43 0.8 1     "hamlet.aif" 1

// 2D Echos X, Y in meters
//   Sta Dur Amp EarX EarY SourceX SourceY WallX WallY InCh OutCh1 OutCh2
i 17 0.0 22  4   10   12   34      17      46    60    1    2      3

// Large Room Reverb
//   Sta Dur Amp InCh Decay Densty1 Densty2 PreFilt HiPass LoPass OutCh
i 27 0.0 22  .5  2    1.50  .80     1.4     10000   5100   200    6
i 27 0.0 22  .5  3    1.52  .82     1.5     10100   5000   210    7
// I27  0.0  5.0  .2   4     1.50   .80      1.4      10000    5100    200     8
// I27  0.0  5.0  .2   5     1.52   .82      1.5      10100    5000    210     9

// Reverb Mixer
//   Sta Dur Amp InCh1 InCh2
i 91 0   22  1   6     7
// i91  0    5.0  1    8      9

// Clear Zak
//     Sta  Dur
i 99 0.0 22
</CsScore>
</CsoundSynthesizer>
