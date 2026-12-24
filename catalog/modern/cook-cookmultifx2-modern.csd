<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-cookmultifx2-modern.csd: Effects on a Patch Bay with Returns
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 9, .5, 1, 0)  // 1/2 Sine
Tab3@global:i = ftgen(3, 0, 8193, 7, 0, 8192, 1)  // Saw
Tab4@global:i = ftgen(4, 0, 8193, 7, -1, 4096, 1, 4096, -1)  // Triangle
Tab5@global:i = ftgen(5, 0, 8193, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, .1)  // Fast and slow sines
Tab6@global:i = ftgen(6, 0, 4097, 7, 0, 512, 1, 1536, 1, 512, 0)  // Trapezoid window

zakinit 50, 1
// Based on Hans Mikelson's MultiFX orc
ga01@global:a init 0
ga02@global:a init 0
ga03@global:a init 0
ga04@global:a init 0
ga05@global:a init 0
ga06@global:a init 0
ga07@global:a init 0
ga08@global:a init 0
instr 1                 // Input Mono
  levl:i = p4           // Output level
  iout:i = p5           // Out
  a1:a = soundin("marimba.aif")
  zawm a1 * levl, iout
endin

instr 2                 // Input Stereo
  levl:i = p4           // Output level
  out1:i = p5           // Out 1
  out2:i = p6           // Out 2
  a1:a, a2:a soundin "beat1.aif"
  zawm a1 * levl, out1
  zawm a2 * levl, out2
endin

instr 3                 // Returns 1 to 8
  iout1:i = p4
  iout2:i = p5
  iout3:i = p6
  iout4:i = p7
  iout5:i = p8
  iout6:i = p9
  iout7:i = p10
  iout8:i = p11
  aout1:a = ga01
  aout2:a = ga02
  aout3:a = ga03
  aout4:a = ga04
  aout5:a = ga05
  aout6:a = ga06
  aout7:a = ga07
  aout8:a = ga08
  ga01 = 0
  ga02 = 0
  ga03 = 0
  ga04 = 0
  ga05 = 0
  ga06 = 0
  ga07 = 0
  ga08 = 0
  zawm aout1, iout1
  zawm aout2, iout2
  zawm aout3, iout3
  zawm aout4, iout4
  zawm aout5, iout5
  zawm aout6, iout6
  zawm aout7, iout7
  zawm aout8, iout8
endin

instr 4                 // 6-Stage Phaser from Sean Costello
  levl:i = p4           // Output level
  chan1:i = p5          // In
  iout:i = p6           // Out
  rate:i = p7           // LFO rate
  phase:i = p8 / 360    // LFO phase in degrees
  ifdbk:i = p9          // Feedback
  mix:i = p10           // Mix: 0=Dry 1=Phase
  afdbk:a init 0
  ay1:a init 0
  ay2:a init 0
  ay3:a init 0
  ay4:a init 0
  ay5:a init 0
  ay6:a init 0
  ain:a = zar(chan1)
  ain = ain + afdbk
  alfo:a = oscili:a(1.24, rate, 2, phase)
  alfo = 1.24 - alfo - 0.9
  ax1:a = delay1(ain)
  ay1 = alfo * ain + ax1 - alfo * ay1
  ax2:a = delay1(ay1)
  ay2 = alfo * ay1 + ax2 - alfo * ay2
  ax3:a = delay1(ay2)
  ay3 = alfo * ay2 + ax3 - alfo * ay3
  ax4:a = delay1(ay3)
  ay4 = alfo * ay3 + ax4 - alfo * ay4
  ax5:a = delay1(ay4)
  ay5 = alfo * ay4 + ax5 - alfo * ay5
  ax6:a = delay1(ay5)
  ay6 = alfo * ay5 + ax6 - alfo * ay6
  afdbk = ay6 * ifdbk
  zawm (ain * mix + ay6 * (1 - mix)) * levl, iout
endin

instr 5                 // Chorus/Flanger
  levl:i = p4           // Output level
  chan1:i = p5          // In
  iout:i = p6           // Out
  idelay:i = p7 / 1000  // Delay in ms
  depth:i = p8 / 2000   // LFO depth in ms
  rate:i = p9           // LFO rate
  wave:i = p10          // LFO waveform
  phase:i = p11 / 360   // LFO phase in degrees
  fdbk:i = p12          // Feedback
  mix:i = p13           // Mix: 0=Dry 1=Flange
  imax:i = (idelay + depth) * 2
  ain:a = zar(chan1)
  alfo:a = oscili:a(depth, rate, wave, phase)
  alfo = alfo + depth
  flng:a = flanger(ain, alfo + idelay, fdbk, imax)
  aout:a = (ain * mix + flng * (1 - mix)) * levl
  zawm aout, iout
endin

instr 6                 // Delay
  levl:i = p4           // Output level
  chan1:i = p5          // In
  iout:i = p6           // Out
  idelay:i = p7 / 1000  // Delay in ms
  fdbk:i = p8           // Feedback
  freq:i = p9           // Cutoff freq
  mix:i = p10           // Mix: 0=Dry 1=Del
  filt:a init 0
  ain:a = zar(chan1)
  adelay:a = delay(ain + filt * fdbk, idelay)
  filt = butterlp(adelay, freq)
  aout:a = ain * mix + filt * (1 - mix)
  zawm aout * levl, iout
endin

instr 7                 // 4-Tap Multitap
  levl:i = p4           // Output level
  chan1:i = p5          // In
  iout:i = p6           // Out
  del1:i = p7 / 1000    // Tap1 delay
  del2:i = p8 / 1000    // Tap2 delay
  del3:i = p9 / 1000    // Tap3 delay
  del4:i = p10 / 1000   // Tap4 delay
  gain1:i = p11         // Tap1 gain
  gain4:i = p12         // Tap4 gain
  gain2:i = p11 - (p11 - p12 / 3) // Tap2 gain
  gain3:i = p12 + (p11 - p12 / 3) // Tap3 gain
  ifdbk:i = p13         // Overall feedback
  mix:i = p14           // Mix: 0=Dry 1=Multitap
  afdbk:a init 0
  ain:a = zar(chan1)
  ain = ain + afdbk * ifdbk
  tap1:a = delay(ain, del1)
  tap2:a = delay(tap1, del2)
  tap3:a = delay(tap2, del3)
  tap4:a = delay(tap3, del4)
  multi:a = tap1 * gain1 + tap2 * gain2 + tap3 * gain3 + tap4 * gain4
  afdbk = multi
  aout:a = multi * mix + ain * (1 - mix)
  zawm aout * levl, iout
endin

instr 8                 // Harmoniser
  levl:i = p4           // Output level
  chan1:i = p5          // In
  iout:i = p6           // Out
  shift:i = p7 / 120    // Shift in 1/100th semitones +/-
  idelay:i = p8 / 1000  // Base delay time in ms
  mix:i = p9            // Mix: 0=Dry 1=Harmonized
  imin:i = 1 / kr       // Minimum delay
  ain:a = zar(chan1)    // Input
  saw1:a = oscili:a(idelay, shift, 3) // Saw 0 degrees
  saw2:a = oscili:a(idelay, shift, 3, 0.5) // Saw 180 degrees
  ax:a delayr imin + idelay // Create delay line
  tap1:a = deltap3(imin + saw1) // Tap 1
  tap2:a = deltap3(imin + saw2) // Tap 2
  delayw ain            // Write input into delay
  win1:a = oscili:a(1, shift, 6) // Window 0 degrees
  win2:a = oscili:a(1, shift, 6, 0.5) // Window 180 degrees
  harm:a = tap1 * win1 + tap2 * win2 // Sum taps
  aout:a = harm * mix + ain * (1 - mix) // Mix
  zawm harm * levl, iout // Output
endin

instr 90                // Sends 1 to 4
  chan1:i = p4          // In1
  chan2:i = p5          // In2
  chan3:i = p6          // In3
  chan4:i = p7          // In4
  levl1:i = p8          // Level1
  levl2:i = p9          // Level2
  levl3:i = p10         // Level3
  levl4:i = p11         // Level4
  in1:a = zar(chan1)
  in2:a = zar(chan2)
  in3:a = zar(chan3)
  in4:a = zar(chan4)
  ga01 = ga01 + in1 * levl1
  ga02 = ga02 + in2 * levl2
  ga03 = ga03 + in3 * levl3
  ga04 = ga04 + in4 * levl4
endin

instr 91                // Sends 5 to 8
  chan5:i = p4          // In5
  chan6:i = p5          // In6
  chan7:i = p6          // In7
  chan8:i = p7          // In8
  levl5:i = p8          // Level5
  levl6:i = p9          // Level6
  levl7:i = p10         // Level7
  levl8:i = p11         // Level8
  in5:a = zar(chan5)
  in6:a = zar(chan6)
  in7:a = zar(chan7)
  in8:a = zar(chan8)
  ga05 = ga05 + in5 * levl5
  ga06 = ga06 + in6 * levl6
  ga07 = ga07 + in7 * levl7
  ga08 = ga08 + in8 * levl8
endin

instr 99                // Output
  levl:i = p4 * 0.75
  chan1:i = p5
  chan2:i = p6
  in1:a = zar(chan1)
  in2:a = zar(chan2)
  outs in1 * levl, in2 * levl
endin

instr 100               // Clear
  zacl 1, 50
endin
</CsInstruments>
<CsScore>
t 0 10
//  Mono Input Levl Out
i 1 0.00 1.00  1.00 1
// Stereo Input     Levl  OutL  OutR
// i2   0.00  1.00  1.00  0     0
// Returns 1 to 8         Out1  Out2  Out3  Out4  Out5  Out6  Out7  Out8
i 3 0.00 1.00 4 3 0 0 0 0 0 0
// Phaser           Levl  In    Out   Rate  Phase Fdbk  Mix
i 4 0.00 1.00 1.00 1 2 0.25 000 0.66 0.50
// Chorus/Flanger   Levl  In    Out   Delay Depth Rate  Wave  Phase Fdbk  Mix
i 5 0.00 1.00 1.00 2 3 0.25 5.75 0.33 5 000 0.75  1.00
i 5 0.00 1.00 1.00 2 4 0.25 5.75 0.33 5 045 -0.75 1.00
// Delay            Levl  In    Out   Delay Fdbk  Fcut  Mix
i 6 0.00 1.00 1.00 2 11 333 0.80 6000 1.00
i 6 0.00 1.00 1.00 3 5  700 0.66 8000 0.50
i 6 0.00 1.00 1.00 4 6  750 0.66 8000 0.50
// Multitap         Levl  In    Out   Dly1  Dly2  Dly3  Dly4  Lvl1  Lvl4  Fdbk  Mix
i 7 0.00 1.00 1.00 5 7 1000 498 247 124  1.00 0.33 0.33 0.50
i 7 0.00 1.00 1.00 6 8 121  253 502 1007 0.33 1.00 0.33 0.50
// Harmonizer       Levl  In    Out   Shift Delay Mix
i 8 0.00 1.00 1.00 7 9  103  50 0.50
i 8 0.00 1.00 1.00 8 10 -100 49 0.50
// Sends 1 to 4           In1   In2   In3   In4   Lvl1  Lvl2  Lvl3  Lvl4
i 90 0.00 1.00 9 10 0 0 0.75 0.75 0.10 0.10
// Output           Levl  InL   InR
i 99 0.00 1.00 0.25 7  8
i 99 0.00 1.00 0.66 9  10
i 99 0.00 1.00 0.50 11 11
// Clear
i 100 0.00 1.00
e
</CsScore>
</CsoundSynthesizer>
