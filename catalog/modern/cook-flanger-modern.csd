<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-flanger-modern.csd: Barberpole Flanger
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, -7, 1, 4096, 0)  // Ramp down
Tab2@global:i = ftgen(2, 0, 4097, -7, 0, 4096, 1)  // Ramp up
Tab3@global:i = ftgen(3, 0, 4097, 19, .5, 1, 0, 0)  // Half Sine

instr 1                                       // Barberpole flanger

  levl:i = p4 * 0.25                          // Output level
  depth:i = p5 / 1000                         // Depth in ms
  rate:i = p6                                 // Rate
  feed:i = p7                                 // Feedback
  imode:i = p8 + 1                            // Mode: 0=Up 1=Down

  ain:a = soundin("dl_break4.aif")

  saw1:a = oscili:a(depth, rate, imode)       // Saw 0 degrees
  saw2:a = oscili:a(depth, rate, imode, 0.25) // Saw 90 degrees
  saw3:a = oscili:a(depth, rate, imode, 0.5)  // Saw 180 degrees
  saw4:a = oscili:a(depth, rate, imode, 0.75) // Saw 270 degrees

  sin1:a = oscili:a(1, rate, 3)               // 1/2 Sine 0 degrees
  sin2:a = oscili:a(1, rate, 3, 0.25)         // 1/2 Sine 90 degrees
  sin3:a = oscili:a(1, rate, 3, 0.5)          // 1/2 Sine 180 degrees
  sin4:a = oscili:a(1, rate, 3, 0.75)         // 1/2 Sine 270 degrees

  del1:a = flanger(ain, saw1, feed, depth)    // Flanger 1
  del2:a = flanger(ain, saw2, feed, depth)    // Flanger 2
  del3:a = flanger(ain, saw3, feed, depth)    // Flanger 3
  del4:a = flanger(ain, saw4, feed, depth)    // Flanger 4

  flange:a = del1 * sin1 + del2 * sin2 + del3 * sin3 + del4 * sin4
  flange = dcblock(flange)
  direct:a = ain * (sin1 + sin2 + sin3 + sin4)

  outall flange * levl + direct * levl        // Output

endin
</CsInstruments>
<CsScore>
// Mode: 1=Up  2=Down

//  Strt Leng Levl Depth Rate Fdbk Mode
i 1 0.00 1.47 0.75 5.00  1.00 0.75 1
e
</CsScore>
</CsoundSynthesizer>
