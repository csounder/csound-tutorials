<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-bbd-reverb-modern.csd: The Reverb of an Old Chip
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                  // MN3011 BBD Reverb
  levl:i = p4                            // Output level
  idelay:i = p5 / 4                      // Delay factor
  ifdbk:i = p6                           // Feedback
  echo:i = p7                            // Reverb amount
  afdbk:a init 0
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  ain = ain + afdbk * ifdbk
  temp:a delayr 1
  tap1:a = deltapi(0.0396 * idelay)
  tap2:a = deltapi(0.0662 * idelay)
  tap3:a = deltapi(0.1194 * idelay)
  tap4:a = deltapi(0.1726 * idelay)
  tap5:a = deltapi(0.2790 * idelay)
  tap6:a = deltapi(0.3328 * idelay)
  delayw ain
  afdbk = butterlp(tap6, 7000)
  bbd:a = sum:a(tap1, tap2, tap3, tap4, tap5, tap6)
  bbd = butterlp(bbd, 7000)
  outall ((ain + bbd * echo) * levl) * 0.83
endin
</CsInstruments>
<CsScore>
//  Strt Leng  Levl Delay Fdbk Reverb
i 1 0.00 24.00 1.00 3.00  0.35 0.25
</CsScore>
</CsoundSynthesizer>
