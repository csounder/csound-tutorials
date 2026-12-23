<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-samplestop-modern.csd: Tape Stop
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "dl_break1.aif", 0, 4, 0)  // Sample
Tab2@global:i = ftgen(2, 0, 8193, 7, 1, 8192, 0)  // Linear
Tab3@global:i = ftgen(3, 0, 8193, 5, 1, 8192, .0001)  // Exponential
Tab4@global:i = ftgen(4, 0, 8193, 17, 0, 7, 1024, 6, 2048, 5, 3072, 4, 4096, 3, 5120, 2, 6144, 1, 7168, 0)  // Stepped
Tab5@global:i = ftgen(5, 0, 8193, 13, 1, 1, 0, -1, 0, 0, 0, 0, 0, 0, 0, -.1)  // 'Curvy'

instr 1                                  // Tape / Record stop simulator
  setksmps 1

  levl:i = p4 * 0.95                     // Output level
  idelay:i = p5                          // Delay before stopping
  time:i = p6                            // Stopping time
  accel:i = p7                           // Decceleration curve
  leng:i = ftlen(1) / ftsr(1)            // drumloop2.aif length

  dclick:k = linseg:k(0, 0.001, 1, p5 + p6 - 0.101, 1, 0.1, 0)
  stop:k = oscil1(idelay, 1, time, accel) // Generate decceleration curve
  kline:k = phasor:k((1 / leng) * stop)  // Index
  ain:a = table3:a(kline, 1, 1)          // Index drumloop2.aif table
  outall ain * dclick * levl             // Level declick and output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Delay Time Curve
i 1 0.00 1.47 1.00 0.47  1.00 2
e
</CsScore>
</CsoundSynthesizer>
