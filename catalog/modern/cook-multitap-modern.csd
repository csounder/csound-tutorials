<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-multitap-modern.csd: Eight-Tap Delay with Feedback
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                  // 8-Tap Multitap Delay

  levl:i = p4            // Output level
  del1:i = p5 / 1000     // Tap1 delay
  del2:i = p6 / 1000     // Tap2 delay
  del3:i = p7 / 1000     // Tap3 delay
  del4:i = p8 / 1000     // Tap4 delay
  del5:i = p9 / 1000     // Tap5 delay
  del6:i = p10 / 1000    // Tap6 delay
  del7:i = p11 / 1000    // Tap7 delay
  del8:i = p12 / 1000    // Tap8 delay
  step:i = (p13 - p14) / 7 // Difference value
  i1:i = p13             // Tap1 gain
  i2:i = p13 - step      // Tap8 gain
  i3:i = p13 - step * 2  // Tap8 gain
  i4:i = p13 - step * 3  // Tap8 gain
  i5:i = p13 - step * 4  // Tap8 gain
  i6:i = p13 - step * 5  // Tap8 gain
  i7:i = p13 - step * 6  // Tap8 gain
  i8:i = p14             // Tap8 gain
  ifdbk:i = p15          // Overall feedback
  mix:i = p16            // Mix: 0=Dry 1=Multitap
  afdbk:a init 0

  ain:a = soundin("dl_break3.aif")

  ain = ain + afdbk * ifdbk
  tap1:a = delay(ain, del1)
  tap2:a = delay(tap1, del2)
  tap3:a = delay(tap2, del3)
  tap4:a = delay(tap3, del4)
  tap5:a = delay(tap4, del5)
  tap6:a = delay(tap5, del6)
  tap7:a = delay(tap6, del7)
  tap8:a = delay(tap7, del8)
  multi1:a = tap1 * i1 + tap2 * i2 + tap3 * i3 + tap4 * i4
  multi2:a = tap5 * i5 + tap6 * i6 + tap7 * i7 + tap8 * i8
  afdbk = multi1 + multi2
  outall (multi1 + multi2) * mix + ain * (1 - mix)

endin
</CsInstruments>
<CsScore>
// Tap1-8: Delay in ms
// Levels of taps 2 to 7 are interpolated from 1 and 8

//  Strt Leng Levl Tap1 Tap2 Tap3 Tap4 Tap5 Tap6 Tap7 Tap8 Levl1 Levl8 Mix  Fdbk
i 1 0.00 8.00 1.00 650  1280 1120 2240 3380 4460 1520 840  0.20  .30   0.40 0.75
e
</CsScore>
</CsoundSynthesizer>
