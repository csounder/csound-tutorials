<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-panningdelay-modern.csd: Four Echoes That Walk
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine

instr 1                // 4-Tap Delay with Autopans
  setksmps 1

  levl:i = p4          // Output level
  itap1:i = p5 / 1000  // Tap1 delay in ms
  itap2:i = p6 / 1000  // Tap2 delay in ms
  itap3:i = p7 / 1000  // Tap3 delay in ms
  itap4:i = p8 / 1000  // Tap4 delay in ms
  ifdbk1:i = p9        // Tap1 feedback
  ifdbk2:i = p10       // Tap2 feedback
  ifdbk3:i = p11       // Tap3 feedback
  ifdbk4:i = p12       // Tap4 feedback
  rate1:i = p13        // Tap1 pan rate
  rate2:i = p14        // Tap2 pan rate
  rate3:i = p15        // Tap3 pan rate
  rate4:i = p16        // Tap4 pan rate
  ifdbk:i = p17 / 4    // Master feedback

  atap1:a init 0
  atap2:a init 0
  atap3:a init 0
  atap4:a init 0

  ain:a = soundin("marimba.aif")

  afdbk:a = (atap1 + atap2 + atap3 + atap4) * ifdbk

  afdbk1:a = atap1 * ifdbk1
  afdbk2:a = atap2 * ifdbk2
  afdbk3:a = atap3 * ifdbk3
  afdbk4:a = atap4 * ifdbk4

  pan1:a = oscil:a(0.5, rate1, 1)
  apan2:a = oscil:a(0.5, rate2, 1)
  pan3:a = oscil:a(0.5, rate3, 1)
  pan4:a = oscil:a(0.5, rate4, 1)

  pan1 = pan1 + 0.5
  apan2 = apan2 + 0.5
  pan3 = pan3 + 0.5
  pan4 = pan4 + 0.5

  atap1 = delay(ain + afdbk1, itap1, itap1)
  atap2 = delay(ain + afdbk2, itap2, itap2)
  atap3 = delay(ain + afdbk3, itap3, itap3)
  atap4 = delay(ain + afdbk4, itap4, itap4)

  al:a = atap1 * sqrt(pan1) + atap2 * sqrt(1 - apan2)
  ar:a = atap1 * sqrt(1 - pan1) + atap2 * sqrt(apan2)
  al = al + atap3 * sqrt(pan3) + atap4 * sqrt(1 - pan4)
  ar = ar + atap3 * sqrt(1 - pan3) + atap4 * sqrt(pan4)

  outs ain + al * levl, ain + ar * levl

endin
</CsInstruments>
<CsScore>
// Delay in ms
//  Strt Leng Levl Dly1 Dly2 Dly3 Dly4 Fbk1 Fbk2 Fbk3 Fbk4 Rte1 Rte2 Rte3 Rte4 Fdbk
i 1 0.00 8.00 0.75 1260 750  1000 810  0.75 0.75 0.75 0.75 1.00 0.70 1.30 1.20 0.25
e
</CsScore>
</CsoundSynthesizer>
